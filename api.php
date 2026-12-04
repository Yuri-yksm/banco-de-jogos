<?php
/**
 * api.php — a ponte entre a biblioteca.html e o banco banco_jogos.
 *
 * A página nunca fala com o banco: ela pede para este arquivo, que
 * consulta o MySQL e responde em JSON.
 *
 *   GET  api.php                        -> a coleção inteira (jogos, consoles, desenvolvedoras, extras)
 *   POST api.php?acao=salvar            -> cadastra (sem id_jogo) ou edita (com id_jogo)
 *   POST api.php?acao=remover           -> tira um jogo da estante
 *   POST api.php?acao=mover             -> muda o lugar de um jogo (arrastar)
 *   POST api.php?acao=extras_adicionar  -> envia imagens extras
 *   POST api.php?acao=extra_remover     -> apaga uma imagem extra
 *   POST api.php?acao=console_medidas   -> medidas das caixas de cada console
 *
 *   GET  api.php?demo=...               -> roda os exemplos da apresentacao.html (só localhost)
 *
 * O arquivo tem 5 partes:
 *   1. Conexão com o banco (PDO)
 *   2. Repositório: o ÚNICO lugar com SQL da estante (padrão Repository), sempre com "?"
 *   3. Demonstrações da apresentação (só leitura, ou desfeitas com ROLLBACK)
 *   4. Leitura (GET)
 *   5. Gravações (POST), que validam os dados e chamam o repositório
 */

// ---------------------------------------------------------------------
// 1. CONEXÃO
// ---------------------------------------------------------------------
$config = ['host' => 'localhost', 'porta' => 3306, 'banco' => 'banco_jogos', 'usuario' => 'root', 'senha' => ''];
if (is_file(__DIR__ . '/config.php')) $config = array_merge($config, require __DIR__ . '/config.php');

// Avisos do PHP no meio do JSON quebrariam a página: vão para o log.
ini_set('display_errors', '0');
ob_start();

function conectar(array $c): PDO {
    return new PDO(
        "mysql:host={$c['host']};port={$c['porta']};dbname={$c['banco']};charset=utf8mb4",
        $c['usuario'], $c['senha'],
        [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION, // erro do banco vira exceção
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,                  // valores vão separados do SQL
        ]
    );
}

