NAGRADEBIH — PRODUKCIJSKA VERZIJA (nagradebih.netlify.app)

SUPABASE (jednom)
1. SQL Editor: pokreni supabase-setup.sql, zatim dodaj-igre.sql.
2. Authentication > Users > Add user > Create new user:
     Email:    admin@nagradebih.ba      (tačno ovako; to je ADMIN_EMAIL u index.html)
     Password: Facundo
     Uključi "Auto Confirm User".
3. SQL Editor, pokreni:
     update auth.users set raw_app_meta_data = coalesce(raw_app_meta_data,'{}'::jsonb) || '{"role":"admin"}'::jsonb
     where email = 'admin@nagradebih.ba';
4. Authentication > Sign In / Providers: isključi "Allow new users to sign up".

NETLIFY
Prevuci cijeli folder (index.html, manifest.json, sw.js, icone, folder img) na Netlify.
Folder img MORA ići zajedno (banneri igara i slika za dijeljenje linka).

ADMIN PRIJAVA
Info (i) > Admin pristup. Email je proizvoljan, lozinka je ona iz Supabasea.
Poruke pri neuspjeloj prijavi kažu tačan razlog (pogrešna lozinka / nalog ne postoji / nema admin ulogu).

VIBER OBAVIJESTI
Admin > Igre > dugme "📋 Viber" kopira gotovu poruku s direktnim linkom na igru
(https://nagradebih.netlify.app/#igra<ID>). Zalijepi je u Viber kanal.

UPITI FIRMI
Forma "Reklamiraj se" šalje mail preko Web3Forms (na adresu s kojom si registrovao ključ)
i sprema upit u Supabase (Admin > Upiti 📩).

NAPOMENE
- Igre čiji je datum početka u budućnosti prikazuju se kao "Uskoro".
- Tajmer na sažetim "Odigrano" karticama broji do datuma završetka igre (= izvlačenje).
- Stranica "Privatnost i uslovi" je opći predložak, ne pravni savjet.
