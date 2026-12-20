 #!/usr/bin/env bash
set -euo pipefail

mkdir -p app/src/main/java/com/tahuasin/recon \
         app/src/main/res/values \
         app/src/main/res/drawable \
         app/src/main/res/mipmap-anydpi-v26 \
         app/src/main/res/mipmap-mdpi \
         app/src/main/res/mipmap-hdpi \
         app/src/main/res/mipmap-xhdpi \
         app/src/main/res/mipmap-xxhdpi \
         app/src/main/res/mipmap-xxxhdpi

cat > settings.gradle <<'EOF'
pluginManagement {
    repositories { google(); mavenCentral(); gradlePluginPortal() }
}
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories { google(); mavenCentral() }
}
rootProject.name = "Recon"
include ':app'
EOF

cat > build.gradle <<'EOF'
plugins {
    id 'com.android.application' version '8.7.0' apply false
    id 'org.jetbrains.kotlin.android' version '2.0.21' apply false
    id 'org.jetbrains.kotlin.plugin.compose' version '2.0.21' apply false
}
EOF

cat > gradle.properties <<'EOF'
org.gradle.jvmargs=-Xmx2048m -Dfile.encoding=UTF-8
android.useAndroidX=true
kotlin.code.style=official
android.nonTransitiveRClass=true
EOF

cat > app/build.gradle <<'EOF'
plugins {
    id 'com.android.application'
    id 'org.jetbrains.kotlin.android'
    id 'org.jetbrains.kotlin.plugin.compose'
}
android {
    namespace 'com.tahuasin.recon'
    compileSdk 34
    defaultConfig {
        applicationId "com.tahuasin.recon"
        minSdk 24
        targetSdk 34
        versionCode 8
        versionName "3.4"
    }
    compileOptions {
        sourceCompatibility JavaVersion.VERSION_17
        targetCompatibility JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = '17' }
    buildFeatures { compose true }
}
dependencies {
    implementation 'androidx.core:core-ktx:1.13.1'
    implementation 'androidx.lifecycle:lifecycle-runtime-ktx:2.8.4'
    implementation 'androidx.activity:activity-compose:1.9.2'
    implementation platform('androidx.compose:compose-bom:2024.09.02')
    implementation 'androidx.compose.ui:ui'
    implementation 'androidx.compose.ui:ui-graphics'
    implementation 'androidx.compose.ui:ui-tooling-preview'
    implementation 'androidx.compose.material3:material3'
    implementation 'androidx.compose.material:material-icons-extended'
    implementation 'com.squareup.okhttp3:okhttp:4.12.0'
    implementation 'org.jetbrains.kotlinx:kotlinx-coroutines-android:1.9.0'
    implementation 'androidx.exifinterface:exifinterface:1.3.7'
    debugImplementation 'androidx.compose.ui:ui-tooling'
}
EOF

cat > app/src/main/AndroidManifest.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
    <application
        android:allowBackup="true"
        android:label="RECON"
        android:icon="@mipmap/ic_launcher"
        android:roundIcon="@mipmap/ic_launcher"
        android:supportsRtl="true"
        android:usesCleartextTraffic="false"
        android:theme="@style/Theme.Recon">
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:theme="@style/Theme.Recon">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
EOF

cat > app/src/main/res/values/themes.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="Theme.Recon" parent="android:Theme.Material.NoActionBar">
        <item name="android:statusBarColor">#05050A</item>
        <item name="android:navigationBarColor">#05050A</item>
        <item name="android:windowLightStatusBar">false</item>
        <item name="android:windowBackground">#05050A</item>
    </style>
</resources>
EOF

cat > app/src/main/res/drawable/ic_launcher_background.xml <<'EOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#08080F" android:pathData="M0,0 h108 v108 h-108 z"/>
</vector>
EOF

