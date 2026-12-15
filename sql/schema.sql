-- Kayseri Sever - Supabase şeması
-- Supabase > SQL Editor > New query içine yapıştırıp "Run" ile çalıştırın.

create table if not exists public.places (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid references auth.users(id) on delete set null default auth.uid(),
  kind        text not null default 'mekan' check (kind in ('mekan','etkinlik')),
  name        text not null check (char_length(name) between 2 and 100),
  district    text check (char_length(district) <= 60),
  description text check (char_length(description) <= 600),
  tip         text check (char_length(tip) <= 280),   -- "burada gezmenin güzel yönü" ara sözü
  event_date  date,
  created_at  timestamptz not null default now()
);

create index if not exists places_created_idx on public.places (created_at desc);

-- Row Level Security
alter table public.places enable row level security;

drop policy if exists "Herkes okuyabilir"            on public.places;
drop policy if exists "Üyeler ekleyebilir"           on public.places;
drop policy if exists "Sahibi güncelleyebilir"       on public.places;
drop policy if exists "Sahibi silebilir"             on public.places;

-- Herkes (giriş yapmamış dahil) ortak veriyi görür
create policy "Herkes okuyabilir" on public.places
  for select to anon, authenticated using (true);

-- Sadece giriş yapmış kullanıcı, kendi adına kayıt ekler
create policy "Üyeler ekleyebilir" on public.places
  for insert to authenticated with check (auth.uid() = user_id);

-- Kayıt sahibi güncelleyebilir / silebilir
create policy "Sahibi güncelleyebilir" on public.places
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "Sahibi silebilir" on public.places
  for delete to authenticated using (auth.uid() = user_id);

-- Örnek veriler (user_id boş: herkes görür, kimse değiştiremez)
insert into public.places (kind, name, district, description, tip, event_date) values
('mekan','Kayseri Kalesi','Melikgazi','Şehrin tam kalbinde duran, Selçuklu ve Osmanlı izleri taşıyan siyah volkanik taştan kale.','Akşamüstü ışığında kalenin önünde yürümek çok romantik, fotoğraf için en güzel an gün batımı.',null),
('mekan','Erciyes Dağı','Tomarza / Hacılar','Kışın kayak, yazın yürüyüş ve manzara için Orta Anadolu''nun en yüksek zirvesi.','Teleferikten yukarı çıkarken tüm Kayseri ayağınızın altında; sıcak bir çayla manzarayı izleyin.',null),
('mekan','Sultan Sazlığı Milli Parkı','Develi','Kuşların, sazlıkların ve sessizliğin buluştuğu eşsiz bir sulak alan.','Sabah erken saatte kuş gözlemi yapmak kalbinizi yumuşatır.',null),
('mekan','Hunat Hatun Külliyesi','Melikgazi','Anadolu''daki ilk Selçuklu kadın eseri külliyelerinden biri; cami, medrese ve hamam bir arada.','Taş işçiliğini yakından görmek için yavaş yavaş gezin; avlusu çok huzurlu.',null),
('mekan','Güpgüpoğlu Konağı','Melikgazi','Kayseri evlerinin zarif mimarisini gösteren, Etnografya Müzesi olarak gezilen konak.','Odalardaki eski Kayseri yaşamı sahneleri, sevdiklerinizle sohbet açan güzel bir mola.',null),
('etkinlik','Kayseri Mantı Günü Buluşması','Cumhuriyet Meydanı','Dünyaca ünlü Kayseri mantısını birlikte yiyip tanıştığımız hayali örnek etkinlik.','Mantıyı sarımsaklı yoğurt ve sumakla yemek, buluşmanın en tatlı kısmı.', current_date + 30);
