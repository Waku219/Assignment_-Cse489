package com.example.a2_489

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.a2_489/broadcast"
    private val ACTION_CUSTOM_BROADCAST = "com.example.a2_489.CUSTOM_BROADCAST"
    private lateinit var methodChannel: MethodChannel
    private lateinit var customReceiver: BroadcastReceiver

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

        methodChannel.setMethodCallHandler { call, result ->
            if (call.method == "sendBroadcast") {
                val message = call.argument<String>("message") ?: ""
                val intent = Intent(ACTION_CUSTOM_BROADCAST)
                intent.putExtra("message", message)
                intent.setPackage(packageName)
                sendBroadcast(intent)
                result.success(null)
            } else {
                result.notImplemented()
            }
        }

        customReceiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context, intent: Intent) {
                val received = intent.getStringExtra("message") ?: ""
                methodChannel.invokeMethod("onBroadcastReceived", received)
            }
        }

        val filter = IntentFilter(ACTION_CUSTOM_BROADCAST)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            registerReceiver(customReceiver, filter, Context.RECEIVER_NOT_EXPORTED)
        } else {
            registerReceiver(customReceiver, filter)
        }
    }

    override fun onDestroy() {
        unregisterReceiver(customReceiver)
        super.onDestroy()
    }
}