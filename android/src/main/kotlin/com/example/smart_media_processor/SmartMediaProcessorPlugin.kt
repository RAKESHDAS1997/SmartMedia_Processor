package com.example.smart_media_processor

import android.media.MediaMetadataRetriever
import android.graphics.Bitmap
import java.io.File
import java.io.FileOutputStream
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class SmartMediaProcessorPlugin: FlutterPlugin, MethodChannel.MethodCallHandler {

    private lateinit var channel: MethodChannel
    private lateinit var context: android.content.Context

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext

        channel = MethodChannel(binding.binaryMessenger, "smart_media_processor")
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        if (call.method == "generateThumbnail") {
            val videoPath = call.argument<String>("videoPath")

            if (videoPath != null) {
                val thumbnailPath = generateThumbnail(videoPath)
                result.success(thumbnailPath)
            } else {
                result.error("ERROR", "Video path is null", null)
            }
        } else {
            result.notImplemented()
        }
    }

    private fun generateThumbnail(videoPath: String): String? {
        return try {
            val retriever = MediaMetadataRetriever()
            retriever.setDataSource(videoPath)

            val bitmap: Bitmap? = retriever.getFrameAtTime(
                1000000,
                MediaMetadataRetriever.OPTION_CLOSEST
            )

            val file = File(context.cacheDir, "thumb_${System.currentTimeMillis()}.jpg")
            val fos = FileOutputStream(file)

            bitmap?.compress(Bitmap.CompressFormat.JPEG, 100, fos)

            fos.close()
            retriever.release()

            file.absolutePath

        } catch (e: Exception) {
            e.printStackTrace()
            null
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}