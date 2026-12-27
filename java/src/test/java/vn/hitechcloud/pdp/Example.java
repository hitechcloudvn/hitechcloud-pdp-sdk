// Example (not a test): credentials come from HITECHCLOUD_PDP_KEY.
package vn.hitechcloud.pdp;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        PdpClient client = PdpClient.fromEnvironment();
        try {
            System.out.println("Client ready: " + client.transport().getBaseUrl());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
