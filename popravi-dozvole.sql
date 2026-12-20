-- 3b) DOZVOLE NA TABELAMA (GRANT) -------------------------------
-- Bez ovoga Supabase vraća "permission denied for table ..." (greška 42501).
grant usage on schema public to anon, authenticated;
grant select on public.giveaways, public.deals, public.winners to anon, authenticated;
grant insert, update, delete on public.giveaways, public.deals, public.winners to authenticated;
grant insert on public.reports, public.inquiries to anon, authenticated;
grant select, delete on public.reports, public.inquiries to authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;