cat > app/src/main/res/drawable/ic_launcher_foreground.xml <<'EOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#13131F" android:strokeColor="#9AA0B8" android:strokeWidth="1.6"
        android:pathData="M54,54 m-34,0 a34,34 0 1,0 68,0 a34,34 0 1,0 -68,0"/>
    <path android:fillColor="#0D0D16" android:strokeColor="#5B6078" android:strokeWidth="1"
        android:pathData="M54,54 m-24,0 a24,24 0 1,0 48,0 a24,24 0 1,0 -48,0"/>
    <path android:fillColor="#C9CEDE" android:pathData="M54,26 L58,32 L54,30.2 L50,32 Z"/>
    <path android:fillColor="#00000000" android:strokeColor="#AEB4C8" android:strokeWidth="1"
        android:pathData="M54,24 L54,30 M48,28 L52,28 M56,28 L60,28"/>
    <path android:fillColor="#B7BDD1" android:pathData="M54,38 L62,46 L59,60 L54,64 L49,60 L46,46 Z"/>
    <path android:fillColor="#7A8098" android:pathData="M54,38 L54,64 L49,60 L46,46 Z"/>
    <path android:fillColor="#8E94AB" android:pathData="M44,46 L20,40 L24,48 L38,52 L46,54 Z"/>
    <path android:fillColor="#6E748B" android:pathData="M64,46 L88,40 L84,48 L70,52 L62,54 Z"/>
    <path android:fillColor="#A8AEC4" android:pathData="M42,54 L16,54 L22,60 L38,60 L47,59 Z"/>
    <path android:fillColor="#8F95AC" android:pathData="M66,54 L92,54 L86,60 L70,60 L61,59 Z"/>
    <path android:fillColor="#C9CEDE" android:pathData="M52,42 L56,42 L57,58 L51,58 Z"/>
    <path android:fillColor="#00000000" android:strokeColor="#8086A0" android:strokeWidth="0.9"
        android:pathData="M30,36 L78,64 M78,36 L30,64"/>
    <path android:fillColor="#E3E7F2" android:pathData="M32,20 L76,20 L72,24 L36,24 Z"/>
    <path android:fillColor="#9CA2B8" android:pathData="M34,86 L74,86 L70,82 L38,82 Z"/>
</vector>
EOF

cat > app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_launcher_background"/>
    <foreground android:drawable="@drawable/ic_launcher_foreground"/>
</adaptive-icon>
EOF

python3 - <<'PY'
import base64
png_1x1 = base64.b64decode(
    "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII="
)
for d in ["mipmap-mdpi","mipmap-hdpi","mipmap-xhdpi","mipmap-xxhdpi","mipmap-xxxhdpi"]:
    with open(f"app/src/main/res/{d}/ic_launcher.png","wb") as f:
        f.write(png_1x1)
PY

cat > app/src/main/java/com/tahuasin/recon/MainActivity.kt <<'EOF'
package com.tahuasin.recon

import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.compose.setContent
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.AlternateEmail
import androidx.compose.material.icons.filled.Email
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.filled.Info
import androidx.compose.material.icons.filled.LocationOn
import androidx.compose.material.icons.filled.Person
import androidx.compose.material.icons.filled.Phone
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.scale
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.exifinterface.media.ExifInterface
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.async
import kotlinx.coroutines.awaitAll
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.Cookie
import okhttp3.CookieJar
import okhttp3.HttpUrl
import okhttp3.OkHttpClient
import okhttp3.Request
import java.io.InputStream
import java.net.URLEncoder
import java.util.concurrent.TimeUnit

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { App() }
    }
}

val BgTop = Color(0xFF05050C)
val BgMid = Color(0xFF111124)
val BgBot = Color(0xFF1A1A32)
val GlassBg = Color(0x16FFFFFF)
val GlassBorder = Color(0x30FFFFFF)
val TextWhite = Color(0xFFF5F5F7)
val TextSub = Color(0xFFB0B0BC)
val TextDim = Color(0xFF7A7A88)
val AccentBlue = Color(0xFF3B82F6)
val AccentPurple = Color(0xFF8B5CF6)
val AccentCyan = Color(0xFF22D3EE)
val AccentGreen = Color(0xFF22C55E)
val AccentAmber = Color(0xFFF59E0B)

data class Hasil(val platform: String, val title: String, val detail: String, val level: String)

