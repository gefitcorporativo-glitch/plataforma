-- ============================================================
-- CONTA DA ACADEMIA (cadastro completo) · tabela central de todos os Hubs
-- Base: Supabase gefit-plataforma (irwvagffrguiljaxrzmd)
-- NÃO RODAR antes da Onda 1 (1A) aplicada. Executor: Caveira, com o ok do Nelson
-- (trava 1 e trava 5 do QUADRO.md). Fazer backup antes.
-- Sem senhas, tokens ou chaves em nenhum campo: só dados cadastrais e IDs públicos.
-- ============================================================

create table if not exists public.contas_academia (
  academia_id   uuid primary key,
  hub           text not null,                       -- ex.: matriz, powerfit, rgcave, eagler
  dados         jsonb not null default '{}'::jsonb,  -- empresa, endereço, contato, responsáveis, marca, redes, estrutura digital
  completo_pct  smallint not null default 0 check (completo_pct between 0 and 100),
  atualizado_por uuid,
  atualizado_em timestamptz not null default now()
);

comment on table public.contas_academia is 'Cadastro completo de cada academia (Conta da academia no Hub de Gestão). Lido pelos Documentos GeFit.';
create index if not exists contas_academia_hub_idx on public.contas_academia (hub);

-- Segurança: RLS ligado desde o início. Sem política, a chave pública não lê nem grava.
alter table public.contas_academia enable row level security;

-- POLÍTICAS: definir junto com o modelo de acesso da Onda 1
-- (a própria academia lê e grava só a sua linha; admin GeFit lê todas).
-- Não criar política aberta para "anon".
-- Enquanto não houver política, a tela salva os dados só no navegador e avisa o usuário.
