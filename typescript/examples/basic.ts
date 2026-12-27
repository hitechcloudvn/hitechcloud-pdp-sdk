// Example: credentials come from HITECHCLOUD_PDP_KEY.
import { Pdp, ApiError } from "../src";

export async function main(): Promise<void> {
  const client = new Pdp();
  console.log("Client ready:", client.transport.baseUrl);
}

if (require.main === module) {
  main().catch((error: unknown) => {
    if (error instanceof ApiError) console.error(`HTTP ${error.status} ${error.code ?? ""}: ${error.message}`);
    else console.error(error);
    process.exitCode = 1;
  });
}