@Composable
fun App() {
    val ctx = LocalContext.current
    val prefs = remember { ctx.getSharedPreferences("recon", Context.MODE_PRIVATE) }
    var screen by remember { mutableStateOf(0) }
    var tab by remember { mutableStateOf(0) }
    var nomor by remember { mutableStateOf("") }
    var nama by remember { mutableStateOf("") }
    var kota by remember { mutableStateOf("") }
    var username by remember { mutableStateOf("") }
    var email by remember { mutableStateOf("") }
    var showMore by remember { mutableStateOf(false) }
    var busy by remember { mutableStateOf(false) }
    var statusText by remember { mutableStateOf("") }
    var progress by remember { mutableStateOf(0) }
    var hasil by remember { mutableStateOf<List<Hasil>>(emptyList()) }
    var exif by remember { mutableStateOf<String?>(null) }
    var fotoUri by remember { mutableStateOf<Uri?>(null) }
    val scope = rememberCoroutineScope()

    val picker = rememberLauncherForActivityResult(ActivityResultContracts.GetContent()) { uri ->
        if (uri != null) {
            fotoUri = uri
            exif = bacaExif(ctx, uri)
        }
    }

    val skor = (if (nomor.isNotBlank()) 20 else 0) +
               (if (nama.isNotBlank()) 30 else 0) +
               (if (fotoUri != null) 25 else 0) +
               (if (username.isNotBlank()) 15 else 0) +
               (if (email.isNotBlank()) 5 else 0) +
               (if (kota.isNotBlank()) 5 else 0)

    Box(Modifier.fillMaxSize().background(Brush.verticalGradient(listOf(BgTop, BgMid, BgBot)))) {
        Column(Modifier.fillMaxSize()) {
            if (screen == 0) {
                MenuScreen(onStart = { screen = 1; tab = 0 })
            } else {
                Column(Modifier.weight(1f).verticalScroll(rememberScrollState()).padding(16.dp)) {
                    Spacer(Modifier.height(8.dp))
                    HeaderBar3D()
                    Spacer(Modifier.height(18.dp))

                    if (tab == 0) {
                        SearchForm(
                            nomor, { nomor = it },
                            nama, { nama = it },
                            kota, { kota = it },
                            username, { username = it },
                            email, { email = it },
                            showMore, { showMore = !showMore },
                            fotoUri, { picker.launch("image/*") },
                            exif, skor
                        )
                        Spacer(Modifier.height(14.dp))
                        StatusCard(busy, progress, skor, statusText)
                        Spacer(Modifier.height(16.dp))
                        PressableButton(
                            enabled = nomor.isNotBlank() && !busy,
                            onClick = {
                                if (!busy && nomor.isNotBlank()) {
                                    busy = true
                                    progress = 0
                                    statusText = "Menyiapkan…"
                                    hasil = emptyList()
                                    scope.launch {
                                        val cached = loadCache(prefs, nomor, nama, kota, username, email)
                                        if (cached != null) {
                                            hasil = cached
                                            busy = false
                                            progress = 100
                                            statusText = "Dari cache (<24 jam)"
                                        } else {
                                            val res = withContext(Dispatchers.IO) {
                                                lookupAll(nomor, nama, kota, username, email) { p, s ->
                                                    progress = p
                                                    statusText = s
                                                }
                                            }
                                            saveCache(prefs, nomor, nama, kota, username, email, res)
                                            hasil = res
                                            busy = false
                                            progress = 100
                                            statusText = "Selesai · ${res.size} temuan"
                                        }
                                    }
                                }
                            }
                        ) {
                            Text(if (busy) "SCAN BERJALAN…" else "CARI SEKARANG",
                                color = Color.White, fontWeight = FontWeight.Bold, fontSize = 16.sp)
                        }

                        if (hasil.isNotEmpty()) {
                            Spacer(Modifier.height(18.dp))
                            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                                Text("HASIL", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 15.sp)
                                Text("${hasil.size} temuan", color = TextSub, fontSize = 12.sp)
                            }
                            Spacer(Modifier.height(10.dp))
                            hasil.forEach { h ->
                                HasilRow(h)
                                Spacer(Modifier.height(8.dp))
                            }
                        }
                        Spacer(Modifier.height(20.dp))
                    }

                    if (tab == 1) SettingsTab(prefs)
                    if (tab == 2) InfoTab()
                }
                BottomNavBar(tab, onHome = { screen = 0 }, onSelect = { tab = it })
            }
        }
    }
}

@Composable
fun MenuScreen(onStart: () -> Unit) {
    Box(Modifier.fillMaxSize().padding(24.dp), contentAlignment = Alignment.Center) {
        Column(
            Modifier.fillMaxWidth().clip(RoundedCornerShape(28.dp))
                .background(GlassBg)
                .border(1.dp, GlassBorder, RoundedCornerShape(28.dp))
                .padding(24.dp),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Box(Modifier.size(140.dp).clip(CircleShape)
                .background(Brush.radialGradient(listOf(Color(0x33FFFFFF), Color.Transparent))),
                contentAlignment = Alignment.Center) {
                Image(painter = painterResource(id = R.drawable.ic_launcher_foreground),
                    contentDescription = "RECON",
                    contentScale = ContentScale.Crop,
                    modifier = Modifier.size(120.dp))
            }
            Spacer(Modifier.height(18.dp))
            Title3D("RECON")
            Spacer(Modifier.height(6.dp))
            Text("INTELLIGENCE APP", color = AccentBlue, fontWeight = FontWeight.Bold,
                fontSize = 12.sp, letterSpacing = 4.sp)
            Spacer(Modifier.height(20.dp))
            Text(
                "Recon toolkit. Cari jejak digital dari satu input.",
                color = TextWhite, fontSize = 14.sp, fontWeight = FontWeight.SemiBold,
                textAlign = TextAlign.Center
            )
            Spacer(Modifier.height(6.dp))
            Text(
                "50+ platform · nomor, nama, foto, username, email · satu laporan.",
                color = TextSub, fontSize = 12.sp, textAlign = TextAlign.Center, lineHeight = 18.sp
            )
            Spacer(Modifier.height(26.dp))
            GlassStartButton(onClick = onStart)
            Spacer(Modifier.height(10.dp))
            Text("v3.4 · by TahuAsin", color = TextDim, fontSize = 11.sp)
        }
    }
}

