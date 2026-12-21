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
        versionCode 17
        versionName "4.8"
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
import android.content.Intent
import android.content.SharedPreferences
import android.net.Uri
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.compose.setContent
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.foundation.BorderStroke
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
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.exifinterface.media.ExifInterface
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.async
import kotlinx.coroutines.awaitAll
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.Cookie
import okhttp3.CookieJar
import okhttp3.HttpUrl
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody.Companion.toRequestBody
import org.json.JSONArray
import org.json.JSONObject
import java.io.InputStream
import java.net.URLDecoder
import java.net.URLEncoder
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicInteger

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { App() }
    }
}

val BgDeep = Color(0xFF08080F)
val BgCardSolid = Color(0xFF12121A)
val GlassBg = Color(0x1AFFFFFF)
val GlassBorder = Color(0x26FFFFFF)
val TextWhite = Color(0xFFF5F5F7)
val TextSub = Color(0xFFA0A0B0)
val TextDim = Color(0xFF6E6E7E)
val AccentOrange = Color(0xFFFF9F43)
val AccentOrangeSoft = Color(0x33FF9F43)
val AccentBlue = Color(0xFF3B82F6)
val AccentPurple = Color(0xFF8B5CF6)
val AccentGreen = Color(0xFF22C55E)
val AccentAmber = Color(0xFFF59E0B)
val AccentRed = Color(0xFFEF4444)

data class Hasil(val platform: String, val title: String, val detail: String, val level: String, val url: String = "")

@Composable
fun App() {
    val ctx = LocalContext.current
    val prefs = remember { ctx.getSharedPreferences("recon", Context.MODE_PRIVATE) }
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
    var serpKey by remember { mutableStateOf(prefs.getString("serpapi_key", "") ?: "") }
    var quotaUsed by remember { mutableStateOf(prefs.getInt("quota_used", 0)) }
    val scope = rememberCoroutineScope()
    val mainHandler = remember { Handler(Looper.getMainLooper()) }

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

    Box(Modifier.fillMaxSize().background(BgDeep)) {
        Column(Modifier.fillMaxSize()) {
            Column(Modifier.weight(1f).verticalScroll(rememberScrollState()).padding(16.dp)) {
                when (tab) {
                    0 -> HomeTab(onStartScan = { tab = 1 }, serpKey, quotaUsed, hasil.size)
                    1 -> SearchTab(
                        nomor, { nomor = it },
                        nama, { nama = it },
                        kota, { kota = it },
                        username, { username = it },
                        email, { email = it },
                        showMore, { showMore = !showMore },
                        fotoUri, { picker.launch("image/*") },
                        exif, skor, busy, progress, statusText, serpKey, quotaUsed, hasil,
                        onScan = {
                            if (!busy && nomor.isNotBlank()) {
                                busy = true
                                progress = 0
                                statusText = "Menyiapkan…"
                                hasil = emptyList()
                                val keySnapshot = serpKey
                                scope.launch {
                                    val res = withContext(Dispatchers.IO) {
                                        lookupAll(ctx, fotoUri, nomor, nama, kota, username, email, keySnapshot) { p, s ->
                                            mainHandler.post {
                                                progress = p
                                                statusText = s
                                            }
                                        }
                                    }
                                    hasil = res.first
                                    quotaUsed += res.second
                                    prefs.edit().putInt("quota_used", quotaUsed).apply()
                                    busy = false
                                    progress = 100
                                    statusText = "Selesai · ${res.first.size} temuan · ${res.second} kuota SerpAPI"
                                }
                            }
                        }
                    )
                    2 -> ToolsTab(onPick = { tab = 1 })
                    3 -> SettingsTab(serpKey, setKey = {
                        serpKey = it
                        prefs.edit().putString("serpapi_key", it).apply()
                    }, quotaUsed, onReset = {
                        quotaUsed = 0
                        prefs.edit().putInt("quota_used", 0).apply()
                    })
                    4 -> InfoTab()
                }
            }
            BottomNavBar(tab, onSelect = { tab = it })
        }
    }
}

