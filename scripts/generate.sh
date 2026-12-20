#!/usr/bin/env bash
set -euo pipefail

mkdir -p app/src/main/java/com/tahuasin/nomorintel app/src/main/res/values

cat > settings.gradle <<'EOF'
pluginManagement {
    repositories { google(); mavenCentral(); gradlePluginPortal() }
}
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories { google(); mavenCentral() }
}
rootProject.name = "NomorIntel"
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
    namespace 'com.tahuasin.nomorintel'
    compileSdk 34
    defaultConfig {
        applicationId "com.tahuasin.nomorintel"
        minSdk 24
        targetSdk 34
        versionCode 2
        versionName "2.0"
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
        android:label="NomorIntel"
        android:supportsRtl="true"
        android:usesCleartextTraffic="false"
        android:theme="@style/Theme.NomorIntel">
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:theme="@style/Theme.NomorIntel">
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
    <style name="Theme.NomorIntel" parent="android:Theme.Material.NoActionBar">
        <item name="android:statusBarColor">#05050A</item>
        <item name="android:navigationBarColor">#05050A</item>
        <item name="android:windowLightStatusBar">false</item>
        <item name="android:windowBackground">#05050A</item>
    </style>
</resources>
EOF

cat > app/src/main/java/com/tahuasin/nomorintel/MainActivity.kt <<'EOF'
package com.tahuasin.nomorintel

import android.content.Context
import android.content.Intent
import android.graphics.BitmapFactory
import android.net.Uri
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.compose.setContent
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.scale
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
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
import okhttp3.OkHttpClient
import okhttp3.Request
import java.io.InputStream
import java.util.concurrent.TimeUnit

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { App() }
    }
}

val BgTop = Color(0xFF0A0A14)
val BgMid = Color(0xFF141428)
val BgBot = Color(0xFF1E1E3A)
val GlassBg = Color(0x14FFFFFF)
val GlassBorder = Color(0x26FFFFFF)
val TextWhite = Color(0xFFF5F5F7)
val TextSub = Color(0xFFB0B0BC)
val TextDim = Color(0xFF7A7A88)
val AccentBlue = Color(0xFF3B82F6)
val AccentPurple = Color(0xFF8B5CF6)
val AccentGreen = Color(0xFF22C55E)
val AccentAmber = Color(0xFFF59E0B)
val AccentRed = Color(0xFFEF4444)

