# Pusat Bantuan Find Estimate FES

Repo dokumentasi publik (statis) untuk **Find Estimate FES** (Android & Windows).
Sengaja dipisahkan dari source code aplikasi/server agar aman dipublikasikan melalui **GitHub Pages**.

## Cara Menerbitkan ke GitHub Pages

1. Buat **repository publik baru** di GitHub (misalnya `fes-docs`), biarkan kosong (tanpa README).
2. Ekstrak seluruh isi folder `fes-docs` ke komputer Anda.
3. Jalankan `push_to_github.bat` (Windows) — atau jalankan perintah manual di dalam folder `fes-docs`:
   ```bash
   git init
   git branch -M main
   git add .
   git commit -m "docs: initial Find Estimate FES help center"
   git remote add origin https://github.com/USERNAME/fes-docs.git
   git push -u origin main
   ```
4. Di GitHub, buka **Settings → Pages**:
   - **Source:** `Deploy from a branch`
   - **Branch:** `main` / `/ (root)` → **Save**
5. Tunggu ~1 menit, URL publik Anda akan aktif di:
   `https://USERNAME.github.io/fes-docs/`
6. Tambahkan baris berikut di `server/.env` lalu restart server:
   ```env
   FES_HELP_DOCS_URL=https://USERNAME.github.io/fes-docs/
   ```

Tombol **Panduan Lengkap** di dialog **FAQ** aplikasi akan otomatis muncul dan mengarah ke halaman ini.
