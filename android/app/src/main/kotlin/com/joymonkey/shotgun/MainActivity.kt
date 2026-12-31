package com.joymonkey.shotgun

import android.Manifest
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val wakelockChannel = "com.joymonkey.shotgun/wakelock"
    private val lifecycleChannel = "com.joymonkey.shotgun/app_lifecycle"
    private val notificationChannelName = "com.joymonkey.shotgun/active_drive_notification"
    private var notificationChannel: MethodChannel? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        handleNotificationIntent(intent, notifyFlutterImmediately = false)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        handleNotificationIntent(intent, notifyFlutterImmediately = true)
    }

    override fun onStart() {
        super.onStart()
        ActiveDriveNotificationManager.cancelNotification(applicationContext)
    }

    override fun onStop() {
        super.onStop()
        if (!isChangingConfigurations) {
            ActiveDriveNotificationManager.showIfTracking(applicationContext)
        }
    }

    private fun handleNotificationIntent(intent: Intent?, notifyFlutterImmediately: Boolean) {
        if (intent?.getBooleanExtra(ActiveDriveNotificationManager.EXTRA_OPEN_ACTIVE_DRIVE, false) == true) {
            intent.removeExtra(ActiveDriveNotificationManager.EXTRA_OPEN_ACTIVE_DRIVE)
            val channel = notificationChannel
            if (notifyFlutterImmediately && channel != null) {
                channel.invokeMethod("openActiveDrive", null)
            } else {
                pendingOpenActiveDrive = true
            }
        }
    }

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

        val notifChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            notificationChannelName,
        )
        notificationChannel = notifChannel
        notifChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "syncState" -> {
                    ActiveDriveNotificationManager.syncState(
                        context = applicationContext,
                        isTracking = call.argument<Boolean>("isTracking") ?: false,
                        isPaused = call.argument<Boolean>("isPaused") ?: false,
                        effectiveStartEpochMs = call.argument<Number>("effectiveStartEpochMs")?.toLong(),
                        channelName = call.argument<String>("channelName"),
                        channelDescription = call.argument<String>("channelDescription"),
                        runningTitle = call.argument<String>("runningTitle"),
                        runningBody = call.argument<String>("runningBody"),
                        pausedTitle = call.argument<String>("pausedTitle"),
                        pausedBody = call.argument<String>("pausedBody"),
                    )
                    result.success(null)
                }

                "requestPermissionIfNeeded" -> {
                    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
                        result.success(true)
                        return@setMethodCallHandler
                    }
                    val activity = activeActivity
                    if (activity == null) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    if (activity.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) ==
                        PackageManager.PERMISSION_GRANTED
                    ) {
                        result.success(true)
                        return@setMethodCallHandler
                    }
                    if (pendingPermissionResult != null) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    pendingPermissionResult = result
                    activity.requestPermissions(
                        arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                        NOTIFICATION_PERMISSION_REQUEST_CODE,
                    )
                }

                "consumePendingOpenActiveDrive" -> {
                    val shouldOpen = pendingOpenActiveDrive
                    pendingOpenActiveDrive = false
                    result.success(shouldOpen)
                }

                else -> result.notImplemented()
            }
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == NOTIFICATION_PERMISSION_REQUEST_CODE) {
            val granted =
                grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED
            pendingPermissionResult?.success(granted)
            pendingPermissionResult = null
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
            notificationChannel?.setMethodCallHandler(null)
            notificationChannel = null
            pendingPermissionResult?.success(false)
            pendingPermissionResult = null
        }
    }

    companion object {
        private const val CACHED_ENGINE_ID = "shotgun_main_engine"
        private const val NOTIFICATION_PERMISSION_REQUEST_CODE = 4002
        private var activeActivity: MainActivity? = null
        private var pendingOpenActiveDrive: Boolean = false
        private var pendingPermissionResult: MethodChannel.Result? = null
    }
}
