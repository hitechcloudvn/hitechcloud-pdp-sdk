# HiTechCloud PDP Suite — Consent API — .NET SDK

NuGet package: `HiTechCloud.Pdp` (.NET 8).

```csharp
using HiTechCloud.Pdp;

var client = new PdpClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_PDP_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.Pdp.Tests`. See the repository [README](../README.md) for the full guide.
