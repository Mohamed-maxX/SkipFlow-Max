# SkipFlow Max Release R8 / ProGuard Rules

# App & Manifest entry points
-keep class com.max.skipflow.SkipFlowApplication { *; }
-keep class com.max.skipflow.MainActivity { *; }
-keep class com.max.skipflow.engine.SkipFlowAccessibilityService { *; }
-keep class com.max.skipflow.engine.SkipFlowTileService { *; }
-keep class com.max.skipflow.engine.SnoozeActionReceiver { *; }
-keep class com.max.skipflow.workers.RulesSyncWorker {
    public <init>(android.content.Context, androidx.work.WorkerParameters);
}

# Shizuku UserService (instantiated via reflection in Shizuku server) & AIDL Binder
-keep class com.max.skipflow.shizuku.ShizukuTapUserService { *; }
-keep interface com.max.skipflow.IShizukuTapService { *; }
-keep class com.max.skipflow.IShizukuTapService$Stub { *; }
-keep class com.max.skipflow.IShizukuTapService$Stub$* { *; }
-keep class rikka.shizuku.** { *; }
-keep class moe.shizuku.** { *; }

# OpenCV 4.9.0 native JNI bindings
-keep class org.opencv.** { *; }
-dontwarn org.opencv.**

# Tesseract4Android & Leptonica native JNI bindings
-keep class com.googlecode.tesseract.** { *; }
-keep class com.googlecode.leptonica.** { *; }
-dontwarn com.googlecode.tesseract.**
-dontwarn com.googlecode.leptonica.**

# OkHttp / JVM optional crypto warnings on Android
-dontwarn okhttp3.**
-dontwarn okio.**
-dontwarn org.conscrypt.**
-dontwarn org.bouncycastle.**
-dontwarn org.openjsse.**