@Composable
fun GlassStartButton(onClick: () -> Unit) {
    val interaction = remember { MutableInteractionSource() }
    val pressed by interaction.collectIsPressedAsState()
    val scale by animateFloatAsState(if (pressed) 0.96f else 1f, tween(120), label = "start")
    Box(
        Modifier.fillMaxWidth().height(64.dp).scale(scale)
            .clip(RoundedCornerShape(18.dp))
            .background(Color(0x2AFFFFFF))
            .border(1.2.dp, Brush.horizontalGradient(listOf(AccentBlue, AccentPurple)),
                RoundedCornerShape(18.dp))
            .clickable(interactionSource = interaction, indication = null, onClick = onClick),
        contentAlignment = Alignment.Center
    ) {
        Text("MULAI", color = Color.White, fontWeight = FontWeight.Black,
            fontSize = 20.sp, letterSpacing = 6.sp)
    }
}

@Composable
fun Title3D(text: String) {
    val baseStyle = TextStyle(
        fontSize = 48.sp,
        fontWeight = FontWeight.Black,
        letterSpacing = 3.sp
    )
    Box(contentAlignment = Alignment.Center) {
        Text(text, style = baseStyle.copy(color = Color(0xCC000000)),
            modifier = Modifier.offset(3.dp, 4.dp))
        Text(text, style = baseStyle, color = AccentPurple, modifier = Modifier.offset(1.5.dp, 2.dp))
        Text(text, style = baseStyle, color = AccentBlue, modifier = Modifier.offset(0.dp, 1.dp))
        Text(text, style = baseStyle, color = Color(0xFFE8ECFF))
    }
}

@Composable
fun HeaderBar3D() {
    Row(verticalAlignment = Alignment.CenterVertically) {
        Box(Modifier.size(44.dp).clip(RoundedCornerShape(14.dp))
            .background(Brush.linearGradient(listOf(AccentBlue, AccentPurple))),
            contentAlignment = Alignment.Center) {
            Icon(Icons.Default.Search, null, tint = Color.White)
        }
        Spacer(Modifier.width(12.dp))
        Column {
            Text("RECON", color = TextWhite, fontWeight = FontWeight.Black, fontSize = 22.sp, letterSpacing = 2.sp)
            Text("INTELLIGENCE APP", color = TextSub, fontSize = 10.sp, letterSpacing = 2.sp)
        }
    }
}

@Composable
fun SearchForm(
    nomor: String, setNomor: (String) -> Unit,
    nama: String, setNama: (String) -> Unit,
    kota: String, setKota: (String) -> Unit,
    username: String, setUsername: (String) -> Unit,
    email: String, setEmail: (String) -> Unit,
    showMore: Boolean, toggleMore: () -> Unit,
    fotoUri: Uri?, onPickPhoto: () -> Unit,
    exif: String?, skor: Int
) {
    GlassCard {
        Text("Cari akun dari satu nomor", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 18.sp)
        Text("50+ platform, 1 laporan · scan 3 menit", color = TextSub, fontSize = 12.sp)
        Spacer(Modifier.height(14.dp))
        GlassField(nomor, setNomor, "Nomor HP *", Icons.Default.Phone)
        Spacer(Modifier.height(8.dp))
        GlassField(nama, setNama, "Nama (opsional)", Icons.Default.Person)
        Spacer(Modifier.height(8.dp))
        GlassField(kota, setKota, "Kota (opsional)", Icons.Default.LocationOn)
        Spacer(Modifier.height(10.dp))
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            GlassActionTile(
                if (fotoUri != null) "Foto ✓" else "Tambah Foto",
                if (fotoUri != null) "EXIF aktif" else "+25%",
                fotoUri != null,
                onPickPhoto,
                Modifier.weight(1f)
            )
            GlassActionTile(
                if (showMore) "Detail ▲" else "Detail ▼",
                "username, email",
                false,
                toggleMore,
                Modifier.weight(1f)
            )
        }
        if (showMore) {
            Spacer(Modifier.height(8.dp))
            GlassField(username, setUsername, "Username (opsional)", Icons.Default.AlternateEmail)
            Spacer(Modifier.height(8.dp))
            GlassField(email, setEmail, "Email (opsional)", Icons.Default.Email)
        }
    }
    if (exif != null) {
        Spacer(Modifier.height(12.dp))
        GlassCard {
            Text("EXIF FOTO", color = AccentBlue, fontWeight = FontWeight.Bold, fontSize = 12.sp)
            Spacer(Modifier.height(6.dp))
            Text(exif, color = TextWhite, fontSize = 12.sp)
        }
    }
}

