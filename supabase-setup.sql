-- Pokreni u Supabase > SQL Editor
alter table giveaways enable row level security;
alter table deals enable row level security;
create policy "citanje giveaways" on giveaways for select using (true);
create policy "citanje deals" on deals for select using (true);
create policy "admin pise giveaways" on giveaways for all to authenticated using (true) with check (true);
create policy "admin pise deals" on deals for all to authenticated using (true) with check (true);
-- brojac klikova (radi za svaki tip id-a)
create or replace function increment_clicks(gid text) returns void
language sql security definer set search_path=public as $$
  update giveaways set clicks=coalesce(clicks,0)+1 where id::text=gid $$;
grant execute on function increment_clicks(text) to anon, authenticated;
-- Zatim: Authentication > Users > Add user (tvoj admin email + lozinka),
-- a u Authentication > Sign In / Providers ISKLJUCI "Allow new users to sign up".
