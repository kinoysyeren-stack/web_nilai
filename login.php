<?php
session_start();
include 'koneksi.php';

if (isset($_SESSION['nisn'])) {
    header("location:menu.php");
    exit();
}

$error = "";

if (isset($_POST['login'])) {
    $identifier = mysqli_real_escape_string($conn, $_POST['identifier']);
    $password = mysqli_real_escape_string($conn, $_POST['password']);

    // Query pencarian identitas ganda (Email atau NISN)
    $query = mysqli_query($conn, "SELECT * FROM data_siswa WHERE (nisn = '$identifier' OR email = '$identifier') AND password = '$password'");

    if (mysqli_num_rows($query) > 0) {
        $row = mysqli_fetch_assoc($query);
        
        if ($row['status_akun'] == 'Waiting') {
            $error = "Akun Anda dalam antrean verifikasi Admin. Mohon tunggu!";
        } elseif ($row['status_akun'] == 'Rejected') {
            $error = "Maaf, permohonan pendaftaran akun Anda ditolak oleh sekolah.";
        } else {
            $_SESSION['nisn'] = $row['nisn'];
            $_SESSION['level'] = $row['level']; 
            header("location:menu.php");
            exit();
        }
    } else {
        $error = "Email/NISN atau password salah!";
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Penilaian Rapor - SMP Gracia Bandung</title>
    
    <link rel="icon" type="image/x-icon" href="images/lgo.png">
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        * { font-family: 'Plus Jakarta Sans', sans-serif; }
        .font-serif-title { font-family: 'DM Serif Display', serif; }
        :root {
          --sidebar: #4a6858; --bg: #b8c5cc; --card: #d4dce0; --btn-brown: #7a3b2e;
        }
        body { background: var(--bg); }
        .bg-sidebar-green { background-color: var(--sidebar); }
        .bg-card-login { background-color: var(--card); }
        .btn-custom-brown { background-color: var(--btn-brown); }
        .btn-custom-brown:hover { background-color: #5c2b20; }
        
        /* Gaya dekoratif Input Form */
        .input-custom {
            background-color: #c2cdd2 !important;
            border: none !important;
            border-radius: 10px !important;
            color: #2c3e50 !important;
        }
        .input-custom::placeholder {
            color: #7f8c8d;
            opacity: 0.8;
        }
        .input-custom:focus {
            box-shadow: 0 0 0 2px var(--btn-brown) !important;
            outline: none;
        }
    </style>
</head>
<body class="flex h-screen w-screen m-0 p-0 overflow-hidden">

    <!-- ========================================== -->
    <!-- LEFT PANEL: INFORMASI SEKOLAH (HIJAU)     -->
    <!-- ========================================== -->
    <div class="hidden md:flex flex-col justify-start bg-sidebar-green w-[24%] p-8 text-white select-none">
        <h1 class="text-2xl font-serif-title mb-1 tracking-wide">Penilaian Rapor</h1>
        <p class="text-xs text-emerald-100 opacity-80 mb-12">SMP Gracia Bandung</p>
        
        <div class="space-y-1 text-xs text-emerald-100 opacity-60">
            <p>Sistem Manajemen</p>
            <p>Rapor Terpadu</p>
            <p>Semester 1 & 2</p>
        </div>
    </div>

    <!-- ========================================== -->
    <!-- RIGHT PANEL: AREA FORM LOGIN (ABU-ABU)    -->
    <!-- ========================================== -->
    <div class="flex-1 flex items-center justify-center p-4">
        
        <div class="bg-card-login rounded-3xl p-8 w-full max-w-[460px] shadow-2xl border border-white border-opacity-20 flex flex-col items-center">
            
            <!-- Header Judul Form -->
            <h2 class="text-2xl font-extrabold text-slate-700 font-serif-title mb-1">Masuk</h2>
            <p class="text-xs text-slate-500 mb-6">SMP Gracia Bandung</p>

            <!-- Tab Switcher Role (Siswa / Guru-Admin) -->
            <div class="flex gap-2 mb-6">
                <button type="button" id="tab-siswa" onclick="setRole('siswa')" class="bg-custom-brown text-white font-bold text-xs px-5 py-2 rounded-full transition-all shadow">
                    Siswa
                </button>
                <button type="button" id="tab-guru" onclick="setRole('guru')" class="bg-slate-300 text-slate-600 font-bold text-xs px-5 py-2 rounded-full transition-all hover:bg-slate-400">
                    Guru / Admin
                </button>
            </div>

            <!-- Tombol Lanjutkan dengan Google Dummy -->
            <button type="button" class="w-full bg-white text-slate-700 font-semibold text-xs py-3 px-4 rounded-xl shadow-sm border border-slate-200 flex items-center justify-center gap-2 mb-4 hover:bg-slate-50 transition-colors">
                <svg class="w-4 h-4" viewBox="0 0 24 24">
                    <path fill="#EA4335" d="M12 5.04c1.66 0 3.2.57 4.38 1.69l3.27-3.3C17.65 1.54 15.01 1 12 1 7.28 1 3.26 3.74 1.45 7.74l3.82 2.96C6.18 7.37 8.82 5.04 12 5.04z"/>
                    <path fill="#4285F4" d="M23.49 12.27c0-.81-.07-1.59-.2-2.27H12v4.51h6.46c-.29 1.48-1.14 2.73-2.43 3.58l3.77 2.92c2.2-2.03 3.69-5.03 3.69-8.74z"/>
                    <path fill="#FBBC05" d="M5.27 14.26c-.25-.74-.39-1.53-.39-2.26s.14-1.52.39-2.26L1.45 6.78C.53 8.41 0 10.16 0 12s.53 3.59 1.45 5.22l3.82-2.96z"/>
                    <path fill="#34A853" d="M12 23c3.24 0 5.97-1.07 7.96-2.91l-3.77-2.92c-1.1.74-2.52 1.18-4.19 1.18-3.18 0-5.82-2.33-6.78-5.66L1.4 15.6C3.21 19.66 7.23 23 12 23z"/>
                </svg>
                Lanjutkan dengan Google
            </button>

            <!-- Pembatas Teks "atau" -->
            <div class="w-full flex items-center justify-center gap-3 mb-4">
                <div class="h-[1px] bg-slate-400 flex-1 opacity-30"></div>
                <span class="text-[11px] text-slate-400 font-semibold uppercase tracking-wider">atau</span>
                <div class="h-[1px] bg-slate-400 flex-1 opacity-30"></div>
            </div>

            <!-- Pesan Error Dinamis -->
            <?php if (!empty($error)): ?>
                <div class="w-full bg-red-100 text-red-700 text-xs py-2 px-3 rounded-lg mb-3 flex items-center gap-2">
                    <i class="bi bi-exclamation-triangle-fill"></i> <?php echo $error; ?>
                </div>
            <?php endif; ?>

            <!-- Form Utama Login -->
            <form action="" method="POST" class="w-full space-y-4">
                <div>
                    <label id="label-identitas" class="text-xs font-bold text-slate-600 block mb-1">Email</label>
                    <input type="text" name="identifier" id="input-identitas" class="w-full p-3 text-xs input-custom shadow-inner" placeholder="nama@gracia.sch.id" required autocomplete="off">
                </div>
                
                <div>
                    <label class="text-xs font-bold text-slate-600 block mb-1">Password</label>
                    <div class="relative w-full">
                        <input type="password" name="password" id="input-password" class="w-full p-3 pr-10 text-xs input-custom shadow-inner" placeholder="Password" required>
                        <button type="button" onclick="togglePasswordView()" class="absolute right-3 top-1/2 -translate-y-1/2 text-slate-500 opacity-60 hover:opacity-100">
                            <i id="eye-icon" class="bi bi-eye"></i>
                        </button>
                    </div>
                </div>

                <button type="submit" name="login" class="w-full btn-custom-brown text-white font-bold py-3 rounded-xl text-xs shadow-md transition-all mt-2">
                    Masuk
                </button>
                <div class="mt-2 border-top pt-3 border-secondary border-opacity-25">
                    <span class="text-dark small opacity-75">Pengguna baru sekolah?</span>
                    <a href="register.php" class="register-link ms-1">Daftar Akun Di Sini <i class="bi bi-arrow-right"></i></a>
                </div>
            </form>
        </div>
    </div>

    <!-- ========================================== -->
    <!-- JAVASCRIPT KONTROL LOGIKA INTERAKSI MOCKUP -->
    <!-- ========================================== -->
    <script>
        // Fungsi Switcher Tab Akun Sampel
        function setRole(role) {
            const tabSiswa = document.getElementById('tab-siswa');
            const tabGuru = document.getElementById('tab-guru');
            const labelIdentitas = document.getElementById('label-identitas');
            const inputIdentitas = document.getElementById('input-identitas');
            const footnoteInfo = document.getElementById('footnote-info');

            if (role === 'siswa') {
                // Set Visual Active Tab Siswa
                tabSiswa.className = "bg-custom-brown text-white font-bold text-xs px-5 py-2 rounded-full transition-all shadow";
                tabGuru.className = "bg-slate-300 text-slate-600 font-bold text-xs px-5 py-2 rounded-full transition-all hover:bg-slate-400";
                
                // Ubah Atribut Form
                labelIdentitas.innerText = "Email";
                inputIdentitas.placeholder = "nama@gracia.sch.id";
                footnoteInfo.innerText = "Siswa: carren@gracia.sch.id / Carren@2026";
            } else {
                // Set Visual Active Tab Guru / Admin
                tabGuru.className = "bg-custom-brown text-white font-bold text-xs px-5 py-2 rounded-full transition-all shadow";
                tabSiswa.className = "bg-slate-300 text-slate-600 font-bold text-xs px-5 py-2 rounded-full transition-all hover:bg-slate-400";
                
                // Ubah Atribut Form
                labelIdentitas.innerText = "NUPTK / NISN / Email Admin";
                inputIdentitas.placeholder = "Masukkan NISN atau Email Guru";
                footnoteInfo.innerText = "Admin: 3000000001 / marvin@guru.com / 123123";
            }
        }

        // Fungsi Intip Visibility Password Input
        function togglePasswordView() {
            const passwordField = document.getElementById('input-password');
            const eyeIcon = document.getElementById('eye-icon');
            
            if (passwordField.type === "password") {
                passwordField.type = "text";
                eyeIcon.className = "bi bi-eye-slash";
            } else {
                passwordField.type = "password";
                eyeIcon.className = "bi bi-eye";
            }
        }
    </script>
</body>
</html>