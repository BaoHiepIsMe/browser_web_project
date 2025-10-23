package com.example.browser_web_project

import android.content.ComponentName
import android.content.pm.PackageManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "app_icon_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "changeIcon") {
                val alias = call.argument<String>("alias")
                if (alias != null) {
                    changeAppIcon(alias)
                    result.success(null)
                } else {
                    result.error("INVALID_ARGUMENT", "Alias is null", null)
                }
            } else {
                result.notImplemented()
            }
        }
    }

    private fun changeAppIcon(alias: String) {
        val packageManager = packageManager
        val packageName = packageName
        
        // Danh sách tất cả các alias
        val aliases = listOf(
            "IconDefault", "IconBlue", "IconGreenBlue", "IconGreen",
            "IconGrey", "IconPinkPurple", "IconRed", "IconYellowGreen", "IconYellowWhite"
        )
        
        // Disable tất cả aliases trước
        aliases.forEach { aliasName ->
            val componentName = ComponentName(packageName, "$packageName.$aliasName")
            packageManager.setComponentEnabledSetting(
                componentName,
                PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                PackageManager.DONT_KILL_APP
            )
        }
        
        // Enable alias được chọn
        val targetComponent = ComponentName(packageName, "$packageName.$alias")
        packageManager.setComponentEnabledSetting(
            targetComponent,
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
            PackageManager.DONT_KILL_APP
        )
    }
}