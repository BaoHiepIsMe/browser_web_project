package com.example.browser_web_project

import android.content.ComponentName
import android.content.pm.PackageManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "app_icon_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "changeIcon" -> {
                        val alias = call.argument<String>("alias")
                        if (alias.isNullOrBlank()) {
                            result.error("INVALID", "alias null", null)
                        } else {
                            changeIcon(alias)
                            result.success(null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun changeIcon(aliasShort: String) {
        val pm = applicationContext.packageManager
        val full = listOf(
            "com.example.browser_web_project.IconDefault",
            "com.example.browser_web_project.IconGrey",
            "com.example.browser_web_project.IconBlue",
            "com.example.browser_web_project.IconGreen",
            "com.example.browser_web_project.IconGreenBlue",
            "com.example.browser_web_project.IconPinkPurple",
            "com.example.browser_web_project.IconRed",
            "com.example.browser_web_project.IconYellowGreen",
            "com.example.browser_web_project.IconYellowWhite"
        )
        val targetFull = "com.example.browser_web_project.$aliasShort"
        full.forEach { comp ->
            pm.setComponentEnabledSetting(
                ComponentName(applicationContext, comp),
                if (comp == targetFull)
                    PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                else
                    PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                PackageManager.DONT_KILL_APP
            )
        }
    }
}