@Composable
fun HomeTab(onStartScan: () -> Unit, serpKey: String, quotaUsed: Int, totalHasil: Int) {
    Spacer(Modifier.height(8.dp))
    HeaderBar3D()
    Spacer(Modifier.height(18.dp))

    Card(
        shape = RoundedCornerShape(24.dp),
        colors = CardDefaults.cardColors(containerColor = BgCardSolid),
        border = BorderStroke(1.dp, GlassBorder),
        modifier = Modifier.fillMaxWidth()
    ) {
        Column(Modifier.padding(18.dp)) {
            Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                Box(Modifier.size(48.dp).clip(RoundedCornerShape(14.dp)).background(AccentOrangeSoft),
                    contentAlignment = Alignment.Center) {
                    Icon(Icons.Default.Home, null, tint = AccentOrange)
                }
                Spacer(Modifier.width(12.dp))
                Column(Modifier.weight(1f)) {
                    Text("ACTIVE SESSION", color = TextSub, fontSize = 11.sp, letterSpacing = 1.5.sp)
                    Text("RECON CORE READY", color = AccentBlue, fontSize = 13.sp, fontWeight = FontWeight.Bold)
                }
                Box(Modifier.clip(RoundedCornerShape(10.dp)).background(AccentOrange)
                    .padding(horizontal = 12.dp, vertical = 6.dp)) {
                    Text("READY", color = Color.Black, fontWeight = FontWeight.Black, fontSize = 11.sp)
                }
            }
            Spacer(Modifier.height(14.dp))
            Box(Modifier.fillMaxWidth().height(10.dp).clip(RoundedCornerShape(5.dp)).background(Color(0x33FFFFFF))) {
                Box(Modifier.fillMaxWidth(if (serpKey.isNotBlank()) 0.95f else 0.51f)
                    .height(10.dp).clip(RoundedCornerShape(5.dp)).background(AccentOrange))
            }
            Spacer(Modifier.height(8.dp))
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                Text("ENGINE STABILITY", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 11.sp, letterSpacing = 1.5.sp)
                Text(if (serpKey.isNotBlank()) "95% · STABIL" else "51% · BELUM ADA KEY",
                    color = AccentOrange, fontSize = 10.sp, fontWeight = FontWeight.Bold)
            }
        }
    }
    Spacer(Modifier.height(14.dp))

    Card(
        shape = RoundedCornerShape(24.dp),
        colors = CardDefaults.cardColors(containerColor = BgCardSolid),
        border = BorderStroke(1.dp, GlassBorder),
        modifier = Modifier.fillMaxWidth()
    ) {
        Column(Modifier.padding(18.dp)) {
            Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                Icon(Icons.Default.Search, null, tint = TextWhite, modifier = Modifier.size(18.dp))
                Spacer(Modifier.width(8.dp))
                Text("STATUS SERVER", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 14.sp, letterSpacing = 1.5.sp)
                Spacer(Modifier.weight(1f))
                Box(Modifier.clip(RoundedCornerShape(10.dp)).background(Color(0x3322C55E))
                    .padding(horizontal = 10.dp, vertical = 4.dp)) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Box(Modifier.size(6.dp).clip(CircleShape).background(AccentGreen))
                        Spacer(Modifier.width(6.dp))
                        Text("ON", color = AccentGreen, fontWeight = FontWeight.Bold, fontSize = 11.sp)
                    }
                }
            }
            Spacer(Modifier.height(14.dp))
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                StatBox("KUOTA", "${(100 - quotaUsed).coerceAtLeast(0)}", AccentOrange, Modifier.weight(1f))
                StatBox("DIRECT", "62", AccentGreen, Modifier.weight(1f))
                StatBox("TEMUAN", "$totalHasil", TextWhite, Modifier.weight(1f))
            }
        }
    }
    Spacer(Modifier.height(14.dp))

    Card(
        shape = RoundedCornerShape(24.dp),
        colors = CardDefaults.cardColors(containerColor = BgCardSolid),
        border = BorderStroke(1.dp, GlassBorder),
        modifier = Modifier.fillMaxWidth()
    ) {
        Column(Modifier.padding(18.dp)) {
            Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                Icon(Icons.Default.Info, null, tint = AccentOrange, modifier = Modifier.size(18.dp))
                Spacer(Modifier.width(8.dp))
                Text("TENTANG APLIKASI", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 14.sp, letterSpacing = 1.5.sp)
            }
            Spacer(Modifier.height(10.dp))
            Text("RECON", color = TextWhite, fontWeight = FontWeight.Black, fontSize = 28.sp, letterSpacing = 3.sp)
            Text("INTELLIGENCE APP", color = AccentOrange, fontWeight = FontWeight.Bold, fontSize = 11.sp, letterSpacing = 3.sp)
            Spacer(Modifier.height(12.dp))
            Text("Recon toolkit untuk mencari jejak digital dari satu nomor, nama, foto, username, atau email. 80+ platform, satu laporan.",
                color = TextSub, fontSize = 13.sp, lineHeight = 19.sp)
            Spacer(Modifier.height(16.dp))
            PressableButton(true, onClick = onStartScan) {
                Text("MULAI SCAN", color = Color.White, fontWeight = FontWeight.Black, fontSize = 16.sp, letterSpacing = 3.sp)
            }
        }
    }
    Spacer(Modifier.height(14.dp))

    Card(
        shape = RoundedCornerShape(24.dp),
        colors = CardDefaults.cardColors(containerColor = BgCardSolid),
        border = BorderStroke(1.dp, GlassBorder),
        modifier = Modifier.fillMaxWidth()
    ) {
        Column(Modifier.padding(18.dp)) {
            Text("CREDIT BY", color = TextSub, fontSize = 11.sp, letterSpacing = 2.sp)
            Spacer(Modifier.height(4.dp))
            Text("TAHUASIN", color = TextWhite, fontWeight = FontWeight.Black, fontSize = 24.sp, letterSpacing = 2.sp)
            Text("Intelligence App v4.8", color = AccentOrange, fontSize = 12.sp, fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(10.dp))
            Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                Chip("RECON", AccentBlue)
                Chip("OSINT", AccentPurple)
                Chip("80+", AccentOrange)
                Chip("WEB", AccentGreen)
            }
        }
    }
    Spacer(Modifier.height(20.dp))
}

@Composable
fun StatBox(label: String, value: String, valueColor: Color, modifier: Modifier = Modifier) {
    Column(
        modifier.clip(RoundedCornerShape(16.dp)).background(Color(0x1AFFFFFF))
            .border(1.dp, GlassBorder, RoundedCornerShape(16.dp)).padding(12.dp)
    ) {
        Text(label, color = TextSub, fontSize = 10.sp, letterSpacing = 1.sp)
        Spacer(Modifier.height(6.dp))
        Text(value, color = valueColor, fontWeight = FontWeight.Black, fontSize = 20.sp, fontFamily = FontFamily.Monospace)
    }
}

