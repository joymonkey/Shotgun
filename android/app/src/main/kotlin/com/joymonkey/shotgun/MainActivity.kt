package com.joymonkey.shotgun

import android.content.Context
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val wakelockChannel = "com.joymonkey.shotgun/wakelock"
    private val lifecycleChannel = "com.joymonkey.shotgun/app_lifecycle"

    override fun provideFlutterEngine(context: Context): FlutterEngine {
        val cache = FlutterEngineCache.getInstance()
        cache.get(CACHED_ENGINE_ID)?.let { return it }

        val engine = FlutterEngine(context.applicationContext, flutterShellArgs.toArray())
        engine.dartExecutor.executeDartEntrypoint(
            DartExecutor.DartEntrypoint.createDefault()
        )
        cache.put(CACHED_ENGINE_ID, engine)
        return engine
    }

    override fun shouldDestroyEngineWithHost(): Boolean = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        activeActivity = this

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, wakelockChannel)
            .setMethodCallHandler { call, result ->
                if (call.method == "setEnabled") {
                    val enabled = call.argument<Boolean>("enabled") ?: false
                    val activity = activeActivity
                    if (activity != null) {
                        activity.runOnUiThread {
                            if (enabled) {
                                activity.window.addFlags(
                                    WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                                )
                            } else {
                                activity.window.clearFlags(
                                    WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                                )
                            }
                        }
                    }
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, lifecycleChannel)
            .setMethodCallHandler { call, result ->
                if (call.method == "moveToBackground") {
                    val moved = activeActivity?.moveTaskToBack(true) ?: false
                    result.success(moved)
                } else {
                    result.notImplemented()
                }
            }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        super.cleanUpFlutterEngine(flutterEngine)
        if (activeActivity === this) {
            activeActivity = null
            MethodChannel(flutterEngine.dartExecutor.binaryMessenger, wakelockChannel)
                .setMethodCallHandler(null)
            MethodChannel(flutterEngine.dartExecutor.binaryMessenger, lifecycleChannel)
                .setMethodCallHandler(null)
        }
    }

    companion object {
        private const val CACHED_ENGINE_ID = "shotgun_main_engine"
        private var activeActivity: MainActivity? = null
    }
}
