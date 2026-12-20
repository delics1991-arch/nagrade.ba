-- Dodaje igre AS (novogodišnja) i Eliksir/Biomed (Zimski favoriti).
-- Pokreni u Supabase > SQL Editor > Run (poslije supabase-setup.sql).
-- Može se pokrenuti više puta bez duplikata.

delete from public.giveaways where title = 'Best & MADI – 10 poklon paketa';

insert into public.giveaways
  (title, organizer, platform, category, link, image_url, start_date, end_date, rules, is_pinned, is_verified, quick_entry)
select * from (values
 ('Zimski favoriti – Eliksir poklon-paket'::text,
  'Biljna apoteka Biomed & Eliksir Phytopharm'::text, 'Facebook'::text, 'Ljepota & Moda'::text,
  'https://www.facebook.com/biomedsarajevo/posts/pfbid02Ud8RqstP7uhGuK1reLNjTRjzGHMf143j79rRXuv58PuNuCpzkBaii57ezvoYU2JGl'::text,
  'img/eliksir-zimski-favoriti.jpg'::text,
  '2026-12-18 00:00:00+01'::timestamptz, '2026-12-20 23:59:00+01'::timestamptz,
  array['Zaprati Facebook stranicu Biljna apoteka Biomed','Zaprati Facebook stranicu Eliksir Phytopharm','Zaprati Instagram profil Eliksir Phytopharm','Lajkaj objavu','U komentaru odgovori: Koji proizvod iz ovog paketa bi te najviše obradovao?']::text[],
  true, true, false),
 ('Novogodišnja nagradna igra – 5 poklon paketa'::text,
  'AS-maloprodaje'::text, 'Facebook'::text, 'Ostalo'::text,
  'https://www.facebook.com/ASmaloprodaje/posts/pfbid02iXY339D8N6QJUGPjhsUQyqcvhj5UmMLJuHumpNfA7QJBzPbCo84eY4vmyDAqax8Ul'::text,
  'img/as-novogodisnja.jpg'::text,
  now(), '2026-12-31 23:59:00+01'::timestamptz,
  array['Zapratite Facebook stranicu AS-maloprodaje','Lajkujte objavu','Podijelite novogodišnji letak akcije']::text[],
  true, true, false)
) as v(title, organizer, platform, category, link, image_url, start_date, end_date, rules, is_pinned, is_verified, quick_entry)
where not exists (select 1 from public.giveaways g where g.title = v.title);
