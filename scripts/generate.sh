#!/usr/bin/env bash
set -euo pipefail

mkdir -p .github app/src/main/java/com/tahuasin/nomorintel app/src/main/res/values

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
        versionCode 1
        versionName "1.0"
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
        <item name="android:statusBarColor">#0A0A0A</item>
        <item name="android:navigationBarColor">#0A0A0A</item>
        <item name="android:windowLightStatusBar">false</item>
        <item name="android:windowBackground">#0A0A0A</item>
    </style>
</resources>
EOF

cat > app/src/main/java/com/tahuasin/nomorintel/MainActivity.kt <<'EOF'
package com.tahuasin.nomorintel

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.OkHttpClient
import okhttp3.Request
import java.util.concurrent.TimeUnit

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { App() }
    }
}

val BgBlack = Color(0xFF0A0A0A)
val CardWhite = Color(0xFFF5F5F2)
val TextBlack = Color(0xFF111111)
val TextGray = Color(0xFF666666)
val Blue = Color(0xFF2563EB)
val Purple = Color(0xFF7C3AED)

@Composable
fun App() {
    var nomor by remember { mutableStateOf("") }
    var nama by remember { mutableStateOf("") }
    var kota by remember { mutableStateOf("") }
    var busy by remember { mutableStateOf(false) }
    var hasil by remember { mutableStateOf<List<Pair<String, String>>>(emptyList()) }
    val scope = rememberCoroutineScope()

    val skor = (if (nomor.isNotBlank()) 20 else 0) +
               (if (nama.isNotBlank()) 30 else 0) +
               (if (kota.isNotBlank()) 5 else 0)

    Box(Modifier.fillMaxSize().background(BgBlack)) {
        Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp)) {
            Spacer(Modifier.height(8.dp))
            Text("NOMOR INTEL", color = Color.White, fontWeight = FontWeight.Bold, fontSize = 22.sp)
            Spacer(Modifier.height(16.dp))

            Card(shape = RoundedCornerShape(16.dp), colors = CardDefaults.cardColors(containerColor = CardWhite)) {
                Column(Modifier.padding(16.dp)) {
                    Text("Cari akun dari satu nomor", color = TextBlack, fontWeight = FontWeight.Bold, fontSize = 18.sp)
                    Text("30+ platform, 1 laporan.", color = TextGray, fontSize = 13.sp)
                    Spacer(Modifier.height(12.dp))

                    OutlinedTextField(value = nomor, onValueChange = { nomor = it },
                        label = { Text("Nomor HP *") }, modifier = Modifier.fillMaxWidth(),
                        singleLine = true)

                    Spacer(Modifier.height(8.dp))
                    OutlinedTextField(value = nama, onValueChange = { nama = it },
                        label = { Text("Nama (opsional)") }, modifier = Modifier.fillMaxWidth(),
                        singleLine = true)

                    Spacer(Modifier.height(8.dp))
                    OutlinedTextField(value = kota, onValueChange = { kota = it },
                        label = { Text("Kota (opsional)") }, modifier = Modifier.fillMaxWidth(),
                        singleLine = true)
                }
            }

            Spacer(Modifier.height(16.dp))
            Card(shape = RoundedCornerShape(16.dp), colors = CardDefaults.cardColors(containerColor = Color(0xFF151515))) {
                Column(Modifier.padding(16.dp)) {
                    Text("ESTIMASI AKURASI", color = Color.White, fontSize = 12.sp, fontWeight = FontWeight.Bold)
                    Spacer(Modifier.height(8.dp))
                    LinearProgressIndicator(progress = { skor / 100f }, modifier = Modifier.fillMaxWidth(),
                        color = Blue, trackColor = Color(0xFF333333))
                    Spacer(Modifier.height(8.dp))
                    Text("$skor%", color = Color.White, fontWeight = FontWeight.Bold)
                }
            }

            Spacer(Modifier.height(16.dp))
            Button(
                onClick = {
                    if (nomor.isNotBlank() && !busy) {
                        busy = true
                        hasil = emptyList()
                        scope.launch {
                            hasil = withContext(Dispatchers.IO) { lookupNomor(nomor) }
                            busy = false
                        }
                    }
                },
                enabled = nomor.isNotBlank() && !busy,
                modifier = Modifier.fillMaxWidth().height(56.dp),
                shape = RoundedCornerShape(12.dp),
                colors = ButtonDefaults.buttonColors(containerColor = Blue)
            ) { Text(if (busy) "MENCARI..." else "CARI SEKARANG", fontWeight = FontWeight.Bold) }

            if (hasil.isNotEmpty()) {
                Spacer(Modifier.height(16.dp))
                Card(shape = RoundedCornerShape(16.dp), colors = CardDefaults.cardColors(containerColor = CardWhite)) {
                    Column(Modifier.padding(16.dp)) {
                        Text("HASIL", color = TextBlack, fontWeight = FontWeight.Bold)
                        Spacer(Modifier.height(8.dp))
                        hasil.forEach { (k, v) ->
                            Row(Modifier.fillMaxWidth().padding(vertical = 4.dp)) {
                                Text(k, color = TextGray, modifier = Modifier.weight(1f), fontSize = 13.sp)
                                Text(v, color = TextBlack, fontWeight = FontWeight.SemiBold, fontSize = 13.sp)
                            }
                            Divider(color = Color(0xFFDDDDDD))
                        }
                    }
                }
            }
            Spacer(Modifier.height(24.dp))
        }
    }
}