@Composable
fun Chip(text: String, color: Color) {
    Box(Modifier.clip(RoundedCornerShape(10.dp)).background(color.copy(alpha = 0.15f))
        .border(1.dp, color.copy(alpha = 0.5f), RoundedCornerShape(10.dp))
        .padding(horizontal = 10.dp, vertical = 5.dp)) {
        Text(text, color = color, fontWeight = FontWeight.Bold, fontSize = 11.sp, letterSpacing = 1.sp)
    }
}

@Composable
fun SearchTab(
    nomor: String, setNomor: (String) -> Unit,
    nama: String, setNama: (String) -> Unit,
    kota: String, setKota: (String) -> Unit,
    username: String, setUsername: (String) -> Unit,
    email: String, setEmail: (String) -> Unit,
    showMore: Boolean, toggleMore: () -> Unit,
    fotoUri: Uri?, onPickPhoto: () -> Unit,
    exif: String?, skor: Int,
    busy: Boolean, progress: Int, statusText: String,
    serpKey: String, quotaUsed: Int,
    hasil: List<Hasil>, onScan: () -> Unit
) {
    HeaderBar3D()
    Spacer(Modifier.height(14.dp))
    SearchForm(
        nomor, setNomor, nama, setNama, kota, setKota,
        username, setUsername, email, setEmail,
        showMore, toggleMore, fotoUri, onPickPhoto, exif, skor
    )
    Spacer(Modifier.height(14.dp))
    StatusCard(busy, progress, skor, statusText, serpKey, quotaUsed)
    Spacer(Modifier.height(14.dp))
    PressableButton(nomor.isNotBlank() && !busy, onClick = onScan) {
        Text(if (busy) "SCAN BERJALAN…" else "CARI SEKARANG",
            color = Color.White, fontWeight = FontWeight.Bold, fontSize = 16.sp)
    }
    if (hasil.isNotEmpty()) {
        Spacer(Modifier.height(18.dp))
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
            Text("HASIL", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 15.sp)
            Text("${hasil.size} temuan · ketuk untuk buka", color = TextSub, fontSize = 11.sp)
        }
        Spacer(Modifier.height(10.dp))
        hasil.forEach { h ->
            HasilRow(h)
            Spacer(Modifier.height(8.dp))
        }
    }
    Spacer(Modifier.height(20.dp))
}

@Composable
fun ToolsTab(onPick: () -> Unit) {
    HeaderBar3D()
    Spacer(Modifier.height(14.dp))
    Text("TOOLS", color = TextWhite, fontWeight = FontWeight.Black, fontSize = 22.sp, letterSpacing = 2.sp)
    Text("Alat bantu RECON", color = TextSub, fontSize = 12.sp)
    Spacer(Modifier.height(16.dp))

    Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
        ToolCard("NOMOR", "WA · TG · Line · carrier", AccentBlue, Modifier.weight(1f), onPick)
        ToolCard("USERNAME", "60+ platform", AccentPurple, Modifier.weight(1f), onPick)
    }
    Spacer(Modifier.height(12.dp))
    Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
        ToolCard("FOTO", "EXIF + Lens + Market", AccentOrange, Modifier.weight(1f), onPick)
        ToolCard("EMAIL", "Breach + Gravatar", AccentGreen, Modifier.weight(1f), onPick)
    }
    Spacer(Modifier.height(12.dp))
    Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
        ToolCard("MARKETPLACE", "Shopee · Tokopedia · Lazada", AccentAmber, Modifier.weight(1f), onPick)
        ToolCard("GOOGLE LENS", "Reverse image", AccentRed, Modifier.weight(1f), onPick)
    }
    Spacer(Modifier.height(20.dp))
}

