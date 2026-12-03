# App-specific R8 rules. Flutter's Gradle plugin already adds the rules the
# Flutter embedding needs; plugins ship their own consumer rules.

# Strip verbose/debug/info logging from Java/Kotlin code in release builds.
-assumenosideeffects class android.util.Log {
    public static int v(...);
    public static int d(...);
    public static int i(...);
}
