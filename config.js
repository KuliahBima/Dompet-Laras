// ============================================================
// KONFIGURASI SUPABASE (OPSIONAL: untuk sinkron/backup otomatis ke cloud)
// Kosongkan saja kalau tidak memakai cloud. Aplikasi tetap jalan normal.
//
// Bisa pakai project Supabase yang SAMA dengan Bima Finance:
// salin supabaseUrl & supabaseKey dari config.js Bima Finance.
//
// Kunci "anon" / "publishable" AMAN ditaruh di sini karena data dilindungi
// Row Level Security + login. JANGAN PERNAH isi kunci "service_role" / "secret".
// ============================================================
window.LARAS_CONFIG = {
  supabaseUrl: 'https://tjullouqmltnvbmbovga.supabase.co',   // contoh: 'https://abcdefghijkl.supabase.co'
  supabaseKey: 'sb_publishable_xbQQyv5KDBwMu2aCgcJncg_oKMwsO3e'    // contoh: 'sb_publishable_xxxxx'
};
