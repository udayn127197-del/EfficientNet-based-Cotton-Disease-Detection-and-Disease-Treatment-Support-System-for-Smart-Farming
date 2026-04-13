# Flutter-specific ProGuard rules
-keep class io.flutter.** { *; }
-keep class com.google.android.material.** { *; }

# Keep Flutter embedding
-keep class io.flutter.embedding.** { *; }

# Keep classes referenced via reflection
-keepclasseswithmembernames class * {
    native <methods>;
}

# Keep enums
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# Preserve line numbers for debugging
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# Preserve exceptions
-keepattributes *Annotation*,Signature,Exception

# Keep all Flutter plugins
-keep class **.flutter** { *; }

# Keep the application class and all its children
-keep public class * extends android.app.Activity
-keep public class * extends android.app.Service
-keep public class * extends android.content.BroadcastReceiver
-keep public class * extends android.content.ContentProvider

# Suppress warnings (optional)
-dontwarn android.os.**
-dontwarn com.google.android.**
-dontwarn androidx.**
