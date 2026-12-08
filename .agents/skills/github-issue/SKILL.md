---
name: github-issue
description: Draft or create self-contained GitHub issues for the CryptoVault API or web client. Use when asked to open an issue, record a bug or follow-up, or turn backlog items into issues. Applies the repository's label taxonomy and checks for duplicates.
---

# GitHub issues do CryptoVault

1. Confirme o repositório pelo diretório de trabalho e pelo remote Git. Use `gh -R OWNER/REPO` em todos os comandos que aceitam `--repo` quando o destino precisar ser explícito. Para trabalho envolvendo API e web, abra a issue onde a entrega principal será implementada e relacione as dependências no corpo.
2. Busque duplicatas com `gh issue list --state all --search "<keywords>" --limit 20`. Se já houver uma issue aberta equivalente, informe seu link e acrescente contexto apenas quando o usuário autorizar um comentário. Se uma issue fechada preceder o novo trabalho, cite-a como regressão ou continuação.
3. Defina uma entrega por issue, com título em inglês no imperativo, em sentence case e sem ponto final. Divida entregas independentes quando cada uma puder ser verificada separadamente. Crie as filhas primeiro se a issue pai precisar listar seus números.
4. Escreva o corpo em inglês. Use `Context`, `Acceptance criteria` e `References` sempre. Para bugs, inclua `Steps to reproduce` e `Expected vs. actual`. Use `Proposal` para mudanças planejadas ou quando a correção do bug já for conhecida. Registre `Open questions` e `Out of scope` se afetarem a implementação. Referencie arquivos e símbolos que existam e descreva efeitos no contrato entre API e web, incluindo quem precisa atualizar o consumidor. Mantenha dados de usuários, credenciais e conteúdo de arquivos fora do corpo.
5. Consulte as labels com `gh label list` e milestones abertas com `gh api 'repos/{owner}/{repo}/milestones' --paginate --jq '.[].title'`. Atribua milestone quando uma existente se aplicar claramente. O script [sync-labels.sh](scripts/sync-labels.sh) cadastra labels faltantes no repositório selecionado e preserva as existentes. Execute-o a partir do repositório correto, com autorização para criar labels.
6. Crie a issue quando o usuário tiver autorizado a publicação. Para itens identificados em outra tarefa, proponha título, labels e resumo ao final. Ao publicar, use `gh issue create --title "<title>" --label "<labels>" --body-file "$issue_body"` com um arquivo temporário contendo o Markdown. Adicione `--milestone` quando cabível e reporte a URL, o título e as labels. Use `Closes #N` ou `Refs #N` nos commits relacionados quando o usuário solicitar o commit.

## Labels

Selecione exatamente um `type:*`, um `priority:*`, um `size:*` e ao menos um `area:*`. O script mantém os nomes e as descrições. Cadastre novas categorias na taxonomia antes de usá-las.

- Tipo. `feature`, `bug`, `refactor`, `perf`, `docs`, `test` ou `chore`.
- Área. Na API, use o app afetado em `apps/` ou `setup` para configuração Django. No web, use `ui` para páginas, componentes, estilos e navegação, `api-client` para serviços, contratos e integração HTTP, ou `tooling` para build e ferramentas. Ambos aceitam `ci` e `deploy`.
- Prioridade. `high` para produção indisponível, falhas de integridade, perdas ou vazamentos, ou bloqueios do milestone. `medium` para trabalho planejado. `low` para acabamento que pode esperar.
- Tamanho. `s` para poucos arquivos e uma verificação curta. `m` para uma entrega completa em uma área. `l` para mudanças transversais, migrações ou decisões de design que ainda precisam de uma especificação ou divisão.