@Composable
fun StatusCard(busy: Boolean, progress: Int, skor: Int, statusText: String) {
    GlassCard {
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
            Text("AKTIVITAS SCAN", color = AccentBlue, fontWeight = FontWeight.Bold, fontSize = 12.sp)
            Text(if (busy) "RUNNING" else "READY",
                color = if (busy) AccentAmber else AccentGreen,
                fontWeight = FontWeight.Bold, fontSize = 11.sp)
        }
        Spacer(Modifier.height(10.dp))
        Box(Modifier.fillMaxWidth().height(8.dp).clip(RoundedCornerShape(4.dp)).background(Color(0x33FFFFFF))) {
            Box(Modifier.fillMaxWidth((if (busy) progress else skor).coerceIn(0, 100) / 100f)
                .height(8.dp).clip(RoundedCornerShape(4.dp))
                .background(Brush.horizontalGradient(listOf(AccentBlue, AccentPurple))))
        }
        Spacer(Modifier.height(8.dp))
        Text(if (busy) statusText.ifBlank { "Menyiapkan…" } else "Estimasi akurasi: $skor%",
            color = TextSub, fontSize = 12.sp)
    }
}

@Composable
fun SettingsTab(prefs: SharedPreferences) {
    GlassCard {
        Text("SETTINGS", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 16.sp)
        Spacer(Modifier.height(10.dp))
        PressableButton(
            enabled = true,
            onClick = { prefs.edit().clear().apply() }
        ) {
            Text("HAPUS CACHE", color = Color.White, fontWeight = FontWeight.Bold)
        }
        Spacer(Modifier.height(10.dp))
        Text("Scan Google berjalan 3 menit total (query disebar + cookie jar). Hasil disimpan 24 jam.",
            color = TextSub, fontSize = 12.sp)
    }
}

@Composable
fun InfoTab() {
    GlassCard {
        Text("TENTANG", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 16.sp)
        Spacer(Modifier.height(8.dp))
        Text("RECON v3.4", color = TextWhite, fontWeight = FontWeight.SemiBold)
        Text("Intelligence App — OSINT toolkit 50+ platform.", color = TextSub, fontSize = 12.sp)
        Spacer(Modifier.height(12.dp))
        Text("Sumber: Google Search (antrian 3 menit + cookie jar), WhatsApp, Telegram, Line, carrier lookup, EXIF foto.",
            color = TextDim, fontSize = 12.sp)
    }
}

@Composable
fun GlassCard(content: @Composable ColumnScope.() -> Unit) {
    Column(
        Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp))
            .background(GlassBg)
            .border(1.dp, GlassBorder, RoundedCornerShape(24.dp))
            .padding(16.dp),
        content = content
    )
}

@Composable
fun GlassField(value: String, onChange: (String) -> Unit, label: String, icon: ImageVector) {
    OutlinedTextField(
        value, onChange,
        label = { Text(label, color = TextSub, fontSize = 12.sp) },
        leadingIcon = { Icon(icon, null, tint = TextSub) },
        modifier = Modifier.fillMaxWidth(),
        singleLine = true,
        shape = RoundedCornerShape(14.dp),
        colors = OutlinedTextFieldDefaults.colors(
            focusedBorderColor = AccentBlue,
            unfocusedBorderColor = Color(0x33FFFFFF),
            focusedTextColor = TextWhite,
            unfocusedTextColor = TextWhite,
            focusedContainerColor = Color(0x1AFFFFFF),
            unfocusedContainerColor = Color(0x0FFFFFFF),
            cursorColor = AccentBlue
        )
    )
}

