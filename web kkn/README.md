# Portal Resmi KKN Kelompok 36 Desa Cihaur

Portal pengabdian masyarakat Universitas Islam KH. Ruhiat Cipasung.

## Teknologi
- Next.js App Router + TypeScript
- Tailwind CSS v4
- Supabase Database, Auth, Storage
- Lucide React, Framer Motion-ready, Recharts-ready, Sonner

## Menjalankan secara lokal
1. Install Node.js 20.9+.
2. Jalankan `npm install`.
3. Salin `.env.example` menjadi `.env.local`.
4. Isi `NEXT_PUBLIC_SUPABASE_URL` dan `NEXT_PUBLIC_SUPABASE_ANON_KEY` dari Supabase Project Settings → API.
5. Jalankan SQL pada `supabase/schema.sql` melalui Supabase SQL Editor.
6. Jalankan `npm run dev`, lalu buka http://localhost:3000.

Tanpa konfigurasi Supabase, halaman publik tetap dapat dibuka dalam keadaan kosong (empty state); autentikasi dan pengelolaan data memerlukan Supabase.

## Menyiapkan administrator
1. Buat akun melalui Supabase Authentication → Users → Add user.
2. Salin UUID user tersebut.
3. Jalankan SQL berikut di Supabase SQL Editor:
   ```sql
   insert into public.profiles(id, full_name, role)
   values ('UUID-USER', 'Administrator Portal', 'admin')
   on conflict (id) do update set role='admin';
   ```
4. Masuk melalui `/admin/login`.

## Deploy ke Vercel
1. Push project ke repository GitHub `mansurcep20-alt/Portal-kkn-cihaur`.
2. Import repository tersebut di Vercel atau hubungkan ke project `kkn36-cihaur`.
3. Tambahkan environment variables:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
   - `NEXT_PUBLIC_SITE_URL`
4. Deploy branch `main`.

## Keamanan
- Jangan pernah menaruh `SUPABASE_SERVICE_ROLE_KEY` di frontend atau repository.
- RLS wajib aktif. Jalankan schema SQL sebelum membuat konten.
- Hanya akun dengan `profiles.role = 'admin'` yang boleh mengubah konten.
- Buat backup database secara berkala.

## Catatan pengembangan
Konten desa, sambutan, anggota, dan statistik tidak diisi dengan angka atau fakta rekaan. Tambahkan data yang telah diverifikasi melalui dashboard Supabase/admin sebelum dipublikasikan.
