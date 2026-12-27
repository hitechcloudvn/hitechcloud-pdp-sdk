// Example: credentials come from HITECHCLOUD_PDP_KEY.
// Run: swift run HiTechCloudPdpExample
import Foundation
import HiTechCloudPdp

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Pdp()
            print("Client ready: \(client.transport.baseURL)")
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
