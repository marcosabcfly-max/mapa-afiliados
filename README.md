# M.A.P.A. Afiliados

Painel web privado para análise de oportunidades de produtos afiliados.

## Acesso e configuração

1. Abra o endereço publicado na Vercel.
2. Na tela inicial, informe a Project URL e a chave pública (Publishable/anon) do Supabase.
3. Entre com um usuário criado previamente em Supabase Authentication.
4. O painel carrega somente após autenticação.

A URL e a chave pública ficam salvas no armazenamento local do navegador para facilitar os próximos acessos naquele dispositivo. Em outro dispositivo, informe os mesmos dados de conexão e entre com sua conta.

**Nunca use a chave Secret ou service_role no navegador.** Não habilite cadastro público sem revisar as políticas de segurança.

## Persistência atual

- Produtos: leitura, criação, edição e exclusão no Supabase.
- Observações de concorrência: leitura e criação no Supabase.
- Login: Supabase Auth com e-mail e senha.
- Isolamento: políticas RLS baseadas em `auth.uid() = user_id`.

As métricas de vídeos atualmente exibidas no cadastro de produto são campos agregados do produto. A interface ainda não oferece CRUD individual para a tabela `video_performance`. Importação de backup JSON para a nuvem também não está habilitada nesta versão.

## Segurança

As tabelas `products`, `competitor_observations` e `video_performance` devem ter RLS ativado e políticas para SELECT, INSERT, UPDATE e DELETE, limitadas ao usuário autenticado. A política deve validar também que `product_id` pertença ao mesmo usuário nas tabelas relacionadas.

## Limites

- Não coleta automaticamente catálogo, vendas ou comissões das plataformas.
- Não raspa páginas nem acessa áreas privadas.
- A pesquisa de concorrência é registrada manualmente.
- A pontuação depende da qualidade dos dados informados e não garante vendas.
- O gerador de roteiros usa modelos locais; não chama uma API externa de IA.
- Publicação automática não está implementada.