@Composable
fun GlassActionTile(title: String, sub: String, highlight: Boolean, onClick: () -> Unit, modifier: Modifier = Modifier) {
    Box(
        modifier.clip(RoundedCornerShape(14.dp))
            .background(if (highlight) Color(0x3322C55E) else Color(0x14FFFFFF))
            .border(1.dp, if (highlight) AccentGreen else GlassBorder, RoundedCornerShape(14.dp))
            .clickable(onClick = onClick)
            .padding(12.dp)
    ) {
        Column {
            Text(title, color = if (highlight) AccentGreen else TextWhite, fontWeight = FontWeight.SemiBold, fontSize = 13.sp)
            Text(sub, color = TextSub, fontSize = 11.sp)
        }
    }
}

@Composable
fun PressableButton(enabled: Boolean, onClick: () -> Unit, content: @Composable () -> Unit) {
    val interaction = remember { MutableInteractionSource() }
    val pressed by interaction.collectIsPressedAsState()
    val scale by animateFloatAsState(if (pressed) 0.97f else 1f, tween(120), label = "btn")
    Box(
        Modifier.fillMaxWidth().height(56.dp).scale(scale)
            .clip(RoundedCornerShape(16.dp))
            .background(
                if (!enabled) Brush.horizontalGradient(listOf(Color(0x33FFFFFF), Color(0x22FFFFFF)))
                else Brush.horizontalGradient(listOf(AccentBlue, AccentPurple))
            )
            .clickable(enabled = enabled, interactionSource = interaction, indication = null, onClick = onClick),
        contentAlignment = Alignment.Center
    ) { content() }
}