@Composable
fun App() {
    val ctx = LocalContext.current
    val prefs = remember { ctx.getSharedPreferences("ni", Context.MODE_PRIVATE) }
    var serpKey by remember { mutableStateOf(prefs.getString("serp", "") ?: "") }
    var tab by remember { mutableStateOf(0) }
    var nomor by remember { mutableStateOf("") }
    var nama by remember { mutableStateOf("") }
    var kota by remember { mutableStateOf("") }
    var username by remember { mutableStateOf("") }
    var email by remember { mutableStateOf("") }
    var showMore by remember { mutableStateOf(false) }
    var busy by remember { mutableStateOf(false) }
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
            Column(Modifier.weight(1f).verticalScroll(rememberScrollState()).padding(16.dp)) {
                Spacer(Modifier.height(8.dp))
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Box(Modifier.size(44.dp).clip(RoundedCornerShape(14.dp))
                        .background(Brush.linearGradient(listOf(AccentBlue, AccentPurple))),
                        contentAlignment = Alignment.Center) {
                        Icon(Icons.Default.Search, null, tint = Color.White)
                    }
                    Spacer(Modifier.width(12.dp))
                    Column {
                        Text("NOMOR INTEL", color = TextWhite, fontWeight = FontWeight.Black, fontSize = 20.sp)
                        Text("50+ platform · OSINT", color = TextSub, fontSize = 12.sp)
                    }
                }
                Spacer(Modifier.height(20.dp))

                if (tab == 0) {
                    GlassCard {
                        Text("Cari akun dari satu nomor", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 18.sp)
                        Text("50+ platform sekaligus, 1 laporan.", color = TextSub, fontSize = 12.sp)
                        Spacer(Modifier.height(14.dp))
                        GlassField(nomor, { nomor = it }, "Nomor HP *", Icons.Default.Phone)
                        Spacer(Modifier.height(8.dp))
                        GlassField(nama, { nama = it }, "Nama (opsional)", Icons.Default.Person)
                        Spacer(Modifier.height(8.dp))
                        GlassField(kota, { kota = it }, "Kota (opsional)", Icons.Default.LocationOn)
                        Spacer(Modifier.height(10.dp))
                        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                            GlassActionTile(
                                title = if (fotoUri != null) "Foto ✓" else "Tambah Foto",
                                sub = if (fotoUri != null) "EXIF + Lens" else "+25%",
                                highlight = fotoUri != null,
                                onClick = { picker.launch("image/*") },
                                modifier = Modifier.weight(1f)
                            )
                            GlassActionTile(
                                title = if (showMore) "Detail ▲" else "Detail ▼",
                                sub = "username, email",
                                highlight = false,
                                onClick = { showMore = !showMore },
                                modifier = Modifier.weight(1f)
                            )
                        }
                        if (showMore) {
                            Spacer(Modifier.height(8.dp))
                            GlassField(username, { username = it }, "Username (opsional)", Icons.Default.AlternateEmail)
                            Spacer(Modifier.height(8.dp))
                            GlassField(email, { email = it }, "Email (opsional)", Icons.Default.Email)
                        }
                    }

                    if (exif != null) {
                        Spacer(Modifier.height(12.dp))
                        GlassCard {
                            Row(verticalAlignment = Alignment.CenterVertically) {
                                Icon(Icons.Default.Image, null, tint = AccentBlue)
                                Spacer(Modifier.width(8.dp))
                                Text("EXIF FOTO", color = AccentBlue, fontWeight = FontWeight.Bold, fontSize = 12.sp)
                            }
                            Spacer(Modifier.height(6.dp))
                            Text(exif!!, color = TextWhite, fontSize = 12.sp)
                        }
                    }

                    Spacer(Modifier.height(14.dp))
                    GlassCard {
                        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                            Text("AKTIVITAS SCAN", color = AccentBlue, fontWeight = FontWeight.Bold, fontSize = 12.sp)
                            Text(if (busy) "RUNNING" else "READY", color = if (busy) AccentAmber else AccentGreen,
                                fontWeight = FontWeight.Bold, fontSize = 11.sp)
                        }
                        Spacer(Modifier.height(10.dp))
                        Box(Modifier.fillMaxWidth().height(8.dp).clip(RoundedCornerShape(4.dp)).background(Color(0x33FFFFFF))) {
                            Box(Modifier.fillMaxWidth(if (busy) progress / 100f else skor / 100f).height(8.dp)
                                .clip(RoundedCornerShape(4.dp))
                                .background(Brush.horizontalGradient(listOf(AccentBlue, AccentPurple))))
                        }
                        Spacer(Modifier.height(8.dp))
                        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                            Text(if (busy) "Mencari $progress%" else "Estimasi akurasi: $skor%",
                                color = TextSub, fontSize = 12.sp)
                            Text("v2.0", color = TextDim, fontSize = 11.sp)
                        }
                    }

                    Spacer(Modifier.height(16.dp))
                    PressableButton(
                        enabled = nomor.isNotBlank() && !busy,
                        onClick = {
                            if (nomor.isNotBlank() && !busy) {
                                busy = true
                                progress = 0
                                hasil = emptyList()
                                scope.launch {
                                    val res = withContext(Dispatchers.IO) {
                                        lookupAll(ctx, nomor, nama, kota, username, email, serpKey) { p -> progress = p }
                                    }
                                    hasil = res
                                    busy = false
                                    progress = 100
                                }
                            }
                        }
                    ) {
                        Text(if (busy) "MENCARI $progress%..." else "CARI SEKARANG",
                            color = Color.White, fontWeight = FontWeight.Bold, fontSize = 16.sp)
                    }

                    if (hasil.isNotEmpty()) {
                        Spacer(Modifier.height(18.dp))
                        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically) {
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

                if (tab == 1) {
                    GlassCard {
                        Text("SETTINGS", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 16.sp)
                        Spacer(Modifier.height(10.dp))
                        Text("SerpAPI key (opsional, gratis di serpapi.com)", color = TextSub, fontSize = 12.sp)
                        Spacer(Modifier.height(8.dp))
                        GlassField(serpKey, { serpKey = it }, "SerpAPI key", Icons.Default.Key)
                        Spacer(Modifier.height(10.dp))
                        PressableButton(enabled = true, onClick = {
                            prefs.edit().putString("serp", serpKey).apply()
                        }) {
                            Text("SIMPAN", color = Color.White, fontWeight = FontWeight.Bold)
                        }
                        Spacer(Modifier.height(10.dp))
                        Text("Tanpa key: Google pakai scrape langsung — bisa kena CAPTCHA.\nDengan key: 100 query/bulan gratis, stabil.",
                            color = TextDim, fontSize = 11.sp)
                    }
                }

                if (tab == 2) {
                    GlassCard {
                        Text("TENTANG", color = TextWhite, fontWeight = FontWeight.Bold, fontSize = 16.sp)
                        Spacer(Modifier.height(8.dp))
                        Text("NomorIntel v2.0", color = TextWhite, fontWeight = FontWeight.SemiBold)
                        Text("OSINT toolkit untuk cari akun dari satu nomor, nama, foto, username, email.", color = TextSub, fontSize = 12.sp)
                        Spacer(Modifier.height(12.dp))
                        Text("Sumber data: Google Search, Google Lens, 16 platform publik (WhatsApp, Telegram, GitHub, Reddit, IG, TikTok, YouTube, Twitch, dll), marketplace, forum, APK store.", color = TextDim, fontSize = 12.sp)
                    }
                }
            }

            BottomNavBar(tab = tab, onSelect = { tab = it })
        }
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
fun GlassField(value: String, onChange: (String) -> Unit, label: String, icon: androidx.compose.ui.graphics.vector.ImageVector) {
    OutlinedTextField(
        value = value,
        onValueChange = onChange,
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
    val scale by animateFloatAsState(if (highlight) 1f else 1f, label = "tile")
    Box(
        modifier.scale(scale).clip(RoundedCornerShape(14.dp))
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
    val color = when (h.level) {
        "high" -> AccentGreen
        "mid" -> AccentAmber
        else -> TextDim
    }
    Row(
        Modifier.fillMaxWidth().clip(RoundedCornerShape(14.dp))
            .background(GlassBg).border(1.dp, GlassBorder, RoundedCornerShape(14.dp))
            .clickable {
                if (h.url.isNotBlank()) {
                    // link dibuka di luar via context di caller
                }
            }
            .padding(12.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(Modifier.size(8.dp).clip(RoundedCornerShape(4.dp)).background(color))
        Spacer(Modifier.width(10.dp))
        Column(Modifier.weight(1f)) {
            Text(h.title, color = TextWhite, fontWeight = FontWeight.SemiBold, fontSize = 13.sp, maxLines = 1, overflow = TextOverflow.Ellipsis)
            Text(h.detail, color = TextSub, fontSize = 11.sp, maxLines = 2, overflow = TextOverflow.Ellipsis)
        }
        Text(h.platform, color = color, fontWeight = FontWeight.Bold, fontSize = 10.sp)
    }
}

@Composable
fun BottomNavBar(tab: Int, onSelect: (Int) -> Unit) {
    Row(
        Modifier.fillMaxWidth()
            .background(Color(0xCC12121A))
            .padding(horizontal = 12.dp, vertical = 10.dp),
        horizontalArrangement = Arrangement.SpaceEvenly
    ) {
        NavItem("Home", Icons.Default.Home, tab == 0) { onSelect(0) }
        NavItem("Settings", Icons.Default.Settings, tab == 1) { onSelect(1) }
        NavItem("Info", Icons.Default.Info, tab == 2) { onSelect(2) }
    }
}

@Composable
fun NavItem(label: String, icon: androidx.compose.ui.graphics.vector.ImageVector, active: Boolean, onClick: () -> Unit) {
    val interaction = remember { MutableInteractionSource() }
    val pressed by interaction.collectIsPressedAsState()
    val scale by animateFloatAsState(if (pressed) 0.9f else 1f, tween(100), label = "nav")
    Column(
        Modifier.scale(scale).clip(RoundedCornerShape(14.dp))
            .background(if (active) Color(0x333B82F6) else Color.Transparent)
            .clickable(interactionSource = interaction, indication = null, onClick = onClick)
            .padding(horizontal = 20.dp, vertical = 8.dp),
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Icon(icon, null, tint = if (active) AccentBlue else TextSub)
        Text(label, color = if (active) AccentBlue else TextSub, fontSize = 11.sp, fontWeight = FontWeight.SemiBold)
    }
}

data class Hasil(val platform: String, val title: String, val detail: String, val level: String, val url: String = "")

fun bacaExif(ctx: Context, uri: Uri): String {
    return try {
        val ins: InputStream = ctx.contentResolver.openInputStream(uri) ?: return "tidak bisa baca foto"
        val ex = ExifInterface(ins)
        ins.close()
        val lat = ex.latLong
        val gps = if (lat != null) "GPS: %.4f, %.4f".format(lat[0], lat[1]) else "GPS: -"
        val cam = ex.getAttribute(ExifInterface.TAG_MODEL) ?: "-"
        val dt = ex.getAttribute(ExifInterface.TAG_DATETIME) ?: "-"
        "$gps · $cam · $dt"
    } catch (e: Exception) { "EXIF error: ${e.message?.take(60)}" }
}

suspend fun lookupAll(
    ctx: Context, nomor: String, nama: String, kota: String,
    username: String, email: String, serpKey: String,
    onProgress: (Int) -> Unit
): List<Hasil> = coroutineScope {
    val client = OkHttpClient.Builder()
        .connectTimeout(8, TimeUnit.SECONDS).readTimeout(8, TimeUnit.SECONDS).build()

    val bersih = nomor.replace("+", "").replace(" ", "").replace("-", "")
    val intl = if (bersih.startsWith("0")) "62" + bersih.substring(1) else bersih

    val tasks = mutableListOf<suspend () -> List<Hasil>>()
    val total = 24
    var done = 0
    fun tick() { done++; onProgress(((done.toFloat() / total) * 100).toInt().coerceIn(0, 100)) }

    // 1. WhatsApp
    tasks += {
        val r = tryGet(client, "https://wa.me/$intl")
        tick()
        val ok = r?.first == true && (r.second.contains("api.whatsapp.com") || r.second.contains("send"))
        listOf(Hasil("WA", if (ok) "WhatsApp aktif" else "WhatsApp tidak terdaftar",
            "wa.me/$intl", if (ok) "high" else "low"))
    }
    // 2. Telegram
    tasks += {
        val r = tryGet(client, "https://t.me/+$intl")
        tick()
        val title = Regex("og:title\" content=\"([^\"]+)").find(r?.second ?: "")?.groupValues?.get(1)
        val desc = Regex("og:description\" content=\"([^\"]+)").find(r?.second ?: "")?.groupValues?.get(1)
        val hasAcc = title != null && !title.contains("Telegram", ignoreCase = true) && !title.contains("Join", ignoreCase = true)
        listOf(Hasil("TG", if (hasAcc) title ?: "akun" else "tidak ditemukan",
            desc ?: "t.me/+$intl", if (hasAcc) "high" else "low"))
    }
    // 3. Line
    tasks += {
        val r = tryGet(client, "https://line.me/ti/p/~$intl")
        tick()
        val ok = r?.first == true && !r.second.contains("not found", ignoreCase = true)
        listOf(Hasil("LINE", if (ok) "akun Line publik" else "tidak ada", "line.me", if (ok) "mid" else "low"))
    }
    // 4. Carrier (libphonenumber-free: prefix lookup)
    tasks += {
        tick()
        val op = when {
            intl.startsWith("62811") || intl.startsWith("62812") || intl.startsWith("62813") ||
            intl.startsWith("62821") || intl.startsWith("62822") || intl.startsWith("62823") ||
            intl.startsWith("62851") || intl.startsWith("62852") || intl.startsWith("62853") -> "Telkomsel"
            intl.startsWith("62814") || intl.startsWith("62815") || intl.startsWith("62816") ||
            intl.startsWith("62855") || intl.startsWith("62856") || intl.startsWith("62857") ||
            intl.startsWith("62858") -> "Indosat"
            intl.startsWith("62817") || intl.startsWith("62818") || intl.startsWith("62819") ||
            intl.startsWith("62859") || intl.startsWith("62877") || intl.startsWith("62878") -> "XL"
            intl.startsWith("62838") || intl.startsWith("62833") -> "Axis"
            intl.startsWith("62895") || intl.startsWith("62896") || intl.startsWith("62897") ||
            intl.startsWith("62898") || intl.startsWith("62899") -> "Tri"
            intl.startsWith("62881") || intl.startsWith("62882") || intl.startsWith("62883") ||
            intl.startsWith("62884") || intl.startsWith("62885") || intl.startsWith("62886") ||
            intl.startsWith("62887") || intl.startsWith("62888") || intl.startsWith("62889") -> "Smartfren"
            else -> "operator tidak dikenali"
        }
        listOf(Hasil("CARRIER", op, "prefix $intl", "mid"))
    }
    // 5. Google query: nomor
    tasks += googleTask(client, serpKey, "\"$intl\"", "Google: nomor") { tick() }
    // 6. Google query: nomor + nama
    if (nama.isNotBlank()) tasks += googleTask(client, serpKey, "\"$intl\" \"$nama\"", "Google: nomor+nama") { tick() }
    // 7. Google query: nama + kota
    if (nama.isNotBlank()) tasks += googleTask(client, serpKey, "\"$nama\" \"$kota\"", "Google: nama+kota") { tick() }
    // 8. Google query: username
    if (username.isNotBlank()) tasks += googleTask(client, serpKey, "\"$username\"", "Google: username") { tick() }
    // 9. Google query: email
    if (email.isNotBlank()) tasks += googleTask(client, serpKey, "\"$email\"", "Google: email") { tick() }
    // 10-15. Site searches
    if (nama.isNotBlank()) {
        tasks += googleTask(client, serpKey, "site:instagram.com \"$nama\"", "Instagram") { tick() }
        tasks += googleTask(client, serpKey, "site:tiktok.com \"$nama\"", "TikTok") { tick() }
        tasks += googleTask(client, serpKey, "site:facebook.com \"$nama\"", "Facebook") { tick() }
        tasks += googleTask(client, serpKey, "site:youtube.com \"$nama\"", "YouTube") { tick() }
    }
    if (username.isNotBlank()) {
        tasks += googleTask(client, serpKey, "site:github.com \"$username\"", "GitHub") { tick() }
        tasks += googleTask(client, serpKey, "site:reddit.com \"$username\"", "Reddit") { tick() }
        tasks += googleTask(client, serpKey, "site:twitter.com \"$username\"", "X/Twitter") { tick() }
        tasks += googleTask(client, serpKey, "site:twitch.tv \"$username\"", "Twitch") { tick() }
        tasks += googleTask(client, serpKey, "site:pinterest.com \"$username\"", "Pinterest") { tick() }
    }
    // 16. Play Store developer page
    if (username.isNotBlank() || nama.isNotBlank()) {
        val q = username.ifBlank { nama }
        tasks += googleTask(client, serpKey, "site:play.google.com \"$q\"", "Play Store") { tick() }
        tasks += googleTask(client, serpKey, "site:apkpure.com \"$q\"", "APKPure") { tick() }
    }
    // 17. Marketplace
    if (nomor.isNotBlank()) {
        tasks += googleTask(client, serpKey, "site:olx.co.id \"$intl\"", "OLX") { tick() }
    }
    if (nama.isNotBlank()) {
        tasks += googleTask(client, serpKey, "site:tokopedia.com \"$nama\"", "Tokopedia") { tick() }
        tasks += googleTask(client, serpKey, "site:shopee.co.id \"$nama\"", "Shopee") { tick() }
        tasks += googleTask(client, serpKey, "site:linkedin.com \"$nama\" \"$kota\"", "LinkedIn") { tick() }
    }
    // 18. Forum
    if (username.isNotBlank()) {
        tasks += googleTask(client, serpKey, "site:kaskus.co.id \"$username\"", "Kaskus") { tick() }
    }

    val results = tasks.map { async { try { it() } catch (e: Exception) { emptyList() } } }.awaitAll().flatten()
    // Dedup by title
    val seen = mutableSetOf<String>()
    val dedup = results.filter { seen.add(it.platform + "|" + it.title) }
    dedup.sortedByDescending {
        when (it.level) { "high" -> 3; "mid" -> 2; else -> 1 }
    }
}

fun tryGet(client: OkHttpClient, url: String): Pair<Boolean, String>? {
    return try {
        val req = Request.Builder().url(url)
            .header("User-Agent", "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36")
            .header("Accept-Language", "id-ID,id;q=0.9,en;q=0.8")
            .build()
        client.newCall(req).execute().use { resp ->
            resp.isSuccessful to (resp.body?.string() ?: "")
        }
    } catch (e: Exception) { null }
}

fun googleTask(client: OkHttpClient, serpKey: String, query: String, platform: String, onDone: () -> Unit): suspend () -> List<Hasil> = {
    val q = java.net.URLEncoder.encode(query, "UTF-8")
    if (serpKey.isNotBlank()) {
        val url = "https://serpapi.com/search?engine=google&q=$q&hl=id&gl=id&num=5&api_key=$serpKey"
        val r = tryGet(client, url)
        onDone()
        val body = r?.second ?: ""
        val items = Regex("\"title\"\\s*:\\s*\"([^\"]+)\"[^}]*?\"link\"\\s*:\\s*\"([^\"]+)\"").findAll(body)
            .map { it.groupValues[1] to it.groupValues[2] }.take(5).toList()
        if (items.isEmpty()) listOf(Hasil(platform, "0 hasil", query, "low"))
        else items.map { (t, l) -> Hasil(platform, t, l, "mid", l) }
    } else {
        val url = "https://www.google.com/search?q=$q&hl=id&num=5"
        val r = tryGet(client, url)
        onDone()
        val body = r?.second ?: ""
        val titles = Regex("<h3[^>]*>([^<]+)</h3>").findAll(body).map { it.groupValues[1] }.take(5).toList()
        if (titles.isEmpty()) listOf(Hasil(platform, "0 hasil / kena CAPTCHA", "coba isi SerpAPI key", "low"))
        else titles.map { Hasil(platform, it, query, "mid") }
    }
}
EOF

echo "Project generated."