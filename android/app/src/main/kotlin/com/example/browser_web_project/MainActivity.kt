package com.thienanstudio.web_browser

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
            when (call.method) {
                "changeIcon" -> {
                    val alias = call.argument<String>("alias")
                    if (alias != null) {
                        changeAppIcon(alias)
                        result.success(null)
                    } else {
                        result.error("INVALID_ARGUMENT", "Alias is null", null)
                    }
                }
                "getCurrentIcon" -> {
                    result.success(resolveCurrentIconAlias())
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun changeAppIcon(alias: String) {
        val packageManager = packageManager
        val packageName = packageName
        val mainComponent = ComponentName(packageName, "$packageName.MainActivity")

        // Danh sách tất cả các alias
        val aliases = listOf(
            "IconDefault",
            "IconDarkPurple",
            "IconEmeraldGreen",
            "IconEmeraldPink",
            "IconGreen",
            "IconLightBlue",
            "IconLightGreen",
            "IconOrange",
            "IconPink",
            "IconPurple",
            "IconPurplePink",
            "IconRed",
            "IconYellow"
        )

        // Tắt hết alias trước
        aliases.forEach { aliasName ->
            val componentName = ComponentName(packageName, "$packageName.$aliasName")
            packageManager.setComponentEnabledSetting(
                componentName,
                PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                PackageManager.DONT_KILL_APP
            )
        }

        if (alias == "IconDefault") {
            // Dùng MainActivity làm launcher, alias tắt hết
            packageManager.setComponentEnabledSetting(
                mainComponent,
                PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
                PackageManager.DONT_KILL_APP
            )
        } else {
            // Tắt MainActivity icon để tránh trùng, bật alias được chọn
            packageManager.setComponentEnabledSetting(
                mainComponent,
                PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                PackageManager.DONT_KILL_APP
            )

            val targetComponent = ComponentName(packageName, "$packageName.$alias")
            packageManager.setComponentEnabledSetting(
                targetComponent,
                PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
                PackageManager.DONT_KILL_APP
            )
        }
    }

    private fun resolveCurrentIconAlias(): String {
        val packageManager = packageManager
        val packageName = packageName
        val mainComponent = ComponentName(packageName, "$packageName.MainActivity")

        if (isComponentEnabled(packageManager, mainComponent, defaultEnabled = true)) {
            return "IconDefault"
        }

        val aliases = listOf(
            "IconDarkPurple",
            "IconEmeraldGreen",
            "IconEmeraldPink",
            "IconGreen",
            "IconLightBlue",
            "IconLightGreen",
            "IconOrange",
            "IconPink",
            "IconPurple",
            "IconPurplePink",
            "IconRed",
            "IconYellow"
        )

        aliases.forEach { aliasName ->
            val componentName = ComponentName(packageName, "$packageName.$aliasName")
            if (isComponentEnabled(packageManager, componentName, defaultEnabled = false)) {
                return aliasName
            }
        }

        return "IconDefault"
    }

    private fun isComponentEnabled(
        packageManager: PackageManager,
        componentName: ComponentName,
        defaultEnabled: Boolean
    ): Boolean {
        return when (packageManager.getComponentEnabledSetting(componentName)) {
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED -> true
            PackageManager.COMPONENT_ENABLED_STATE_DISABLED -> false
            else -> {
                try {
                    packageManager.getActivityInfo(componentName, 0).isEnabled
                } catch (_: Exception) {
                    defaultEnabled
                }
            }
        }
    }
}