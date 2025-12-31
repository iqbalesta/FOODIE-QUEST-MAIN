# FoodieQuest - Panduan Setup & Menjalankan

## ✅ Status Saat Ini
Semua bug telah diperbaiki. Aplikasi siap untuk dijalankan.

---

## 📋 Persyaratan

### 1. Supabase Project
Anda memerlukan Supabase project yang sudah ter-setup. Buat di [supabase.com](https://supabase.com)

### 2. Database Tables
Buat 3 table di Supabase dengan struktur berikut:

#### Table: `recipes`
```sql
CREATE TABLE recipes (
  id BIGINT PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  description TEXT,
  ingredients TEXT,
  instructions TEXT,
  image_url TEXT,
  rating FLOAT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);
```

#### Table: `food_photos`
```sql
CREATE TABLE food_photos (
  id BIGINT PRIMARY KEY DEFAULT gen_random_uuid(),
  image_url TEXT NOT NULL,
  caption TEXT,
  created_at TIMESTAMPTZ DEFAULT now()
);
```

### 3. Storage Bucket
Buat storage bucket dengan nama: `food-photos`
- Policies: Pastikan public read access sudah di-set

---

## 🔧 Setup

### Step 1: Konfigurasi Supabase Credentials
Edit file [lib/services/supabase_service.dart](lib/services/supabase_service.dart):

```dart
static const String supabaseUrl = 'https://YOUR_PROJECT.supabase.co';
static const String supabaseAnonKey = 'YOUR_ANON_KEY_HERE';
```

**Cara mendapatkan credentials:**
1. Login ke Supabase console
2. Project settings → API
3. Copy "Project URL" dan "anon public key"

### Step 2: Install Dependencies
```bash
flutter pub get
```

### Step 3: Run Aplikasi

**Development Mode (Hot Reload):**
```bash
flutter run
```

**Release Mode (Production):**
```bash
flutter run --release
```

**iOS:**
```bash
flutter run -d ios
```

**Android:**
```bash
flutter run -d android
```

**Web:**
```bash
flutter run -d chrome
```

---

## 🧪 Testing

### Run All Tests
```bash
flutter test
```

### Run Specific Test
```bash
flutter test test/widget_test.dart -k "Recipe list"
```

### Test dengan Coverage
```bash
flutter test --coverage
```

### Analyze Code
```bash
flutter analyze
```

---

## 🐛 Troubleshooting

### Error: "You must initialize the supabase instance before calling Supabase.instance"
**Solution:** 
- Pastikan `supabaseUrl` dan `supabaseAnonKey` sudah diisi dengan benar
- Pastikan credentials ada di [lib/services/supabase_service.dart](lib/services/supabase_service.dart)

### Error: "Table does not exist"
**Solution:**
- Verifikasi database tables sudah dibuat di Supabase
- Pastikan table names sesuai: `recipes`, `food_photos`

### Error: "Storage bucket not found"
**Solution:**
- Pastikan bucket `food-photos` sudah dibuat di Supabase Storage
- Verifikasi bucket permissions sudah di-set untuk public read

### Image tidak muncul saat upload
**Solution:**
- Pastikan storage bucket policies memungkinkan public access
- Check network request di Developer Tools
- Verifikasi URL yang di-return dari upload request

---

## 📱 Fitur Aplikasi

### 1. **Recipes Tab**
- Tampilkan list resep dari database
- Search resep berdasarkan title
- Tap untuk lihat detail resep
- Favorite/unfavorite dengan icon button

### 2. **Photos Tab**
- Tampilkan grid photo yang di-upload user
- Lihat caption dan upload time

### 3. **Favorites Tab**
- Tampilkan list resep favorit
- Delete dari favorites
- Tap untuk lihat detail

### 4. **Upload Button** (FAB)
- Floating action button untuk upload foto
- Pick dari gallery atau ambil foto dengan camera
- Add caption
- Upload to Supabase storage

---

## 📊 Data Flow

```
┌─────────────────────────────────────────┐
│         FoodieQuest App                  │
├─────────────────────────────────────────┤
│                                         │
│  [Home Screen]                          │
│  ├─ Recipes Tab                         │
│  │  ├─ RecipeProvider (State)           │
│  │  ├─ RecipeApi (Service)              │
│  │  └─ Supabase (Backend)               │
│  │                                      │
│  ├─ Photos Tab                          │
│  │  ├─ PhotoProvider (State)            │
│  │  ├─ ImageService (Service)           │
│  │  └─ Supabase (Backend + Storage)     │
│  │                                      │
│  ├─ Favorites Tab                       │
│  │  ├─ Local State (in-memory)          │
│  │  └─ RecipeProvider                   │
│  │                                      │
│  └─ Upload Screen (FAB)                 │
│     ├─ ImagePicker                      │
│     ├─ PhotoProvider                    │
│     └─ ImageService                     │
│                                         │
└─────────────────────────────────────────┘
```

---

## 🎯 Checklist Sebelum Deploy

- [ ] Supabase credentials sudah dikonfigurasi
- [ ] Database tables sudah dibuat
- [ ] Storage bucket sudah dibuat
- [ ] `flutter analyze` tidak ada error
- [ ] `flutter test` semua passed
- [ ] App bisa run di device
- [ ] Bisa fetch recipes dari database
- [ ] Bisa upload foto
- [ ] Favorite functionality working

---

## 📝 Environment Variables

Untuk production, gunakan environment variables atau .env file:

```bash
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
```

Kemudian load dari environment di code:

```dart
static String supabaseUrl = const String.fromEnvironment('SUPABASE_URL');
static String supabaseAnonKey = const String.fromEnvironment('SUPABASE_ANON_KEY');
```

Run dengan environment variables:

```bash
flutter run --dart-define=SUPABASE_URL=https://... --dart-define=SUPABASE_ANON_KEY=...
```

---

## 🤝 Support

Jika ada error atau issue:

1. Check [BUGFIXES.md](BUGFIXES.md) untuk daftar perbaikan yang sudah dilakukan
2. Lihat error message di terminal secara lengkap
3. Check Supabase documentation
4. Review code di relevant file

---

## 📚 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Supabase Documentation](https://supabase.com/docs)
- [Provider Package](https://pub.dev/packages/provider)
- [Image Picker](https://pub.dev/packages/image_picker)
- [Cached Network Image](https://pub.dev/packages/cached_network_image)

---

**Last Updated:** 31 December 2025
**Status:** ✅ Ready to Use
