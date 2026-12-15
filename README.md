# M.A.P.A. Afiliados — MVP 0.1

## O que já funciona
- Cadastro e edição de produtos.
- Pontuação M.A.P.A. ponderada de 0 a 100.
- Ranking automático e classificação de prioridade.
- Registro de observações de concorrência (link, views, gancho, formato e comentários).
- Gerador inicial de roteiros por produto, objetivo e formato.
- Métricas de vídeos e comissões registradas no cadastro.
- Exportação CSV e backup/importação JSON.
- Modo local funcional no navegador.
- Arquivo SQL inicial para Supabase.

## Como abrir
1. Extraia o ZIP.
2. Abra `index.html` em um navegador moderno.
3. Cadastre os produtos e use as abas.

Os dados locais ficam no armazenamento do navegador. Faça backups em `Dados e conexão`.

## Banco de dados Supabase
1. Crie um projeto Supabase.
2. Execute `supabase_schema.sql` no SQL Editor.
3. Configure autenticação e políticas RLS seguras.
4. Insira a Project URL e a chave pública anon/publishable na tela `Dados e conexão`.

**Importante:** a conexão Supabase desta versão é um esqueleto inicial de leitura/sincronização e requer ajuste do esquema de autenticação/RLS para produção. Não use service_role no navegador. A persistência de escrita em nuvem e sincronização multiusuário ainda precisam ser concluídas e testadas.

## Limites do MVP
- Não coleta automaticamente catálogo, vendas ou comissão das plataformas.
- Não raspa páginas nem acessa áreas privadas.
- A pesquisa de concorrência é registrada manualmente.
- A pontuação depende da qualidade dos dados informados.
- A geração de roteiro é baseada em modelos locais; não chama uma API de IA.
- Publicação automática não está implementada.

## Próximas entregas recomendadas
1. Autenticação e persistência Supabase completa (CRUD).
2. Importadores CSV específicos para relatórios de cada plataforma.
3. Conectores oficiais autorizados, se a conta tiver acesso.
4. Integração de IA para análise de comentários e roteiros.
5. Relatórios e alertas programados via n8n.
