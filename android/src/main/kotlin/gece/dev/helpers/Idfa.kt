package gece.dev.helpers

import android.content.Context
import io.flutter.plugin.common.MethodChannel.Result
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

/**
 * Advertising ID manager for Android (GMS and HMS via reflection).
 */
class Idfa(private val context: Context) {

    suspend fun getId(result: Result) {
        try {
            val advertisingId = withContext(Dispatchers.IO) {
                getAdvertisingId()
            }
            result.success(advertisingId)
        } catch (_: Exception) {
            result.success(null)
        }
    }

    private fun getAdvertisingId(): String? {
        val isHmos = try {
            Class.forName("ohos.app.Application")
            true
        } catch (_: ClassNotFoundException) {
            false
        }

        val clients = if (isHmos) {
            listOf(
                "com.huawei.hms.ads.identifier.AdvertisingIdClient",
                "com.google.android.gms.ads.identifier.AdvertisingIdClient"
            )
        } else {
            listOf(
                "com.google.android.gms.ads.identifier.AdvertisingIdClient",
                "com.huawei.hms.ads.identifier.AdvertisingIdClient"
            )
        }

        for (className in clients) {
            advertisingIdFrom(className)?.let { return it }
        }
        return null
    }

    private fun advertisingIdFrom(clientClassName: String): String? {
        return try {
            val advertisingIdClientClass = Class.forName(clientClassName)
            val getInfoMethod = advertisingIdClientClass.getMethod(
                "getAdvertisingIdInfo",
                Context::class.java
            )
            val adInfo = getInfoMethod.invoke(null, context)
            adInfo?.javaClass?.getMethod("getId")?.invoke(adInfo) as? String
        } catch (_: Exception) {
            null
        }
    }
}
