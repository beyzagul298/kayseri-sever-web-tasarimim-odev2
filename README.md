# Kayseri Sever 💗
🔗 **Canlı site:** https://beyzagul298.github.io/kayseri-sever-web-tasarimim-odev2/

📦 **GitHub repo:** https://github.com/beyzagul298/kayseri-sever-web-tasarimim-odev2

🗄️ **Veritabanı:** Supabase (SQL: `sql/schema.sql`)

Kayseri için etkinlik/mekan rehberi. Herkes ortak veriyi görür; giriş yapan kullanıcı yeni yer ekler, kendi eklediklerini düzenler/siler. Arayüz varsayılan olarak Türkçedir, EN/TR düğmesiyle İngilizceye geçilir.

**Teknoloji:** HTML + CSS + JavaScript (tek `index.html`), Supabase (PostgreSQL + Auth + RLS), GitHub Pages.

## Dosyalar
```
index.html        -> tüm uygulama (HTML + CSS + JS)
sql/schema.sql    -> tablo, RLS politikaları, örnek veriler
README.md
```

## 1) Supabase hesabı ve proje
1. https://supabase.com adresine git, **Start your project** > **Sign in with GitHub** (veya e-posta) ile hesap aç.
2. **New project** de. Organization seç, proje adı `kayseri-sever`, güçlü bir **Database Password** yaz (bir yere kaydet), bölge olarak `Frankfurt` seç, **Create new project**'e bas. 1-2 dakika bekle.

## 2) SQL'i çalıştırma
1. Sol menüden **SQL Editor** > **New query**.
2. `sql/schema.sql` dosyasının tamamını kopyala, editöre yapıştır.
3. **Run** (Ctrl+Enter). "Success" yazısını gör.
4. **Table Editor** > `places` tablosunda örnek kayıtları gör. **Authentication > Policies** altında 4 RLS politikası görünmeli.

## 3) Bağlantı bilgilerini alma
1. **Project Settings (dişli) > API** (veya **Connect**) sayfasına git.
2. **Project URL** ve **anon public** (publishable) anahtarını kopyala.
3. `index.html` içinde şu satırları bul ve değiştir:
```js
const SUPABASE_URL = "https://xxxx.supabase.co";
const SUPABASE_ANON_KEY = "eyJ...anon-public-key...";
```
> ⚠️ `service_role` anahtarını **asla** kullanma veya GitHub'a koyma. `anon` anahtar herkese açıktır, güvenliği RLS sağlar.

4. Kolay test için: **Authentication > Providers > Email** içinde **Confirm email** seçeneğini kapat (hoca e-posta doğrulaması beklemeden kayıt olabilsin).

## 4) Bilgisayarda test
- En kolay: `index.html` dosyasına çift tıkla (tarayıcıda açılır).
- Önerilen (VS Code): **Live Server** eklentisiyle "Go Live".
- Veya terminalde: `python -m http.server 8000` ve tarayıcıda http://localhost:8000
- Kontrol: örnek kartlar listelenmeli > **Giriş yap > Kayıt ol** > yeni yer ekle, düzenle, sil.

## 5) GitHub'a yükleme
1. https://github.com > sağ üst **+ > New repository**. Ad: `kayseri-sever`, **Public**, README/gitignore ekleme, **Create repository**.
2. Proje klasöründe terminal aç ve sırayla çalıştır (`KULLANICI_ADIN` yerine GitHub kullanıcı adın):
```bash
git init
git add .
git commit -m "Kayseri Sever ilk sürüm"
git branch -M main
git remote add origin https://github.com/KULLANICI_ADIN/kayseri-sever.git
git push -u origin main
```
Şifre sorarsa GitHub **Personal Access Token** kullan (Settings > Developer settings > Tokens) veya GitHub Desktop ile yükle.

Sonradan değişiklik için: `git add .` > `git commit -m "mesaj"` > `git push`

## 6) GitHub Pages ile yayınlama
1. Repository sayfasında **Settings > Pages**.
2. **Build and deployment > Source:** `Deploy from a branch`.
3. **Branch:** `main`, klasör: `/ (root)` > **Save**.
4. 1-3 dakika sonra sayfanın üstünde **"Your site is live at ..."** görünür.
5. Bağlantı: `https://KULLANICI_ADIN.github.io/kayseri-sever/` (Settings > Pages ekranında veya repo ana sayfasında sağdaki **Deployments** bölümünde de bulunur).

## 7) Yayında kontrol listesi
- [ ] Sayfa açılıyor, kalpler uçuşuyor, örnek kartlar görünüyor
- [ ] TR/EN düğmesi çalışıyor
- [ ] Kayıt ol / giriş yap çalışıyor
- [ ] Yer ekleme, düzenleme, silme çalışıyor (Supabase Table Editor'da da görünür)
- [ ] Başka kullanıcıyla giriş yapınca onun kayıtlarında Düzenle/Sil görünmüyor (RLS)
- [ ] Telefonda ve masaüstünde düzgün görünüyor
- [ ] F12 > Console'da hata yok

## Hazırlayan
**Beyza Gül Davarcı** – Öğrenci No: 26905006
Sorun çıkarsa: Supabase URL/anon key doğru mu, SQL çalıştı mı, Pages için `main` ve root seçili mi kontrol et.

## Hocaya teslim
Repo bağlantısı: `https://github.com/KULLANICI_ADIN/kayseri-sever`
Canlı site: `https://KULLANICI_ADIN.github.io/kayseri-sever/`
