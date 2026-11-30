-- Matriz GeFit · Pacote da consultora (Meu dia, prazo da lista, Lançar recebimento)
-- Rodar no Supabase das plataformas (projeto irwvagffrguiljaxrzmd), SQL Editor. Pode rodar mais de uma vez.

alter table campanhas add column if not exists prazo_primeiras_dias int;
alter table campanhas add column if not exists prazo_primeiras_data text;
alter table vendas add column if not exists plano_duracao text;

notify pgrst, 'reload schema';
