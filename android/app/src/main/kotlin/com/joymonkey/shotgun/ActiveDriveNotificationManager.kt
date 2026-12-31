package com.joymonkey.shotgun

import android.Manifest
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build

object ActiveDriveNotificationManager {
    const val CHANNEL_ID = "active_drive_session"
    const val NOTIFICATION_ID = 4001
    const val EXTRA_OPEN_ACTIVE_DRIVE = "com.joymonkey.shotgun.OPEN_ACTIVE_DRIVE"

    private const val COLOR_RUNNING = 0xFF1E8E5A.toInt() // AppTheme.interstateGreen
    private const val COLOR_PAUSED = 0xFFF59E0B.toInt()  // AppTheme.halogenAmber

    @Volatile private var isTracking: Boolean = false
    @Volatile private var isPaused: Boolean = false
    @Volatile private var effectiveStartEpochMs: Long = 0L
    @Volatile private var channelName: String = "Active Drive Timer"
    @Volatile private var channelDescription: String =
        "Shows a live timer in the status bar and lock screen when you leave the app during an active drive."
    @Volatile private var runningTitle: String = "Active Drive"
    @Volatile private var runningBody: String =
        "Drive timer running — tap to return to Shotgun"
    @Volatile private var pausedTitle: String = "Drive Paused"
    @Volatile private var pausedBody: String =
        "Drive paused — tap to return to Shotgun"

    @Synchronized
    fun syncState(
        context: Context,
        isTracking: Boolean,
        isPaused: Boolean,
        effectiveStartEpochMs: Long?,
        channelName: String?,
        channelDescription: String?,
        runningTitle: String?,
        runningBody: String?,
        pausedTitle: String?,
        pausedBody: String?,
    ) {
        this.isTracking = isTracking
        this.isPaused = isPaused
        if (effectiveStartEpochMs != null) {
            this.effectiveStartEpochMs = effectiveStartEpochMs
        }
        if (!channelName.isNullOrEmpty()) {
            this.channelName = channelName
        }
        if (!channelDescription.isNullOrEmpty()) {
            this.channelDescription = channelDescription
        }
        if (!runningTitle.isNullOrEmpty()) {
            this.runningTitle = runningTitle
        }
        if (!runningBody.isNullOrEmpty()) {
            this.runningBody = runningBody
        }
        if (!pausedTitle.isNullOrEmpty()) {
            this.pausedTitle = pausedTitle
        }
        if (!pausedBody.isNullOrEmpty()) {
            this.pausedBody = pausedBody
        }

        if (!isTracking) {
            cancelNotification(context)
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O && !channelName.isNullOrEmpty()) {
            ensureChannel(context)
        }
    }

    fun ensureChannel(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val manager = context.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
            ?: return
        val channel = NotificationChannel(
            CHANNEL_ID,
            channelName,
            NotificationManager.IMPORTANCE_DEFAULT,
        ).apply {
            description = channelDescription
            setSound(null, null)
            enableVibration(false)
            enableLights(false)
            setShowBadge(false)
            lockscreenVisibility = Notification.VISIBILITY_PUBLIC
        }
        manager.createNotificationChannel(channel)
    }

    @Synchronized
    fun showIfTracking(context: Context) {
        if (!isTracking) return

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            context.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) !=
            PackageManager.PERMISSION_GRANTED
        ) {
            return
        }

        val manager = context.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
            ?: return

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N && !manager.areNotificationsEnabled()) {
            return
        }

        ensureChannel(context)

        val launchIntent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
            putExtra(EXTRA_OPEN_ACTIVE_DRIVE, true)
        }
        val pendingIntent = PendingIntent.getActivity(
            context,
            NOTIFICATION_ID,
            launchIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(context, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(context)
        }

        builder
            .setSmallIcon(R.drawable.ic_stat_shotgun)
            .setColor(if (isPaused) COLOR_PAUSED else COLOR_RUNNING)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setAutoCancel(false)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setCategory(
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                    Notification.CATEGORY_STOPWATCH
                } else {
                    Notification.CATEGORY_SERVICE
                },
            )
            .setContentIntent(pendingIntent)

        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
            @Suppress("DEPRECATION")
            builder
                .setPriority(Notification.PRIORITY_DEFAULT)
                .setDefaults(0)
                .setSound(null)
        }

        if (!isPaused) {
            val clampedWhen = minOf(effectiveStartEpochMs, System.currentTimeMillis())
            builder
                .setContentTitle(runningTitle)
                .setContentText(runningBody)
                .setUsesChronometer(true)
                .setShowWhen(true)
                .setWhen(clampedWhen)
        } else {
            builder
                .setContentTitle(pausedTitle)
                .setContentText(pausedBody)
                .setUsesChronometer(false)
                .setShowWhen(false)
        }

        manager.notify(NOTIFICATION_ID, builder.build())
    }

    fun cancelNotification(context: Context) {
        val manager = context.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
            ?: return
        manager.cancel(NOTIFICATION_ID)
    }
}
