package com.example.pubg_block

import android.app.Activity
import android.os.Bundle
import android.view.WindowManager

class BlockActivity : Activity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        setContentView(R.layout.activity_block)

        // Screen hamesha ON rahe + lock screen ke upar dikhe (optional)
        window.addFlags(
            WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON or
            WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
            WindowManager.LayoutParams.FLAG_DISMISS_KEYGUARD
        )

        // Touch outside se band na ho
        setFinishOnTouchOutside(false)
    }

    override fun onBackPressed() {
        // BACK button disabled
    }
}
