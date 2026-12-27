// Example: credentials come from HITECHCLOUD_PDP_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-pdp-kotlin:0.2.0.
package vn.hitechcloud.kotlin.pdp.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.pdp.ApiException
import vn.hitechcloud.kotlin.pdp.Pdp

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Pdp()
        try {
            println("Client ready: ${client.transport.baseUrl}")
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