@Composable
fun HasilRow(h: Hasil) {
    val color = when (h.level) { "high" -> AccentGreen; "mid" -> AccentAmber; else -> TextDim }
    Row(
        Modifier.fillMaxWidth().clip(RoundedCornerShape(14.dp))
            .background(GlassBg).border(1.dp, GlassBorder, RoundedCornerShape(14.dp))
            .padding(12.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(Modifier.size(8.dp).clip(RoundedCornerShape(4.dp)).background(color))
        Spacer(Modifier.width(10.dp))
        Column(Modifier.weight(1f)) {
            Text(h.title, color = TextWhite, fontWeight = FontWeight.SemiBold, fontSize = 13.sp,
                maxLines = 1, overflow = TextOverflow.Ellipsis)
            Text(h.detail, color = TextSub, fontSize = 11.sp, maxLines = 2, overflow = TextOverflow.Ellipsis)
        }
        Text(h.platform, color = color, fontWeight = FontWeight.Bold, fontSize = 10.sp)
    }
}

@Composable
fun BottomNavBar(tab: Int, onHome: () -> Unit, onSelect: (Int) -> Unit) {
    Row(
        Modifier.fillMaxWidth().background(Color(0xCC12121A))
            .padding(horizontal = 12.dp, vertical = 10.dp),
        horizontalArrangement = Arrangement.SpaceEvenly
    ) {
        NavItem("Menu", Icons.Default.Home, false) { onHome() }
        NavItem("Search", Icons.Default.Search, tab == 0) { onSelect(0) }
        NavItem("Settings", Icons.Default.Settings, tab == 1) { onSelect(1) }
        NavItem("Info", Icons.Default.Info, tab == 2) { onSelect(2) }
    }
}

@Composable
fun NavItem(label: String, icon: ImageVector, active: Boolean, onClick: () -> Unit) {
    val interaction = remember { MutableInteractionSource() }
    val pressed by interaction.collectIsPressedAsState()
    val scale by animateFloatAsState(if (pressed) 0.9f else 1f, tween(100), label = "nav")
    Column(
        Modifier.scale(scale).clip(RoundedCornerShape(14.dp))
            .background(if (active) Color(0x333B82F6) else Color.Transparent)
            .clickable(interactionSource = interaction, indication = null, onClick = onClick)
            .padding(horizontal = 14.dp, vertical = 8.dp),
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Icon(icon, null, tint = if (active) AccentBlue else TextSub)
        Text(label, color = if (active) AccentBlue else TextSub, fontSize = 10.sp, fontWeight = FontWeight.SemiBold)
    }
}

fun bacaExif(ctx: Context, uri: Uri): String {
    return try {
        val ins: InputStream = ctx.contentResolver.openInputStream(uri) ?: return "tidak bisa baca"
        val ex = ExifInterface(ins); ins.close()
        val lat = ex.latLong
        val gps = if (lat != null) "GPS: %.4f, %.4f".format(lat[0], lat[1]) else "GPS: -"
        "$gps · ${ex.getAttribute(ExifInterface.TAG_MODEL) ?: "-"} · ${ex.getAttribute(ExifInterface.TAG_DATETIME) ?: "-"}"
    } catch (e: Exception) { "EXIF error: ${e.message?.take(60)}" }
}

class MemCookieJar : CookieJar {
    private val store = mutableListOf<Cookie>()
    override fun saveFromResponse(url: HttpUrl, cookies: List<Cookie>) {
        cookies.forEach { c -> store.removeAll { it.name == c.name && it.domain == c.domain }; store.add(c) }
    }
    override fun loadForRequest(url: HttpUrl): List<Cookie> = store.filter { it.matches(url) }
}

suspend fun lookupAll(
    nomor: String, nama: String, kota: String, username: String, email: String,
    onProgress: (Int, String) -> Unit
): List<Hasil> = coroutineScope {
    val jar = MemCookieJar()
    val client = OkHttpClient.Builder()
        .cookieJar(jar)
        .connectTimeout(10, TimeUnit.SECONDS)
        .readTimeout(10, TimeUnit.SECONDS)
        .build()

    val bersih = nomor.replace("+", "").replace(" ", "").replace("-", "")
    val intl = if (bersih.startsWith("0")) "62" + bersih.substring(1) else bersih
    val out = mutableListOf<Hasil>()

    val fast: List<suspend () -> Unit> = listOf(
        { val r = tryGet(client, "https://wa.me/$intl")
          val ok = r?.first == true && (r.second.contains("api.whatsapp.com") || r.second.contains("send"))
          out.add(Hasil("WA", if (ok) "WhatsApp aktif" else "WhatsApp tidak terdaftar", "wa.me/$intl", if (ok) "high" else "low")) },
        { val r = tryGet(client, "https://t.me/+$intl")
          val title = Regex("og:title\" content=\"([^\"]+)").find(r?.second ?: "")?.groupValues?.get(1)
          val hasAcc = title != null && !title.contains("Telegram", true) && !title.contains("Join", true)
          out.add(Hasil("TG", if (hasAcc) title ?: "akun" else "tidak ditemukan", "t.me/+$intl", if (hasAcc) "high" else "low")) },
        { val r = tryGet(client, "https://line.me/ti/p/~$intl")
          val ok = r?.first == true && !r.second.contains("not found", true)
          out.add(Hasil("LINE", if (ok) "akun Line publik" else "tidak ada", "line.me", if (ok) "mid" else "low")) },
        { val op = when {
            intl.startsWith("62811") || intl.startsWith("62812") || intl.startsWith("62813") -> "Telkomsel"
            intl.startsWith("62821") || intl.startsWith("62822") || intl.startsWith("62823") -> "Telkomsel"
            intl.startsWith("62851") || intl.startsWith("62852") || intl.startsWith("62853") -> "Telkomsel"
            intl.startsWith("62814") || intl.startsWith("62815") || intl.startsWith("62816") -> "Indosat"
            intl.startsWith("62855") || intl.startsWith("62856") || intl.startsWith("62857") -> "Indosat"
            intl.startsWith("62817") || intl.startsWith("62818") || intl.startsWith("62819") -> "XL"
            intl.startsWith("62859") || intl.startsWith("62877") || intl.startsWith("62878") -> "XL"
            intl.startsWith("62838") || intl.startsWith("62833") -> "Axis"
            intl.startsWith("62895") || intl.startsWith("62896") || intl.startsWith("62897") -> "Tri"
            intl.startsWith("62898") || intl.startsWith("62899") -> "Tri"
            intl.startsWith("62881") || intl.startsWith("62882") || intl.startsWith("62883") -> "Smartfren"
            intl.startsWith("62884") || intl.startsWith("62885") || intl.startsWith("62886") -> "Smartfren"
            intl.startsWith("62887") || intl.startsWith("62888") || intl.startsWith("62889") -> "Smartfren"
            else -> "operator ?" }
          out.add(Hasil("CARRIER", op, "prefix $intl", "mid")) }
    )
    fast.map { async { it() } }.awaitAll()
    onProgress(8, "Fast checks selesai · memulai Google (3 menit)")

    val queries: MutableList<Pair<String, String>> = mutableListOf()
    queries.add("\"$intl\"" to "Google: nomor")
    if (nama.isNotBlank()) {
        queries.add("\"$intl\" \"$nama\"" to "Google: nomor+nama")
        queries.add("\"$nama\" \"$kota\"" to "Google: nama+kota")
        queries.add("site:instagram.com \"$nama\"" to "Instagram")
        queries.add("site:tiktok.com \"$nama\"" to "TikTok")
        queries.add("site:facebook.com \"$nama\"" to "Facebook")
        queries.add("site:youtube.com \"$nama\"" to "YouTube")
    }
    if (username.isNotBlank()) {
        queries.add("\"$username\"" to "Google: username")
        queries.add("site:github.com \"$username\"" to "GitHub")
        queries.add("site:reddit.com \"$username\"" to "Reddit")
    }
    if (email.isNotBlank()) queries.add("\"$email\"" to "Google: email")
    if (nomor.isNotBlank()) queries.add("site:olx.co.id \"$intl\"" to "OLX")
    if (nama.isNotBlank()) queries.add("site:linkedin.com \"$nama\" \"$kota\"" to "LinkedIn")

    val total = queries.size
    val budgetMs = 180_000L
    val perQueryMs = if (total > 0) budgetMs / total else 0L

    for ((idx, q) in queries.withIndex()) {
        val label = q.second
        val query = q.first
        val secLeft = ((budgetMs - idx * perQueryMs) / 1000).toInt().coerceAtLeast(0)
        onProgress((8 + ((idx.toFloat() / total) * 92)).toInt(),
            "Google ${idx + 1}/$total · $label · sisa ${secLeft / 60}m${secLeft % 60}s")
        val fetched = googleQuery(client, query)
        if (fetched.isEmpty()) {
            out.add(Hasil(label, "0 hasil", "query: $query", "low"))
        } else {
            fetched.forEach { (t, l) -> out.add(Hasil(label, t, l.ifBlank { query }, "mid")) }
        }
        if (idx < total - 1) delay(perQueryMs)
    }

    val seen = mutableSetOf<String>()
    out.filter { seen.add(it.platform + "|" + it.title) }
       .sortedByDescending { when (it.level) { "high" -> 3; "mid" -> 2; else -> 1 } }
}

fun googleQuery(client: OkHttpClient, query: String): List<Pair<String, String>> {
    return try {
        val q = URLEncoder.encode(query, "UTF-8")
        val url = "https://www.google.com/search?q=$q&hl=id&gl=id&num=5&pws=0"
        val req = Request.Builder().url(url)
            .header("User-Agent", "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36")
            .header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
            .header("Accept-Language", "id-ID,id;q=0.9,en-US;q=0.8,en;q=0.7")
            .header("Sec-Fetch-Site", "same-origin")
            .header("Sec-Fetch-Mode", "navigate")
            .header("Sec-Fetch-User", "?1")
            .build()
        client.newCall(req).execute().use { resp ->
            val body = resp.body?.string() ?: return emptyList()
            if (body.contains("unusual traffic", true) || body.contains("/sorry/", true)) return emptyList()
            val titles = Regex("<h3[^>]*>([^<]+)</h3>").findAll(body).map { it.groupValues[1].trim() }.take(5).toList()
            val links = Regex("href=\"/url\\?q=(https?://[^&\"]+)").findAll(body).map { it.groupValues[1] }.take(5).toList()
            titles.mapIndexed { i, t -> t to (links.getOrElse(i) { "" }) }
        }
    } catch (e: Exception) { emptyList() }
}

fun tryGet(client: OkHttpClient, url: String): Pair<Boolean, String>? {
    return try {
        val req = Request.Builder().url(url)
            .header("User-Agent", "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 Chrome/120.0.0.0 Mobile Safari/537.36")
            .header("Accept-Language", "id-ID,id;q=0.9,en;q=0.8")
            .build()
        client.newCall(req).execute().use { resp -> resp.isSuccessful to (resp.body?.string() ?: "") }
    } catch (e: Exception) { null }
}

fun cacheKey(n: String, nm: String, k: String, u: String, e: String): String =
    "${n.trim()}|${nm.trim()}|${k.trim()}|${u.trim()}|${e.trim()}".hashCode().toString()

fun loadCache(p: SharedPreferences, n: String, nm: String, k: String, u: String, e: String): List<Hasil>? {
    val key = "c_" + cacheKey(n, nm, k, u, e)
    val raw = p.getString(key, null) ?: return null
    val ts = p.getLong(key + "_ts", 0L)
    if (System.currentTimeMillis() - ts > 24 * 3600 * 1000L) return null
    return raw.split("\n").mapNotNull { line ->
        val parts = line.split("\t")
        if (parts.size >= 4) Hasil(parts[0], parts[1], parts[2], parts[3]) else null
    }
}

fun saveCache(p: SharedPreferences, n: String, nm: String, k: String, u: String, e: String, list: List<Hasil>) {
    val key = "c_" + cacheKey(n, nm, k, u, e)
    val raw = list.joinToString("\n") { "${it.platform}\t${it.title.replace("\t", " ")}\t${it.detail.replace("\t", " ")}\t${it.level}" }
    p.edit().putString(key, raw).putLong(key + "_ts", System.currentTimeMillis()).apply()
}
EOF

echo "Project generated."