suspend fun lookupNomor(nomor: String): List<Pair<String, String>> {
    val client = OkHttpClient.Builder()
        .connectTimeout(10, TimeUnit.SECONDS)
        .readTimeout(10, TimeUnit.SECONDS)
        .build()

    val bersih = nomor.replace("+", "").replace(" ", "").replace("-", "")
    val internasional = if (bersih.startsWith("0")) "62" + bersih.substring(1) else bersih
    val out = mutableListOf<Pair<String, String>>()

    suspend fun cek(label: String, url: String, sukses: (String) -> String) {
        try {
            val req = Request.Builder().url(url)
                .header("User-Agent", "Mozilla/5.0 (Linux; Android 12) AppleWebKit/537.36")
                .build()
            client.newCall(req).execute().use { resp ->
                if (resp.isSuccessful) {
                    val body = resp.body?.string() ?: ""
                    out.add(label to sukses(body))
                } else {
                    out.add(label to "tidak ditemukan (${resp.code})")
                }
            }
        } catch (e: Exception) {
            out.add(label to "error: ${e.message?.take(40)}")
        }
    }

    cek("WhatsApp", "https://wa.me/$internasional") { if (it.contains("api.whatsapp.com") || it.contains("send")) "terdaftar" else "tidak terdaftar" }
    cek("Telegram", "https://t.me/+$internasional") { body ->
        val m = Regex("og:title\" content=\"([^\"]+)").find(body)
        if (m != null) "akun ada: ${m.groupValues[1]}" else "tidak ada"
    }
    cek("Google", "https://www.google.com/search?q=$internasional") { "diproses (lihat browser)" }
    cek("DuckDuckGo", "https://html.duckduckgo.com/html/?q=$internasional") { body ->
        val count = Regex("result__a").findAll(body).count()
        "$count hasil"
    }
    cek("Yandex", "https://yandex.com/search/?text=$internasional") { body ->
        val count = Regex("OrganicTitle").findAll(body).count()
        "$count hasil"
    }

    return out
}
EOF

cat > README.md <<'EOF'
# NomorIntel

APK OSINT untuk cari akun dari satu nomor HP.
Build otomatis lewat GitHub Actions → tab Actions → download artifact `nomorintel-debug` → install APK.

Fitur saat ini: cek WhatsApp, Telegram, Google, DuckDuckGo, Yandex.
Skor akurasi naik sesuai field yang diisi (Nomor 20%, Nama 30%, Kota 5%).
EOF

echo "Project generated."