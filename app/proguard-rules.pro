# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# Keep hidden API classes used via reflection
-keep class android.telephony.TelephonyFrameworkInitializer { *; }
-keep class android.os.TelephonyServiceManager { *; }
-keep class android.os.TelephonyServiceManager$ServiceRegisterer { *; }
-keep class com.android.internal.telephony.ICarrierConfigLoader { *; }
-keep class android.app.IActivityManager { *; }
-keep class android.app.IUiAutomationConnection { *; }
-keep class android.app.UiAutomationConnection { *; }
-keep class android.app.IInstrumentationWatcher { *; }
-keep class android.os.ServiceManager { *; }
-keep class android.telephony.SubscriptionManager { *; }

# Keep our instrumentation class
-keep class com.github.nrfr.manager.PrivilegedCarrierConfigInstrumentation { *; }

# Keep CarrierConfigManager methods
-keep class android.telephony.CarrierConfigManager {
    public *** overrideConfig(...);
    public *** getConfigForSubId(...);
}

# Keep TelephonyManager methods
-keep class android.telephony.TelephonyManager {
    public *** getNetworkOperatorName(...);
}