function responder($dados, int $status = 200): void {
    while (ob_get_level()) ob_end_clean();
    header('Content-Type: application/json; charset=utf-8');
    http_response_code($status);
    echo json_encode($dados, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

// ---------------------------------------------------------------------
// 2. REPOSITÓRIO (padrão Repository)
//    Todo o SQL da aplicação está nesta classe. O resto do arquivo só
//    chama métodos como $repo->listarJogos(). Cada comando é preparado
//    com "?" e os valores vão no execute(): consulta parametrizada,
//    o que impede SQL injection. As gravações chamam as procedures do
//    banco, então as transações e os triggers continuam valendo.
// ---------------------------------------------------------------------
class ColecaoRepository
{
    private $pdo;

    public function __construct(PDO $pdo) { $this->pdo = $pdo; }

    /** Executa um comando com parâmetros e devolve as linhas (vazio para CALL/INSERT) */
    private function sql(string $sql, array $valores = []): array {
        $st = $this->pdo->prepare($sql);
        $st->execute($valores);
        $linhas = $st->columnCount() ? $st->fetchAll() : [];
        while ($st->nextRowset()) {}             // procedures podem devolver resultados extras
        $st->closeCursor();
        return $linhas;
    }

    // ----- leitura -----
    public function listarJogos(): array {
        $jogos = $this->sql('SELECT * FROM vw_biblioteca ORDER BY ano_console, console, franquia, ano_jogo, jogo');
        foreach ($jogos as &$j) {
            foreach (['id_jogo', 'id_console', 'ano_jogo', 'ano_console', 'qtd_extras'] as $k) $j[$k] = (int) $j[$k];
            foreach (['prateleira', 'posicao'] as $k) $j[$k] = $j[$k] === null ? null : (int) $j[$k];
            foreach (['altura_jogo_mm', 'espessura_jogo_mm', 'altura_console_mm', 'largura_console_mm', 'espessura_console_mm'] as $k)
                $j[$k] = $j[$k] === null ? null : (float) $j[$k];
            $j['retrocompativel'] = (bool) $j['retrocompativel'];
            $j['ids_desenvolvedoras'] = $j['ids_desenvolvedoras'] ? array_map('intval', explode(',', $j['ids_desenvolvedoras'])) : [];
        }
        return $jogos;
    }

    public function listarConsoles(): array {
        $consoles = $this->sql('SELECT c.id_console, c.nome, c.ano, c.fabricante, c.altura_mm, c.largura_mm, c.espessura_mm, v.qtd_jogos
                                  FROM console c JOIN vw_jogos_por_console v USING (id_console) ORDER BY c.ano, c.nome');
        foreach ($consoles as &$c) {
            foreach (['id_console', 'ano', 'qtd_jogos'] as $k) $c[$k] = (int) $c[$k];
            foreach (['altura_mm', 'largura_mm', 'espessura_mm'] as $k) $c[$k] = $c[$k] === null ? null : (float) $c[$k];
        }
        return $consoles;
    }

    public function listarDesenvolvedoras(): array {
        $devs = $this->sql('SELECT d.id_desenvolvedora, d.nome, d.ainda_existe, d.descricao, r.qtd_jogos
                              FROM desenvolvedora d JOIN vw_ranking_desenvolvedoras r USING (id_desenvolvedora) ORDER BY d.nome');
        foreach ($devs as &$d) {
            $d['id_desenvolvedora'] = (int) $d['id_desenvolvedora'];
            $d['ainda_existe'] = (bool) $d['ainda_existe'];
            $d['qtd_jogos'] = (int) $d['qtd_jogos'];
        }
        return $devs;
    }

    public function listarExtras(): array {
        $extras = $this->sql('SELECT id_extra, id_jogo, imagem, tipo, legenda FROM jogo_extra ORDER BY id_jogo, ordem, id_extra');
        foreach ($extras as &$e) { $e['id_extra'] = (int) $e['id_extra']; $e['id_jogo'] = (int) $e['id_jogo']; }
        return $extras;
    }

    public function imagensDoJogo(int $id): ?array {
        $r = $this->sql('SELECT nome, imagem_capa, imagem_lombada, imagem_contracapa FROM jogo WHERE id_jogo = ?', [$id]);
        return $r[0] ?? null;
    }

    // ----- jogos (tudo pelas procedures) -----
    public function cadastrarJogo(array $d, string $devs): int {
        $this->sql('CALL sp_cadastrar_jogo(?, ?, ?, ?, ?, ?, ?, ?, @novo_id)',
            [$d['nome'], $d['franquia'], $d['ano'], $d['tipo_caixa'], $d['descricao'], $d['retrocompativel'], $d['id_console'], $devs]);
        return (int) $this->sql('SELECT @novo_id AS id')[0]['id'];
    }

    public function atualizarJogo(int $id, array $d, string $devs): void {
        $this->sql('CALL sp_atualizar_jogo(?, ?, ?, ?, ?, ?, ?, ?, ?)',
            [$id, $d['nome'], $d['franquia'], $d['ano'], $d['tipo_caixa'], $d['descricao'], $d['retrocompativel'], $d['id_console'], $devs]);
    }

    public function definirMedidas(int $id, ?float $altura, ?float $espessura): void {
        $this->sql('CALL sp_definir_medidas(?, ?, ?)', [$id, $altura, $espessura]);
    }

    public function definirPosicao(int $id, ?int $prateleira, ?int $posicao): void {
        $this->sql('CALL sp_definir_posicao(?, ?, ?)', [$id, $prateleira, $prateleira === null ? null : $posicao]);
    }

    public function definirImagens(int $id, ?string $capa, ?string $lombada, ?string $verso): void {
        $this->sql('CALL sp_definir_imagens(?, ?, ?, ?)', [$id, $capa, $lombada, $verso]);
    }

    public function removerJogo(int $id): void {
        $this->sql('CALL sp_remover_jogo(?)', [$id]);
    }

    public function extrasDoJogo(int $id): array {
        return array_column($this->sql('SELECT imagem FROM jogo_extra WHERE id_jogo = ?', [$id]), 'imagem');
    }

    // ----- imagens extras -----
    public function adicionarExtra(int $id, string $caminho, string $tipo, string $legenda): void {
        $this->sql('CALL sp_adicionar_extra(?, ?, ?, ?, @id_extra)', [$id, $caminho, $tipo, $legenda]);
    }

    public function removerExtra(int $idExtra): ?string {
        $r = $this->sql('SELECT imagem FROM jogo_extra WHERE id_extra = ?', [$idExtra]);
        $this->sql('CALL sp_remover_extra(?)', [$idExtra]);
        return $r[0]['imagem'] ?? null;
    }

    // ----- consoles e desenvolvedoras -----
    public function criarConsole(string $nome, int $ano, string $fab, ?float $alt, ?float $larg, ?float $esp): int {
        $this->sql('INSERT INTO console (nome, ano, fabricante, altura_mm, largura_mm, espessura_mm) VALUES (?, ?, ?, ?, ?, ?)',
            [$nome, $ano, $fab, $alt, $larg, $esp]);
        return (int) $this->pdo->lastInsertId();
    }

    public function removerConsole(int $id): void {
        $this->sql('DELETE FROM console WHERE id_console = ?', [$id]);
    }

    public function medidasConsole(int $id, ?float $alt, ?float $larg, ?float $esp): void {
        $this->sql('CALL sp_definir_medidas_console(?, ?, ?, ?)', [$id, $alt, $larg, $esp]);
    }

    public function idDesenvolvedora(string $nome): ?int {
        $r = $this->sql('SELECT id_desenvolvedora FROM desenvolvedora WHERE nome = ?', [$nome]);
        return $r ? (int) $r[0]['id_desenvolvedora'] : null;
    }

    public function criarDesenvolvedora(string $nome, bool $aindaExiste): int {
        $this->sql('INSERT INTO desenvolvedora (nome, ainda_existe) VALUES (?, ?)', [$nome, $aindaExiste ? 1 : 0]);
        return (int) $this->pdo->lastInsertId();
    }

    public function removerDesenvolvedora(int $id): void {
        $this->sql('DELETE FROM desenvolvedora WHERE id_desenvolvedora = ?', [$id]);
    }
}

/** Erro do banco -> frase para a tela (as mensagens dos triggers passam inteiras) */
function mensagemBanco(PDOException $e): string {
    $cod = (int) ($e->errorInfo[1] ?? 0);
    $txt = $e->errorInfo[2] ?? $e->getMessage();
    if ($cod === 1644) return 'O banco recusou: ' . $txt;                       // SIGNAL de um trigger/procedure
    if ($cod === 1062) return 'Esse jogo já existe nesse console.';            // UNIQUE (nome, id_console)
    if ($cod === 1452) return 'Console ou desenvolvedora não existem mais. Recarregue a página.';
    if (in_array($cod, [3819, 4025], true)) return 'Algum valor está fora do permitido (ano entre 1970 e 2100, medidas maiores que zero).';
    return 'Erro do banco: ' . $txt;
}

// ---------------------------------------------------------------------
// 3. DEMONSTRAÇÕES DA APRESENTAÇÃO (GET api.php?demo=...)
//    Usadas pela apresentacao.html para mostrar cada item rodando no banco.
//    Só leem dados, ou desfazem tudo com ROLLBACK. Só respondem no localhost.
// ---------------------------------------------------------------------
class ApresentacaoRepository
{
    private $pdo;
    public function __construct(PDO $pdo) { $this->pdo = $pdo; }

    /** Roda um comando e devolve um "passo" para a página: o SQL, os valores e o resultado */
    public function passo(string $rotulo, string $sql, array $valores = []): array {
        $p = ['rotulo' => $rotulo, 'sql' => $sql, 'valores' => $valores, 'linhas' => [], 'afetadas' => null, 'erro' => null];
        try {
            $st = $this->pdo->prepare($sql);
            $st->execute($valores);
            if ($st->columnCount()) $p['linhas'] = $st->fetchAll();
            else                    $p['afetadas'] = $st->rowCount();
            while ($st->nextRowset()) {}
            $st->closeCursor();
        } catch (PDOException $e) {
            $p['erro'] = $e->errorInfo[2] ?? $e->getMessage();
        }
        return $p;
    }

    public function demo(string $qual, array $entrada): array {
        switch ($qual) {
        case 'modelo':
            return [$this->passo('Chaves primárias e estrangeiras de cada tabela',
                'SELECT TABLE_NAME AS tabela, CONSTRAINT_NAME AS restricao, COLUMN_NAME AS coluna, REFERENCED_TABLE_NAME AS aponta_para
                   FROM information_schema.KEY_COLUMN_USAGE
                  WHERE TABLE_SCHEMA = DATABASE()
                  ORDER BY TABLE_NAME, CONSTRAINT_NAME')];

        case 'normalizacao':
            return [$this->passo('O fabricante fica guardado uma vez só, no console',
                'SELECT c.nome AS console, c.fabricante, c.ano, v.qtd_jogos
                   FROM console c JOIN vw_jogos_por_console v USING (id_console)
                  WHERE v.qtd_jogos > 0
                  ORDER BY v.qtd_jogos DESC')];

        case 'algebra':
            return [
                $this->passo('Junção N:M: π nome (σ estúdio = Ubisoft Montreal (Jogo ⋈ Jogo_Dev ⋈ Desenvolvedora))',
                    'SELECT DISTINCT j.nome
                       FROM jogo j
                       JOIN jogo_desenvolvedora jd ON jd.id_jogo = j.id_jogo
                       JOIN desenvolvedora d ON d.id_desenvolvedora = jd.id_desenvolvedora
                      WHERE d.nome = ?', ['Ubisoft Montreal']),
                $this->passo('Interseção: franquias no Xbox 360 ∩ franquias no Xbox One',
                    'SELECT DISTINCT j.franquia
                       FROM jogo j JOIN console c ON c.id_console = j.id_console
                      WHERE c.nome = ?
                        AND j.franquia IN (SELECT j2.franquia FROM jogo j2
                                             JOIN console c2 ON c2.id_console = j2.id_console
                                            WHERE c2.nome = ?)', ['Xbox 360', 'Xbox One']),
                $this->passo('Divisão: jogos que tenho em TODOS os consoles {Xbox 360, Xbox One, PlayStation 3}',
                    'SELECT DISTINCT r.nome
                       FROM jogo r
                      WHERE NOT EXISTS (
                            SELECT 1 FROM console s
                             WHERE s.nome IN (?, ?, ?)
                               AND NOT EXISTS (SELECT 1 FROM jogo r2
                                                WHERE r2.nome = r.nome AND r2.id_console = s.id_console))',
                    ['Xbox 360', 'Xbox One', 'PlayStation 3']),
            ];

        case 'ddl':
            return [$this->passo('Como a tabela jogo está criada agora no banco', 'SHOW CREATE TABLE jogo')];

        case 'dml':
            return [
                $this->passo('GROUP BY + HAVING: consoles com mais de 10 jogos',
                    'SELECT c.nome AS console, COUNT(*) AS jogos
                       FROM jogo j JOIN console c ON c.id_console = j.id_console
                      GROUP BY c.nome
                     HAVING COUNT(*) > 10
                      ORDER BY jogos DESC'),
                $this->passo('Subconsulta: jogos feitos por mais de um estúdio',
                    'SELECT nome FROM jogo
                      WHERE id_jogo IN (SELECT id_jogo FROM jogo_desenvolvedora
                                         GROUP BY id_jogo HAVING COUNT(*) > 1)'),
            ];

        case 'view':
            return [$this->passo('Uma linha por jogo, com os estúdios juntados pelo GROUP_CONCAT',
                "SELECT jogo, console, desenvolvedoras, qtd_extras
                   FROM vw_biblioteca
                  WHERE desenvolvedoras LIKE ?
                  ORDER BY jogo", ['% / %'])];

        case 'funcao':
            return [$this->passo('A function dentro de um SELECT',
                'SELECT nome, fn_total_jogos_desenvolvedora(id_desenvolvedora) AS jogos
                   FROM desenvolvedora
                  ORDER BY jogos DESC, nome
                  LIMIT 6')];

        case 'procedure':
            $termo = trim((string) ($entrada['termo'] ?? '')) ?: 'LEGO';
            return [
                $this->passo('Procedure de busca (nome, franquia ou estúdio)', 'CALL sp_buscar_jogos(?)', [$termo]),
                $this->passo('Procedure de resumo da coleção', 'CALL sp_resumo_colecao()'),
            ];

        case 'trigger':
            $alvo = $this->passo('Um jogo de Xbox One (console lançado em 2013)',
                "SELECT j.id_jogo, j.nome, j.ano, c.ano AS ano_console
                   FROM jogo j JOIN console c ON c.id_console = j.id_console
                  WHERE c.nome = ? ORDER BY j.ano DESC LIMIT 1", ['Xbox One']);
            if (!$alvo['linhas']) return [$alvo];
            $id = (int) $alvo['linhas'][0]['id_jogo'];
            $this->pdo->beginTransaction();       // por garantia: se o trigger deixasse passar, desfaz
            $teste = $this->passo('Tentar mudar o ano para 2000: o trg_jogo_before_update recusa',
                'UPDATE jogo SET ano = ? WHERE id_jogo = ?', [2000, $id]);
            $this->pdo->rollBack();
            $depois = $this->passo('O jogo continua com o ano certo', 'SELECT nome, ano FROM jogo WHERE id_jogo = ?', [$id]);
            return [$alvo, $teste, $depois];

        case 'explain':
            $prat = $this->pdo->query('SELECT prateleira FROM jogo WHERE prateleira > 0 GROUP BY prateleira ORDER BY COUNT(*) DESC LIMIT 1')->fetchColumn() ?: 1;
            return [
                $this->passo('Sem índice (IGNORE INDEX): lê a tabela inteira',
                    'EXPLAIN SELECT nome, ano FROM jogo IGNORE INDEX (idx_jogo_franquia) WHERE franquia = ?', ['FIFA']),
                $this->passo('Com o índice idx_jogo_franquia: lê só os FIFA',
                    'EXPLAIN SELECT nome, ano FROM jogo WHERE franquia = ?', ['FIFA']),
                $this->passo('Sem índice: lê tudo e ainda ordena (filesort)',
                    'EXPLAIN SELECT nome FROM jogo IGNORE INDEX (idx_jogo_lugar) WHERE prateleira = ? ORDER BY posicao', [(int) $prat]),
                // FORCE INDEX: com poucos jogos o otimizador do MariaDB prefere ler a tabela toda
                $this->passo('Com o índice idx_jogo_lugar (prateleira, posicao): já vem em ordem',
                    'EXPLAIN SELECT nome FROM jogo FORCE INDEX (idx_jogo_lugar) WHERE prateleira = ? ORDER BY posicao', [(int) $prat]),
            ];

        case 'transacao':
            // ROLLBACK só funciona em tabela InnoDB: confere antes de apagar qualquer coisa
            $motor = $this->pdo->query("SELECT ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'jogo'")->fetchColumn();
            if (strcasecmp((string) $motor, 'InnoDB') !== 0)
                return [['rotulo' => 'Demonstração cancelada', 'sql' => '', 'valores' => [], 'linhas' => [], 'afetadas' => null,
                         'erro' => "A tabela jogo usa o motor $motor, que não tem ROLLBACK. Nada foi apagado."]];
            $passos = [];
            $passos[] = $this->passo('Antes', 'SELECT COUNT(*) AS jogos FROM jogo');
            $this->pdo->beginTransaction();
            $passos[] = ['rotulo' => 'Abre a transação', 'sql' => 'START TRANSACTION', 'valores' => [], 'linhas' => [], 'afetadas' => null, 'erro' => null];
            try {
                $passos[] = $this->passo('Apaga todos os FIFA (os triggers gravam no log, o CASCADE apaga os vínculos)',
                    'DELETE FROM jogo WHERE franquia = ?', ['FIFA']);
                $passos[] = $this->passo('Dentro da transação', 'SELECT COUNT(*) AS jogos FROM jogo');
            } finally {
                $this->pdo->rollBack();
            }
            $passos[] = ['rotulo' => 'Desfaz tudo', 'sql' => 'ROLLBACK', 'valores' => [], 'linhas' => [], 'afetadas' => null, 'erro' => null];
            $passos[] = $this->passo('Depois do ROLLBACK: os jogos voltaram', 'SELECT COUNT(*) AS jogos FROM jogo');
            return $passos;

        case 'log':
            return [$this->passo('Últimas linhas gravadas pelos triggers',
                'SELECT id_log, tabela, acao, detalhes, data_hora FROM log_alteracoes ORDER BY id_log DESC LIMIT 10')];

        case 'objetos':
            return [
                $this->passo('Procedures e function', 'SELECT ROUTINE_TYPE AS tipo, ROUTINE_NAME AS nome FROM information_schema.ROUTINES WHERE ROUTINE_SCHEMA = DATABASE() ORDER BY ROUTINE_TYPE, ROUTINE_NAME'),
                $this->passo('Triggers', 'SELECT TRIGGER_NAME AS nome, ACTION_TIMING AS quando, EVENT_MANIPULATION AS evento, EVENT_OBJECT_TABLE AS tabela FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA = DATABASE() ORDER BY EVENT_OBJECT_TABLE, ACTION_TIMING DESC, TRIGGER_NAME'),
                $this->passo('Views', 'SELECT TABLE_NAME AS nome FROM information_schema.VIEWS WHERE TABLE_SCHEMA = DATABASE() ORDER BY TABLE_NAME'),
            ];

        case 'parametrizada':
            $nome = (string) ($entrada['nome'] ?? '');
            return [$this->passo('O texto digitado vai separado do comando: nunca vira SQL',
                'SELECT id_jogo, nome, ano FROM jogo WHERE nome = ?', [$nome])];
        }
        return [];
    }
}

if (isset($_GET['demo'])) {
    if (!in_array($_SERVER['REMOTE_ADDR'] ?? '', ['127.0.0.1', '::1'], true))
        responder(['erro' => 'As demonstrações só rodam neste computador.'], 403);
    try {
        $passos = (new ApresentacaoRepository(conectar($config)))->demo((string) $_GET['demo'], $_GET);
        if (!$passos) responder(['erro' => 'Demonstração desconhecida.'], 400);
        responder(['passos' => $passos]);
    } catch (PDOException $e) {
        responder(['erro' => 'Não consegui falar com o banco: ' . ($e->errorInfo[2] ?? $e->getMessage())], 500);
    }
}

// ---------------------------------------------------------------------
// 4. LEITURA (GET api.php): a coleção inteira para desenhar a estante
// ---------------------------------------------------------------------
$acao = $_GET['acao'] ?? '';
if ($acao === '') {
    try {
        $repo = new ColecaoRepository(conectar($config));
        responder([
            'fonte'           => 'mysql',
            'versao'          => 3,
            'jogos'           => $repo->listarJogos(),
            'desenvolvedoras' => $repo->listarDesenvolvedoras(),
            'consoles'        => $repo->listarConsoles(),
            'extras'          => $repo->listarExtras(),
        ]);
    } catch (PDOException $e) {
        responder(['erro' => 'Não foi possível ler o banco de dados.', 'detalhe' => $e->getMessage(),
                   'dica' => 'Confira se o MySQL está ligado no XAMPP e se o banco banco_jogos foi importado.'], 500);
    }
}

// ---------------------------------------------------------------------
// 5. GRAVAÇÕES (POST api.php?acao=...)
// ---------------------------------------------------------------------
const TIPOS_CAIXA = ['Plástica', 'Papelão', 'Steelbook', 'Colecionador', 'Cartucho avulso'];
const TIPOS_EXTRA = ['Manual', 'Disco', 'Encarte', 'Mapa', 'Pôster', 'Caixa', 'Outro'];
const PASTAS      = ['imagem_capa' => 'capas', 'imagem_lombada' => 'lombadas', 'imagem_contracapa' => 'contracapas'];

if ($_SERVER['REQUEST_METHOD'] !== 'POST') responder(['erro' => 'Use POST para gravar.'], 405);
if (!in_array($_SERVER['REMOTE_ADDR'] ?? '', ['127.0.0.1', '::1'], true))
    responder(['erro' => 'Gravação permitida só a partir deste computador.'], 403);

// leitura dos campos do formulário
function texto(string $campo): ?string {
    $v = trim((string) ($_POST[$campo] ?? ''));
    return $v === '' ? null : $v;
}
function inteiro(string $campo, int $min = PHP_INT_MIN, int $max = PHP_INT_MAX): ?int {
    $v = filter_var($_POST[$campo] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => $min, 'max_range' => $max]]);
    return $v === false ? null : $v;
}
function decimal($v): ?float {
    if ($v === null || trim((string) $v) === '') return null;
    $n = (float) str_replace(',', '.', (string) $v);
    return $n > 0 ? round($n, 1) : null;
}

// arquivos de imagem (ficam em imagens/<pasta>/)
function gravarImagem(array $f, string $pasta, string $prefixo): string {
    if ($f['error'] !== UPLOAD_ERR_OK) throw new RuntimeException('Não deu para receber a imagem (limite do PHP: ' . ini_get('upload_max_filesize') . ').');
    $info  = @getimagesize($f['tmp_name']);
    $tipos = [IMAGETYPE_JPEG => 'jpg', IMAGETYPE_PNG => 'png', IMAGETYPE_WEBP => 'webp', IMAGETYPE_GIF => 'gif'];
    if (!$info || !isset($tipos[$info[2]])) throw new RuntimeException('A imagem precisa ser JPG, PNG, WEBP ou GIF.');
    $dir = __DIR__ . "/imagens/$pasta";
    if (!is_dir($dir)) mkdir($dir, 0775, true);
    $nome = $prefixo . '-' . date('YmdHis') . '-' . bin2hex(random_bytes(3)) . '.' . $tipos[$info[2]];
    if (!move_uploaded_file($f['tmp_name'], "$dir/$nome")) throw new RuntimeException("Não consegui gravar em imagens/$pasta.");
    return "imagens/$pasta/$nome";
}
function apagarImagem(?string $caminho): void {          // só apaga o que estiver dentro de imagens/
    if (!$caminho) return;
    $base = realpath(__DIR__ . '/imagens');
    $alvo = realpath(__DIR__ . '/' . $caminho);
    if ($base && $alvo && strpos($alvo, $base . DIRECTORY_SEPARATOR) === 0 && is_file($alvo)) @unlink($alvo);
}
function arquivoEnviado(string $campo): ?array {
    return (empty($_FILES[$campo]) || $_FILES[$campo]['error'] === UPLOAD_ERR_NO_FILE) ? null : $_FILES[$campo];
}

try {
    $repo = new ColecaoRepository(conectar($config));

    switch ($acao) {

    case 'adicionar':
    case 'salvar':
        $id = inteiro('id_jogo', 1);                              // sem id = jogo novo
        $jogo = [
            'nome'            => texto('nome'),
            'franquia'        => texto('franquia'),
            'ano'             => inteiro('ano'),
            'tipo_caixa'      => texto('tipo_caixa') ?? 'Plástica',
            'descricao'       => texto('descricao'),
            'retrocompativel' => empty($_POST['retrocompativel']) ? 0 : 1,
            'id_console'      => null,
        ];
        if (!$jogo['nome'])        responder(['erro' => 'Preencha o nome do jogo.', 'campo' => 'nome']);
        if ($jogo['ano'] === null) responder(['erro' => 'Informe o ano de lançamento.', 'campo' => 'ano']);
        if (!in_array($jogo['tipo_caixa'], TIPOS_CAIXA, true)) responder(['erro' => 'Tipo de caixa inválido.', 'campo' => 'tipo_caixa']);
        $antes = $id ? $repo->imagensDoJogo($id) : null;
        if ($id && !$antes) responder(['erro' => 'Esse jogo não existe mais. Recarregue a página.']);

        $criados = ['console' => null, 'devs' => []];           // para desfazer se o jogo for recusado
        try {
            if (($_POST['id_console'] ?? '') === 'novo') {        // console novo digitado no formulário
                if (!texto('console_nome') || inteiro('console_ano') === null || !texto('console_fabricante'))
                    responder(['erro' => 'Preencha nome, ano e fabricante do novo console.', 'campo' => 'console_nome']);
                $jogo['id_console'] = $criados['console'] = $repo->criarConsole(texto('console_nome'), inteiro('console_ano'),
                    texto('console_fabricante'), decimal($_POST['console_altura_mm'] ?? null),
                    decimal($_POST['console_largura_mm'] ?? null), decimal($_POST['console_espessura_mm'] ?? null));
            } else {
                $jogo['id_console'] = inteiro('id_console', 1);
                if (!$jogo['id_console']) responder(['erro' => 'Escolha o console.', 'campo' => 'id_console']);
            }

            // desenvolvedoras marcadas + as digitadas que ainda não existem
            $devs = array_map('intval', (array) ($_POST['desenvolvedoras'] ?? []));
            foreach (json_decode($_POST['novas_desenvolvedoras'] ?? '[]', true) ?: [] as $n) {
                $nome = trim((string) ($n['nome'] ?? ''));
                if ($nome === '') continue;
                $idDev = $repo->idDesenvolvedora($nome);
                if ($idDev === null) $idDev = $criados['devs'][] = $repo->criarDesenvolvedora($nome, !empty($n['ainda_existe']));
                $devs[] = $idDev;
            }
            $devs = implode(',', array_unique(array_filter($devs)));

            if ($id) $repo->atualizarJogo($id, $jogo, $devs);
            else     $id = $repo->cadastrarJogo($jogo, $devs);

            $repo->definirMedidas($id, decimal($_POST['altura_mm'] ?? null), decimal($_POST['espessura_mm'] ?? null));
            if (array_key_exists('prateleira', $_POST)) {
                $prat = inteiro('prateleira', 0, 20);
                $repo->definirPosicao($id, $prat, inteiro('posicao', 1));
            }
        } catch (PDOException $e) {
            foreach ($criados['devs'] as $d) { try { $repo->removerDesenvolvedora($d); } catch (PDOException $x) {} }
            if ($criados['console']) { try { $repo->removerConsole($criados['console']); } catch (PDOException $x) {} }
            throw $e;
        }

        // imagens: arquivo novo substitui; "remover" apaga
        $avisos = []; $novas = [];
        foreach (PASTAS as $campo => $pasta) {
            try {
                if ($f = arquivoEnviado($campo))              $novas[$campo] = gravarImagem($f, $pasta, (string) $id);
                elseif (!empty($_POST['remover_' . $campo])) $novas[$campo] = '';
            } catch (RuntimeException $e) { $avisos[] = 'O jogo foi salvo, mas uma imagem não: ' . $e->getMessage(); }
        }
        if ($novas) {
            $repo->definirImagens($id, $novas['imagem_capa'] ?? null, $novas['imagem_lombada'] ?? null, $novas['imagem_contracapa'] ?? null);
            if ($antes) foreach ($novas as $campo => $v) if ($antes[$campo] && $antes[$campo] !== $v) apagarImagem($antes[$campo]);
        }
        responder(['ok' => true, 'id_jogo' => $id, 'avisos' => $avisos]);

    case 'remover':
        $id = inteiro('id_jogo', 1);
        $jogo = $id ? $repo->imagensDoJogo($id) : null;
        if (!$jogo) responder(['erro' => 'Esse jogo já tinha sido removido.']);
        $arquivos = array_merge([$jogo['imagem_capa'], $jogo['imagem_lombada'], $jogo['imagem_contracapa']], $repo->extrasDoJogo($id));
        $repo->removerJogo($id);
        foreach ($arquivos as $a) apagarImagem($a);
        responder(['ok' => true, 'nome' => $jogo['nome']]);

    case 'mover':
        $id = inteiro('id_jogo', 1);
        if (!$id) responder(['erro' => 'Jogo não informado.']);
        $repo->definirPosicao($id, inteiro('prateleira', 0, 20), inteiro('posicao', 1));
        responder(['ok' => true]);

    case 'extras_adicionar':
        $id = inteiro('id_jogo', 1);
        $f  = $_FILES['extras'] ?? null;
        if (!$id || !$f || !is_array($f['name'])) responder(['erro' => 'Escolha uma ou mais imagens.']);
        $tipo = in_array($_POST['tipo'] ?? '', TIPOS_EXTRA, true) ? $_POST['tipo'] : 'Outro';
        $ok = 0; $avisos = [];
        foreach ($f['name'] as $i => $nome) {
            if ($f['error'][$i] === UPLOAD_ERR_NO_FILE) continue;
            try {
                $caminho = gravarImagem(['tmp_name' => $f['tmp_name'][$i], 'error' => $f['error'][$i]], 'extras', $id . '-extra');
                $repo->adicionarExtra($id, $caminho, $tipo, trim((string) ($_POST['legenda'] ?? '')));
                $ok++;
            } catch (RuntimeException $e) { $avisos[] = "$nome: " . $e->getMessage(); }
        }
        if (!$ok) responder(['erro' => $avisos ? implode(' ', $avisos) : 'Nenhuma imagem foi enviada.']);
        responder(['ok' => true, 'enviadas' => $ok, 'avisos' => $avisos]);

    case 'extra_remover':
        $idExtra = inteiro('id_extra', 1);
        if (!$idExtra) responder(['erro' => 'Imagem não informada.']);
        apagarImagem($repo->removerExtra($idExtra));
        responder(['ok' => true]);

    case 'console_medidas':
        $lista = json_decode($_POST['consoles'] ?? '[]', true);
        if (!is_array($lista) || !$lista) responder(['erro' => 'Nenhuma medida enviada.']);
        foreach ($lista as $c) {
            $idC = filter_var($c['id_console'] ?? null, FILTER_VALIDATE_INT);
            if ($idC) $repo->medidasConsole($idC, decimal($c['altura_mm'] ?? null), decimal($c['largura_mm'] ?? null), decimal($c['espessura_mm'] ?? null));
        }
        responder(['ok' => true]);

    default:
        responder(['erro' => 'Ação desconhecida.'], 400);
    }
} catch (PDOException $e) {
    responder(['erro' => mensagemBanco($e)]);
} catch (RuntimeException $e) {
    responder(['erro' => $e->getMessage()]);
}
