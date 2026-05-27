# Flutter
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Keep model classes
-keep class com.netlink.isp_app.** { *; }

# Prevent stripping of biometric classes
-keep class androidx.biometric.** { *; }

# HTTP
-dontwarn okhttp3.**
-dontwarn okio.**
-keep class okhttp3.** { *; }
-keep interface okhttp3.** { *; }

# Shared preferences
-keep class androidx.datastore.** { *; }
