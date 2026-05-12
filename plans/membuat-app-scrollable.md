# 📜 Plan: Membuat App Scrollable & Tidak Terhalang Navigation Bar

## Context

Pengguna menjalankan aplikasi di HP Android. Konten di beberapa **screen terhalang oleh system navigation bar** (3-button nav atau gesture bar) di bagian bawah layar. Meskipun beberapa screen sudah menggunakan `SingleChildScrollView`, konten paling bawah tetap berada di belakang navigation bar karena **tidak ada `SafeArea`** yang memberikan padding untuk system UI.

Semua screen di `lib/screens/` perlu diberi `SafeArea` agar konten tidak bertabrakan dengan navigation bar. Selain itu, beberapa screen butuh **bottom padding tambahan** agar tidak terasa "menempel" di ujung layar.

---

## Root Cause (Dari Kode)

| Screen | Scroll Wrapper | SafeArea | Status |
|---|---|---|---|
| `login_screen.dart` | ✅ `SingleChildScrollView` | ❌ Tidak ada | Konten login button bisa terhalang nav bar |
| `beranda_screen.dart` | ✅ `SingleChildScrollView` | ❌ Tidak ada | Nav buttons di bawah terhalang |
| `tambah_penting_screen.dart` | ✅ `SingleChildScrollView` | ❌ Tidak ada | Tombol SIMPAN terhalang |
| `tambah_biasa_screen.dart` | ✅ `SingleChildScrollView` | ❌ Tidak ada | Tombol SIMPAN terhalang |
| `daftar_tugas_screen.dart` | ✅ `Expanded` + `ListView.builder` | ❌ Tidak ada | Item list terhalang |
| `pengaturan_screen.dart` | ✅ `SingleChildScrollView` | ❌ Tidak ada | Developer card terhalang |

**Tidak ada satu pun screen yang menggunakan `SafeArea`** — ini penyebab utama konten terhalang system navigation bar.

---

## Approach

### 1. Bungkus body setiap screen dengan `SafeArea`

`SafeArea` secara otomatis menambahkan `MediaQuery.padding` (top untuk status bar, bottom untuk navigation bar) ke child-nya, sehingga konten tidak akan terhalang system UI.

### 2. Tambahkan bottom padding ekstra di akhir scroll content

Setelah bungkus `SafeArea`, tambahkan `SizedBox(height: 16)` di akhir setiap `Column` dalam `SingleChildScrollView` agar konten terakhir tidak "menempel" ke tepi layar setelah SafeArea.

### 3. Restrukturisasi Login Screen

Login screen saat ini pakai `Center` > `SingleChildScrollView` > `Column`. Saat dibungkus `SafeArea`, `Center` tetap aman digunakan. Tapi di versi Flutter tertentu, `Center` + `SingleChildScrollView` bisa menyebabkan viewport tidak terdefinisi dengan benar karena `Center` memberi loose constraints. Lebih baik menggunakan:

```dart
body: SafeArea(
  child: Center(
    child: SingleChildScrollView(...)
  ),
)
```

Atau alternatif yang lebih robust — gunakan `LayoutBuilder` atau `ConstrainedBox` untuk memastikan viewport mengisi sisa layar.

### 4. Pastikan `resizeToAvoidBottomInset: true` (default Scaffold)

Ini sudah default `true`, jadi keyboard tidak akan mengganggu. Tapi kita perlu pastikan tidak ada screen yang menonaktifkannya. Semua screen saat ini tidak menyentuh properti ini → aman.

### 5. Tambahkan `Scrollbar` (opsional) untuk desktop

Karena project juga bisa dijalankan di Windows/Linux, `Scrollbar` memberikan visual feedback bahwa konten bisa di-scroll. Cocok untuk `ListView.builder` dan `SingleChildScrollView`.

---

## Files to Modify

| File | Changes |
|---|---|
| `lib/screens/login_screen.dart` | Bungkus body child dengan `SafeArea`, tambah bottom SizedBox |
| `lib/screens/beranda_screen.dart` | Bungkus `SingleChildScrollView` dengan `SafeArea`, tambah bottom SizedBox |
| `lib/screens/tambah_penting_screen.dart` | Bungkus `SingleChildScrollView` dengan `SafeArea`, tambah bottom SizedBox |
| `lib/screens/tambah_biasa_screen.dart` | Bungkus `SingleChildScrollView` dengan `SafeArea`, tambah bottom SizedBox |
| `lib/screens/daftar_tugas_screen.dart` | Bungkus body `Column` dengan `SafeArea`, tambah `Scrollbar` di `ListView.builder` |
| `lib/screens/pengaturan_screen.dart` | Bungkus `SingleChildScrollView` dengan `SafeArea`, tambah bottom SizedBox |

---

## Detailed Changes Per Screen

### 1. `login_screen.dart`

