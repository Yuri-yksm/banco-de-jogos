# Banco de Jogos

Trabalho da disciplina de **Banco de Dados**: a minha coleção de jogos físicos virou um banco MySQL, com uma página web que mostra a estante e uma apresentação que roda cada item direto no banco.

## Arquivos

| Arquivo | O que é |
|---|---|
| `banco_jogos.sql` | O banco completo: tabelas, dados (72 jogos em 5 consoles), views, function, procedures e triggers |
| `biblioteca.html` | A estante. O botão **Ver o banco** mostra a tabela, view, procedure ou trigger por trás de cada coisa da tela |
| `apresentacao.html` | A apresentação dos 12 itens. Em cada item, o botão verde executa o exemplo no banco e mostra o resultado |
| `api.php` | A ponte entre as páginas e o banco: consulta o MySQL e responde em JSON |
| `imagens/` | Fotos das caixas (capas, lombadas, contracapas e extras) |

## Como rodar (XAMPP)

1. Instale o [XAMPP](https://www.apachefriends.org/) e ligue o **Apache** e o **MySQL** no painel.
2. Copie esta pasta para `C:\xampp\htdocs\biblioteca`.
3. Importe o banco. Pelo phpMyAdmin: **Importar** → `banco_jogos.sql`. Ou pelo terminal:
   ```
   C:\xampp\mysql\bin\mysql.exe -u root < banco_jogos.sql
   ```
   O arquivo já cria o banco `banco_jogos`.
4. Abra no navegador:
   - Estante: http://localhost/biblioteca/biblioteca.html
   - Apresentação: http://localhost/biblioteca/apresentacao.html

A conexão usa `root` sem senha na porta 3306 (padrão do XAMPP). Para mudar, crie um `config.php` que devolva, por exemplo, `['senha' => '...']`.

## O banco (`banco_jogos`)

- **Tabelas (6):** `console`, `jogo`, `desenvolvedora`, `jogo_desenvolvedora` (N:M), `jogo_extra` (1:N) e `log_alteracoes` (histórico gravado pelos triggers).
- **Views (5):** `vw_biblioteca`, `vw_jogos_por_console`, `vw_franquias`, `vw_jogos_estudios_extintos`, `vw_ranking_desenvolvedoras`.
- **Function (1):** `fn_total_jogos_desenvolvedora`.
- **Procedures (14):** cadastro, edição, remoção, posição na estante, medidas, imagens, busca e resumo da coleção. `sp_cadastrar_jogo` e `sp_atualizar_jogo` usam transação com `ROLLBACK`.
- **Triggers (8):** os `BEFORE` recusam dado errado (por exemplo, jogo com ano anterior ao console); os `AFTER` gravam em `log_alteracoes`.
- **Índices além das chaves (3):** `idx_jogo_franquia`, `idx_jogo_lugar` (prateleira, posição) e `idx_jogo_ano`.

## Como a API funciona

- Todo o SQL da estante fica numa classe só (`ColecaoRepository`, padrão Repository).
- Todo comando usa **consulta parametrizada** (`prepare` com `?` + `execute`), o que impede SQL injection.
- Toda gravação passa por uma stored procedure, então as transações e os triggers continuam valendo.
- As gravações e as demonstrações da apresentação só respondem no próprio computador (localhost).