@Composable
fun ToolCard(title: String, sub: String, color: Color, modifier: Modifier, onClick: () -> Unit) {
    Box(
        modifier.clip(RoundedCornerShape(20.dp)).background(BgCardSolid)
            .border(1.dp, GlassBorder, RoundedCornerShape(20.dp))
            .clickable(onClick = onClick).padding(16.dp)
    ) {
        Column {
            Box(Modifier.size(40.dp).clip(RoundedCornerShape(12.dp)).background(color.copy(alpha = 0.2f)),
                contentAlignment = Alignment.Center) {
                Box(Modifier.size(16.dp).clip(CircleShape).background(color))
            }
            Spacer(Modifier.height(12.dp))
            Text(title, color = TextWhite, fontWeight = FontWeight.Black, fontSize = 13.sp, letterSpacing = 1.sp)
            Spacer(Modifier.height(4.dp))
            Text(sub, color = TextSub, fontSize = 11.sp, lineHeight = 15.sp)
        }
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
        Text("80+ platform · 1 laporan · scan ~20 detik", color = TextSub, fontSize = 12.sp)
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
                if (fotoUri != null) "EXIF + Lens" else "+25%",
                fotoUri != null, onPickPhoto, Modifier.weight(1f)
            )
            GlassActionTile(
                if (showMore) "Detail ▲" else "Detail ▼",
                "username, email", false, toggleMore, Modifier.weight(1f)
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
fun StatusCard(busy: Boolean, progress: Int, skor: Int, statusText: String, serpKey: String, quotaUsed: Int) {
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
        Spacer(Modifier.height(4.dp))
        if (serpKey.isNotBlank()) {
            Text("SerpAPI: ${quotaUsed.coerceAtMost(100)}/100 terpakai bulan ini",
                color = if (quotaUsed < 90) TextDim else AccentAmber, fontSize = 11.sp)
        } else {
            Text("SerpAPI key belum diisi — isi di tab Settings", color = AccentAmber, fontSize = 11.sp)
        }
    }
}

@Composable
fun SettingsTab(serpKey: String, setKey: (String) -> Unit, quotaUsed: Int, onReset: () -> Unit) {
    val ctx = LocalContext.current
    var temp by remember(serpKey) { mutableStateOf(serpKey) }
    var testResult by remember { mutableStateOf("") }
    var testing by remember { mutableStateOf(false) }
    val scope = rememberCoroutineScope()
    HeaderBar3D()
    Spacer(Modifier.height(14.dp))
    GlassCard {
        Text("SETTINGS", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 16.sp)
        Spacer(Modifier.height(14.dp))
        Text("SerpAPI Key", color = TextSub, fontSize = 12.sp)
        Spacer(Modifier.height(6.dp))
        OutlinedTextField(
            value = temp,
            onValueChange = { temp = it },
            modifier = Modifier.fillMaxWidth(),
            singleLine = true,
            placeholder = { Text("tempel key dari serpapi.com/dashboard", color = TextDim, fontSize = 12.sp) },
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
        Spacer(Modifier.height(10.dp))
        Button(
            onClick = {
                val k = temp.trim()
                setKey(k)
                Toast.makeText(ctx, "Key tersimpan ✓", Toast.LENGTH_SHORT).show()
            },
            enabled = temp.isNotBlank(),
            modifier = Modifier.fillMaxWidth().height(56.dp),
            shape = RoundedCornerShape(16.dp),
            colors = ButtonDefaults.buttonColors(
                containerColor = AccentBlue,
                contentColor = Color.White
            )
        ) {
            Text("SIMPAN KEY", fontWeight = FontWeight.Bold, fontSize = 15.sp)
        }
        Spacer(Modifier.height(10.dp))
        Button(
            onClick = {
                if (!testing && temp.isNotBlank()) {
                    testing = true
                    testResult = "Menguji…"
                    scope.launch {
                        val res = withContext(Dispatchers.IO) { testSerpKey(temp.trim()) }
                        testResult = res
                        testing = false
                    }
                }
            },
            enabled = temp.isNotBlank() && !testing,
            modifier = Modifier.fillMaxWidth().height(56.dp),
            shape = RoundedCornerShape(16.dp),
            colors = ButtonDefaults.buttonColors(
                containerColor = AccentOrange,
                contentColor = Color.Black
            )
        ) {
            Text(if (testing) "MENGUJI…" else "TEST KEY", fontWeight = FontWeight.Black, fontSize = 15.sp)
        }
        if (testResult.isNotBlank()) {
            Spacer(Modifier.height(10.dp))
            val c = when {
                testResult.startsWith("OK") -> AccentGreen
                testResult.contains("Invalid", true) || testResult.contains("format", true) -> AccentRed
                testResult.contains("quota", true) || testResult.contains("run out", true) -> AccentAmber
                else -> TextSub
            }
            Text(testResult, color = c, fontSize = 12.sp, fontWeight = FontWeight.Bold, lineHeight = 17.sp)
        }
        Spacer(Modifier.height(14.dp))
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
            Text("Kuota lokal: $quotaUsed/100", color = TextSub, fontSize = 12.sp)
            Text("Reset", color = AccentBlue, fontSize = 12.sp, fontWeight = FontWeight.Bold,
                modifier = Modifier.clickable {
                    onReset()
                    Toast.makeText(ctx, "Kuota direset", Toast.LENGTH_SHORT).show()
                })
        }
        Spacer(Modifier.height(10.dp))
        Text("Free plan SerpAPI 100 search/bulan. Scan pakai ~11 kuota (10 Google + 1 Lens). Key format: 64 karakter hex (0-9, a-f). Kalau key mulai dengan 'flw_' itu bukan SerpAPI.",
            color = TextDim, fontSize = 11.sp, lineHeight = 16.sp)
    }
    Spacer(Modifier.height(20.dp))
}

@Composable
fun InfoTab() {
    HeaderBar3D()
    Spacer(Modifier.height(14.dp))
    GlassCard {
        Text("TENTANG", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 16.sp)
        Spacer(Modifier.height(8.dp))
        Text("RECON v4.8", color = TextWhite, fontWeight = FontWeight.SemiBold)
        Text("Intelligence App — OSINT toolkit 80+ platform.", color = TextSub, fontSize = 12.sp)
        Spacer(Modifier.height(12.dp))
        Text("62 direct check + 10 Google query via SerpAPI + 20 site-search DDG fallback + Google Lens untuk foto. Ketuk baris hasil untuk buka link sumber.",
            color = TextDim, fontSize = 12.sp)
    }
    Spacer(Modifier.height(20.dp))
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
    val ctx = LocalContext.current
    val color = when (h.level) { "high" -> AccentGreen; "mid" -> AccentAmber; else -> TextDim }
    Row(
        Modifier.fillMaxWidth().clip(RoundedCornerShape(14.dp))
            .background(GlassBg).border(1.dp, GlassBorder, RoundedCornerShape(14.dp))
            .clickable {
                if (h.url.isNotBlank()) {
                    try {
                        val intent = Intent(Intent.ACTION_VIEW, Uri.parse(h.url))
                        ctx.startActivity(intent)
                    } catch (e: Exception) {
                        Toast.makeText(ctx, "Link tidak bisa dibuka", Toast.LENGTH_SHORT).show()
                    }
                }
            }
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
        Column(horizontalAlignment = Alignment.End) {
            Text(h.platform, color = color, fontWeight = FontWeight.Bold, fontSize = 10.sp)
            if (h.url.isNotBlank()) {
                Text("↗", color = color, fontSize = 14.sp, fontWeight = FontWeight.Bold)
            }
        }
    }
}

@Composable
fun BottomNavBar(tab: Int, onSelect: (Int) -> Unit) {
    Row(
        Modifier.fillMaxWidth().background(Color(0xCC12121A))
            .padding(horizontal = 8.dp, vertical = 10.dp),
        horizontalArrangement = Arrangement.SpaceEvenly,
        verticalAlignment = Alignment.CenterVertically
    ) {
        NavItem("Home", Icons.Default.Home, tab == 0) { onSelect(0) }
        NavItem("Search", Icons.Default.Search, tab == 1) { onSelect(1) }
        Box(
            Modifier.size(56.dp).clip(CircleShape)
                .background(Brush.linearGradient(listOf(AccentOrange, Color(0xFFFF7B3C))))
                .clickable { onSelect(2) },
            contentAlignment = Alignment.Center
        ) {
            Icon(Icons.Default.Search, null, tint = Color.White, modifier = Modifier.size(26.dp))
        }
        NavItem("Settings", Icons.Default.Settings, tab == 3) { onSelect(3) }
        NavItem("Info", Icons.Default.Info, tab == 4) { onSelect(4) }
    }
}

@Composable
fun NavItem(label: String, icon: ImageVector, active: Boolean, onClick: () -> Unit) {
    val interaction = remember { MutableInteractionSource() }
    val pressed by interaction.collectIsPressedAsState()
    val scale by animateFloatAsState(if (pressed) 0.9f else 1f, tween(100), label = "nav")
    Column(
        Modifier.scale(scale).clip(RoundedCornerShape(14.dp))
            .background(if (active) Color(0x33FF9F43) else Color.Transparent)
            .clickable(interactionSource = interaction, indication = null, onClick = onClick)
            .padding(horizontal = 10.dp, vertical = 6.dp),
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Icon(icon, null, tint = if (active) AccentOrange else TextSub, modifier = Modifier.size(20.dp))
        Text(label, color = if (active) AccentOrange else TextSub, fontSize = 9.sp, fontWeight = FontWeight.SemiBold)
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

suspend fun testSerpKey(key: String): String {
    val formatHex = Regex("^[a-fA-F0-9]{64}$").matches(key)
    val formatBad = key.startsWith("flw_") || key.startsWith("sk_") || key.startsWith("pk_") || key.contains("live_") || key.contains("test_")
    if (formatBad) {
        return "✗ Format salah — key bukan format SerpAPI. Key SerpAPI = 64 karakter hex (0-9, a-f). Kalau key mulai 'flw_', 'sk_', 'live_' — itu key dari layanan lain. Ambil dari serpapi.com/dashboard."
    }
    if (!formatHex) {
        return "✗ Format tidak cocok — key SerpAPI harus 64 karakter hex. Key kamu: ${key.length} karakter. Cek lagi di serpapi.com/dashboard."
    }
    val client = OkHttpClient.Builder()
        .connectTimeout(15, TimeUnit.SECONDS)
        .readTimeout(15, TimeUnit.SECONDS)
        .build()
    return try {
        val q = URLEncoder.encode("test", "UTF-8")
        val url = "https://serpapi.com/search?engine=google&q=$q&num=1&api_key=$key"
        val req = Request.Builder().url(url).build()
        client.newCall(req).execute().use { resp ->
            val body = resp.body?.string() ?: return "✗ Server tidak merespon"
            when {
                resp.code == 401 -> "✗ Invalid API key — SerpAPI menolak (HTTP 401). Key tidak cocok dengan akun SerpAPI. Copy ulang dari serpapi.com/dashboard."
                resp.code == 429 -> "✗ Rate limit / kuota habis (HTTP 429). Cek paket di serpapi.com/dashboard."
                resp.code >= 500 -> "✗ SerpAPI error server (HTTP ${resp.code}). Coba lagi sebentar."
                body.contains("Invalid API key", true) -> "✗ Invalid API key — SerpAPI bilang key tidak valid."
                body.contains("run out of searches", true) -> "✗ Kuota habis — 100 search/bulan sudah terpakai. Reset tanggal 1."
                resp.isSuccessful && body.contains("organic_results") -> "✓ OK — key valid! SerpAPI merespon. Siap dipakai scan."
                resp.isSuccessful -> "✓ Respon OK tapi tanpa organic_results — mungkin SerpAPI balas struktur lain. Coba scan untuk tes penuh."
                else -> "✗ HTTP ${resp.code} — ${body.take(120)}"
            }
        }
    } catch (e: Exception) {
        "✗ Koneksi error: ${e.message?.take(80) ?: "tidak diketahui"}"
    }
}

suspend fun lookupAll(
    ctx: Context, fotoUri: Uri?,
    nomor: String, nama: String, kota: String, username: String, email: String,
    serpKey: String,
    onProgress: (Int, String) -> Unit
): Pair<List<Hasil>, Int> = coroutineScope {
    val jar = MemCookieJar()
    val client = OkHttpClient.Builder()
        .cookieJar(jar)
        .connectTimeout(10, TimeUnit.SECONDS)
        .readTimeout(15, TimeUnit.SECONDS)
        .build()

    val bersih = nomor.replace("+", "").replace(" ", "").replace("-", "")
    val intl = if (bersih.startsWith("0")) "62" + bersih.substring(1) else bersih
    val out = mutableListOf<Hasil>()
    var quotaUsed = 0

    onProgress(3, "Direct check…")

    val directTasks = mutableListOf<suspend () -> Unit>()

    directTasks.add {
        val url = "https://wa.me/$intl"
        val r = tryGet(client, url)
        val ok = r?.first == true && (r.second.contains("api.whatsapp.com") || r.second.contains("send"))
        out.add(Hasil("WA", if (ok) "WhatsApp aktif" else "WhatsApp tidak terdaftar", url, if (ok) "high" else "low", url))
    }
    directTasks.add {
        val url = "https://t.me/+$intl"
        val r = tryGet(client, url)
        val t = Regex("og:title\" content=\"([^\"]+)").find(r?.second ?: "")?.groupValues?.get(1)
        val ok = t != null && !t.contains("Telegram", true) && !t.contains("Join", true)
        out.add(Hasil("TG", if (ok) t ?: "akun" else "tidak ditemukan", url, if (ok) "high" else "low", url))
    }
    directTasks.add {
        val url = "https://line.me/ti/p/~$intl"
        val r = tryGet(client, url)
        val ok = r?.first == true && !r.second.contains("not found", true)
        out.add(Hasil("LINE", if (ok) "akun Line publik" else "tidak ada", url, if (ok) "mid" else "low", url))
    }
    directTasks.add {
        val op = when {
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
            else -> "operator ?"
        }
        out.add(Hasil("CARRIER", op, "prefix $intl", "mid", "https://www.google.com/search?q=$intl"))
    }

    val userPlatforms = listOf(
        "GitHub" to "https://github.com/%s",
        "GitLab" to "https://gitlab.com/%s",
        "Bitbucket" to "https://bitbucket.org/%s",
        "Reddit" to "https://www.reddit.com/user/%s/about.json",
        "Twitter/X" to "https://x.com/%s",
        "Threads" to "https://www.threads.net/@%s",
        "Bluesky" to "https://bsky.app/profile/%s.bsky.social",
        "Mastodon" to "https://mastodon.social/@%s",
        "Instagram" to "https://www.instagram.com/%s/",
        "TikTok" to "https://www.tiktok.com/@%s",
        "Facebook" to "https://www.facebook.com/%s",
        "YouTube" to "https://www.youtube.com/@%s",
        "Twitch" to "https://www.twitch.tv/%s",
        "Kick" to "https://kick.com/%s",
        "Trovo" to "https://trovo.live/s/%s",
        "Pinterest" to "https://www.pinterest.com/%s/",
        "DeviantArt" to "https://www.deviantart.com/%s",
        "Flickr" to "https://www.flickr.com/people/%s",
        "Vimeo" to "https://vimeo.com/%s",
        "SoundCloud" to "https://soundcloud.com/%s",
        "Steam" to "https://steamcommunity.com/id/%s",
        "Roblox" to "https://www.roblox.com/users/profile?username=%s",
        "Medium" to "https://medium.com/@%s",
        "Substack" to "https://%s.substack.com",
        "Gravatar" to "https://en.gravatar.com/%s",
        "Keybase" to "https://keybase.io/%s",
        "Linktree" to "https://linktr.ee/%s",
        "Spotify" to "https://open.spotify.com/user/%s",
        "Telegram username" to "https://t.me/%s",
        "Signal" to "https://signal.me/#p/+%s",
        "VK" to "https://vk.com/%s",
        "OK.ru" to "https://ok.ru/%s",
        "Weibo" to "https://weibo.com/%s",
        "Line ID" to "https://line.me/ti/p/~%s",
        "Discord" to "https://discord.com/users/%s",
        "Dribbble" to "https://dribbble.com/%s",
        "Behance" to "https://www.behance.net/%s",
        "ProductHunt" to "https://www.producthunt.com/@%s",
        "Replit" to "https://replit.com/@%s",
        "CodePen" to "https://codepen.io/%s",
        "LeetCode" to "https://leetcode.com/%s",
        "HackerNews" to "https://news.ycombinator.com/user?id=%s",
        "Goodreads" to "https://www.goodreads.com/%s",
        "Letterboxd" to "https://letterboxd.com/%s",
        "Trakt" to "https://trakt.tv/users/%s",
        "LastFM" to "https://www.last.fm/user/%s",
        "Bandcamp" to "https://bandcamp.com/%s",
        "MixCloud" to "https://www.mixcloud.com/%s",
        "Yelp" to "https://www.yelp.com/user_details?userid=%s",
        "TripAdvisor" to "https://www.tripadvisor.com/members/%s",
        "Wikia" to "https://%s.fandom.com",
        "WordPress" to "https://%s.wordpress.com",
        "Blogger" to "https://%s.blogspot.com",
        "AboutMe" to "https://about.me/%s",
        "Carrd" to "https://%s.carrd.co",
        "Tumblr" to "https://%s.tumblr.com",
        "Bilibili" to "https://space.bilibili.com/%s",
        "Douyin" to "https://www.douyin.com/user/%s",
        "Kuaishou" to "https://www.kuaishou.com/profile/%s"
    )

    if (username.isNotBlank()) {
        userPlatforms.forEach { (label, urlTpl) ->
            directTasks.add {
                val url = urlTpl.format(username)
                val r = tryGet(client, url)
                val ok = r?.first == true
                if (ok) out.add(Hasil(label, "$username ada di $label", url, "high", url))
            }
        }
    }

    val totalTasks = directTasks.size
    val doneCount = AtomicInteger(0)
    directTasks.map { t ->
        async {
            try { t() } catch (e: Exception) {}
            val d = doneCount.incrementAndGet()
            onProgress(3 + (d * 27 / totalTasks.coerceAtLeast(1)), "Direct $d/$totalTasks")
        }
    }.awaitAll()
    onProgress(30, "Direct selesai · mulai Google")

    val googleQueries = mutableListOf<String>()
    googleQueries.add("\"$intl\"")
    if (nama.isNotBlank()) googleQueries.add("\"$intl\" \"$nama\"")
    if (nama.isNotBlank() && kota.isNotBlank()) googleQueries.add("\"$nama\" \"$kota\"")
    if (username.isNotBlank()) googleQueries.add("\"$username\"")
    if (email.isNotBlank()) googleQueries.add("\"$email\"")
    googleQueries.add("site:shopee.co.id \"$intl\"")
    googleQueries.add("site:tokopedia.com \"$intl\"")
    googleQueries.add("site:lazada.co.id \"$intl\"")
    googleQueries.add("site:olx.co.id \"$intl\"")
    if (nama.isNotBlank()) googleQueries.add("site:linkedin.com \"$nama\" \"$kota\"")

    if (serpKey.isNotBlank()) {
        val keyOk = Regex("^[a-fA-F0-9]{64}$").matches(serpKey)
        if (!keyOk) {
            onProgress(30, "Google dilewati · format key salah (harus 64-hex)")
        } else {
            googleQueries.forEachIndexed { i, q ->
                val r = serpSearch(client, serpKey, q)
                if (r.first) {
                    quotaUsed++
                    r.second.forEach { (title, link) ->
                        out.add(Hasil("Google", title, link, "mid", link))
                    }
                    onProgress(30 + (i * 20 / googleQueries.size.coerceAtLeast(1)), "Google ${i + 1}/${googleQueries.size} · ${r.second.size} hasil")
                } else {
                    onProgress(30 + (i * 20 / googleQueries.size.coerceAtLeast(1)), "Google ${i + 1}/${googleQueries.size} · ${r.second.size} error")
                }
            }
        }
    } else {
        onProgress(30, "SerpAPI key kosong — Google dilewati")
    }

    val ddgQueries = mutableListOf<String>()
    if (nama.isNotBlank()) {
        ddgQueries.add("site:instagram.com \"$nama\"")
        ddgQueries.add("site:tiktok.com \"$nama\"")
        ddgQueries.add("site:facebook.com \"$nama\"")
        ddgQueries.add("site:youtube.com \"$nama\"")
        ddgQueries.add("site:twitter.com \"$nama\"")
        ddgQueries.add("site:github.com \"$nama\"")
        ddgQueries.add("site:reddit.com \"$nama\"")
        ddgQueries.add("site:twitch.tv \"$nama\"")
        ddgQueries.add("site:pinterest.com \"$nama\"")
        ddgQueries.add("site:steamcommunity.com \"$nama\"")
        ddgQueries.add("site:play.google.com \"$nama\"")
        ddgQueries.add("site:apkpure.com \"$nama\"")
        ddgQueries.add("site:kaskus.co.id \"$nama\"")
        ddgQueries.add("site:tokopedia.com \"$nama\"")
        ddgQueries.add("site:bukalapak.com \"$nama\"")
        ddgQueries.add("site:blibli.com \"$nama\"")
        ddgQueries.add("site:linkedin.com \"$nama\" \"$kota\"")
        ddgQueries.add("site:kompasiana.com \"$nama\"")
        ddgQueries.add("site:detik.com \"$nama\"")
        ddgQueries.add("site:quora.com \"$nama\"")
    } else if (username.isNotBlank()) {
        ddgQueries.add("site:instagram.com \"$username\"")
        ddgQueries.add("site:tiktok.com \"$username\"")
        ddgQueries.add("site:facebook.com \"$username\"")
        ddgQueries.add("site:youtube.com \"$username\"")
        ddgQueries.add("site:x.com \"$username\"")
        ddgQueries.add("site:github.com \"$username\"")
        ddgQueries.add("site:reddit.com \"$username\"")
        ddgQueries.add("site:twitch.tv \"$username\"")
        ddgQueries.add("site:pinterest.com \"$username\"")
        ddgQueries.add("site:medium.com \"$username\"")
    }

    ddgQueries.forEachIndexed { i, q ->
        val r = ddgSearch(client, q)
        r.forEach { (title, link) ->
            if (link.isNotBlank()) {
                out.add(Hasil("DDG", title, link, "mid", link))
            }
        }
        onProgress(50 + (i * 20 / ddgQueries.size.coerceAtLeast(1)), "DDG ${i + 1}/${ddgQueries.size}")
    }

    if (fotoUri != null && serpKey.isNotBlank()) {
        onProgress(75, "Google Lens reverse image…")
        val lens = serpLens(ctx, client, serpKey, fotoUri)
        if (lens.first) {
            quotaUsed++
            lens.second.forEach { (title, link) ->
                val isMarket = link.contains("shopee") || link.contains("tokopedia") ||
                               link.contains("lazada") || link.contains("bukalapak") ||
                               link.contains("olx") || link.contains("blibli") ||
                               (link.contains("facebook.com") && link.contains("marketplace")) ||
                               link.contains("instagram.com") || link.contains("tiktok.com")
                out.add(Hasil(if (isMarket) "MARKETPLACE" else "LENS", title, link,
                    if (isMarket) "high" else "mid", link))
            }
            onProgress(90, "Lens selesai · ${lens.second.size} hasil")
        }
    }

    val seen = mutableSetOf<String>()
    val dedup = out.filter { seen.add(it.platform + "|" + it.title) }
        .sortedByDescending { when (it.level) { "high" -> 3; "mid" -> 2; else -> 1 } }

    Pair(dedup, quotaUsed)
}

suspend fun serpSearch(client: OkHttpClient, key: String, query: String): Pair<Boolean, List<Pair<String, String>>> {
    return try {
        val q = URLEncoder.encode(query, "UTF-8")
        val url = "https://serpapi.com/search?engine=google&q=$q&hl=id&gl=id&num=5&api_key=$key"
        val req = Request.Builder().url(url).build()
        client.newCall(req).execute().use { resp ->
            val body = resp.body?.string() ?: return Pair(false, emptyList())
            if (!resp.isSuccessful) return Pair(false, emptyList())
            val json = JSONObject(body)
            if (json.has("error")) return Pair(false, emptyList())
            val arr = json.optJSONArray("organic_results") ?: JSONArray()
            val items = mutableListOf<Pair<String, String>>()
            for (i in 0 until arr.length().coerceAtMost(5)) {
                val item = arr.getJSONObject(i)
                items.add(item.optString("title") to item.optString("link"))
            }
            Pair(true, items)
        }
    } catch (e: Exception) { Pair(false, emptyList()) }
}

suspend fun ddgSearch(client: OkHttpClient, query: String): List<Pair<String, String>> {
    return try {
        val q = URLEncoder.encode(query, "UTF-8")
        val url = "https://html.duckduckgo.com/html/?q=$q"
        val req = Request.Builder().url(url)
            .header("User-Agent", "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 Chrome/120.0.0.0 Mobile Safari/537.36")
            .build()
        client.newCall(req).execute().use { resp ->
            val body = resp.body?.string() ?: return emptyList()
            val titles = Regex("result__a[^>]*>([^<]+)</a>").findAll(body).map { it.groupValues[1].trim() }.take(3).toList()
            val rawLinks = Regex("href=\"(//duckduckgo.com/l/\\?uddg=[^\"]+)\"").findAll(body).map { it.groupValues[1] }.take(3).toList()
            val decodedLinks = rawLinks.map { raw ->
                try {
                    val m = Regex("uddg=([^&]+)").find(raw)
                    if (m != null) URLDecoder.decode(m.groupValues[1], "UTF-8") else "https:$raw"
                } catch (e: Exception) { "https:$raw" }
            }
            titles.mapIndexed { i, t -> t to decodedLinks.getOrElse(i) { "" } }
        }
    } catch (e: Exception) { emptyList() }
}

suspend fun serpLens(ctx: Context, client: OkHttpClient, key: String, uri: Uri): Pair<Boolean, List<Pair<String, String>>> {
    return try {
        val ins = ctx.contentResolver.openInputStream(uri) ?: return Pair(false, emptyList())
        val bytes = ins.readBytes(); ins.close()
        val mime = ctx.contentResolver.getType(uri) ?: "image/jpeg"
        val uploadBody = bytes.toRequestBody(mime.toMediaType())
        val upReq = Request.Builder()
            .url("https://0x0.st")
            .header("User-Agent", "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 Chrome/120.0.0.0 Mobile Safari/537.36")
            .post(uploadBody)
            .build()
        val imageUrl = client.newCall(upReq).execute().use { resp ->
            if (!resp.isSuccessful) return Pair(false, emptyList())
            (resp.body?.string() ?: "").trim()
        }
        if (!imageUrl.startsWith("http")) return Pair(false, emptyList())
        val q = URLEncoder.encode(imageUrl, "UTF-8")
        val url = "https://serpapi.com/search?engine=google_lens&image_url=$q&api_key=$key"
        val req = Request.Builder().url(url).build()
        client.newCall(req).execute().use { resp ->
            val resBody = resp.body?.string() ?: return Pair(false, emptyList())
            if (!resp.isSuccessful) return Pair(false, emptyList())
            val obj = JSONObject(resBody)
            if (obj.has("error")) return Pair(false, emptyList())
            val arr = obj.optJSONArray("visual_matches") ?: JSONArray()
            val items = mutableListOf<Pair<String, String>>()
            for (i in 0 until arr.length().coerceAtMost(15)) {
                val item = arr.getJSONObject(i)
                items.add(item.optString("title") to item.optString("link"))
            }
            Pair(true, items)
        }
    } catch (e: Exception) { Pair(false, emptyList()) }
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
EOF

echo "Project generated."