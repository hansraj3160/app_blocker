package com.example.pubg_block

import android.accessibilityservice.AccessibilityService
import android.content.Intent
import android.view.accessibility.AccessibilityEvent
import android.util.Log

class MyAccessibilityService : AccessibilityService() {

    // Block list
    private val blockedPackages = setOf(
        // "com.snapchat.android",
        "com.tencent.ig",
        "com.pubg.krmobile",
        "com.vng.pubgmobile"
    )

    // Redirect target
    private val redirectPackage = "com.whatsapp"   // Change if needed

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event?.eventType != AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) return

        val pkgName = event.packageName?.toString() ?: return

        if (blockedPackages.contains(pkgName)) {

            Log.d("BLOCKER", "Blocked App Opened: $pkgName")

            // 🚫 DO NOT KILL APP → Android blocks kill permission
            // We simply override screen.

            // 1️⃣ TRY REDIRECT FIRST
            val launchIntent = packageManager.getLaunchIntentForPackage(redirectPackage)

            if (launchIntent != null) {
                launchIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                startActivity(launchIntent)
                return
            }

            // 2️⃣ IF REDIRECT APP NOT INSTALLED → SHOW BLOCK SCREEN
            val blockIntent = Intent(this, BlockActivity::class.java)
            blockIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            startActivity(blockIntent)
        }
    }

    override fun onInterrupt() {}
}
