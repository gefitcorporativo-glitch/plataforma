-- ============================================================
-- Encerramento de campanha (03/12/2026)
-- Fotografia do fechamento, trava e envio de cards para outra campanha.
-- Rodar no Supabase GeFit (irwvagffrguiljaxrzmd). Pode rodar mais de uma vez.
-- Nas cópias dos clientes, trocar o nome das tabelas pelo prefixo do cliente.
-- ============================================================
alter table campanhas add column if not exists fechamento jsonb;
alter table campanhas add column if not exists encerrada_em bigint;
alter table campanhas add column if not exists encerrada_por text;

alter table campanha_cards add column if not exists origem_campanha_id text;
alter table campanha_cards add column if not exists origem_campanha_nome text;
alter table campanha_cards add column if not exists movido_em bigint;

notify pgrst, 'reload schema';