**Current:**
```dart
body: Center(
  child: SingleChildScrollView(
    padding: const EdgeInsets.symmetric(horizontal: 32),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [...],
    ),
  ),
),
```

**After:**
```dart
body: SafeArea(
  child: Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ... existing children ...
          const SizedBox(height: 24), // bottom padding
        ],
      ),
    ),
  ),
),
```

### 2. `beranda_screen.dart`

**Current:**
```dart
body: SingleChildScrollView(
  padding: const EdgeInsets.all(16),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [...],
  ),
),
```

**After:**
```dart
body: SafeArea(
  child: SingleChildScrollView(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ... existing children ...
        const SizedBox(height: 24), // bottom padding
      ],
    ),
  ),
),
```

### 3. `tambah_penting_screen.dart`

**Current:**
```dart
body: SingleChildScrollView(
  padding: const EdgeInsets.all(16),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [...],
  ),
),
```

**After:**
```dart
body: SafeArea(
  child: SingleChildScrollView(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ... existing children ...
        const SizedBox(height: 32), // extra bottom padding (more for button)
      ],
    ),
  ),
),
```

### 4. `tambah_biasa_screen.dart`

Sama persis dengan `tambah_penting_screen.dart` — bungkus dengan `SafeArea` dan tambah bottom SizedBox.

### 5. `daftar_tugas_screen.dart`

**Current:**
```dart
body: Column(
  children: [
    Container(  // filter chips
      padding: ...,
      child: Row(...),
    ),
    Expanded(
      child: _isLoading
        ? CircularProgressIndicator
        : _tasks.isEmpty
            ? Text('Belum ada tugas')
            : ListView.builder(...)
    ),
  ],
),
```

**After:**
```dart
body: SafeArea(
  child: Column(
    children: [
      Container(  // filter chips
        padding: ...,
        child: Row(...),
      ),
      Expanded(
        child: _isLoading
          ? CircularProgressIndicator
          : _tasks.isEmpty
              ? Center(
                  child: Text('Belum ada tugas'),
                )
              : Scrollbar(  // add scrollbar for desktop
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) {
                      final task = _tasks[index];
                      return TaskCard(
                        task: task,
                        onToggle: () => _toggleTask(task),
                      );
                    },
                  ),
                ),
        ),
      ),
    ],
  ),
),
```

> Note: Pindahkan widget `Text('Belum ada tugas')` ke dalam `Center` agar tetap rapi.

### 6. `pengaturan_screen.dart`

**Current:**
```dart
body: SingleChildScrollView(
  padding: const EdgeInsets.all(16),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [...],
  ),
),
```

**After:**
```dart
body: SafeArea(
  child: SingleChildScrollView(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ... existing children ...
        const SizedBox(height: 24), // bottom padding
      ],
    ),
  ),
),
```

---

## Reuse

Tidak ada reusable utility baru yang dibuat. Semua perubahan memanfaatkan widget bawaan Flutter:
- `SafeArea` — widget built-in Flutter untuk menangani system UI insets
- `Scrollbar` — widget bawaan Flutter untuk visual scroll indicator
- `SizedBox` — spasi vertikal tambahan

---

## Verification

1. **Jalankan di HP Android** — pastikan konten paling bawah tidak terhalang navigation bar
2. **Resize window** (Windows/Linux) — perkecil tinggi window dan scroll untuk verifikasi semua konten bisa dijangkau
3. **Keyboard test** — buka screen dengan TextField (login, tambah tugas, pengaturan), pastikan keyboard tidak menutupi field dan konten bisa di-scroll
4. **Daftar Tugas** — tambah banyak tugas (>10) dan scroll untuk memastikan `ListView.builder` + `Scrollbar` berfungsi
5. **Beranda** — scroll penuh untuk memastikan grafik, statistik, dan 4 tombol navigasi semuanya terlihat

---

## Steps

- [ ] **Step 1:** Bungkus body `login_screen.dart` dengan `SafeArea` + tambah bottom SizedBox
- [ ] **Step 2:** Bungkus body `beranda_screen.dart` dengan `SafeArea` + tambah bottom SizedBox
- [ ] **Step 3:** Bungkus body `tambah_penting_screen.dart` dengan `SafeArea` + tambah bottom SizedBox
- [ ] **Step 4:** Bungkus body `tambah_biasa_screen.dart` dengan `SafeArea` + tambah bottom SizedBox
- [ ] **Step 5:** Bungkus body `daftar_tugas_screen.dart` dengan `SafeArea` + tambah `Scrollbar`
- [ ] **Step 6:** Bungkus body `pengaturan_screen.dart` dengan `SafeArea` + tambah bottom SizedBox
- [ ] **Step 7:** Test di HP Android (pastikan navigation bar tidak menghalangi konten)
- [ ] **Step 8:** Test resize window di desktop (Windows/Linux)
