# Sandbox Escape Integration (WQFiles style)

ATH FLUX auto-selects the correct sandbox escape based on iOS version, matching [kolbicz/WQFiles](https://github.com/kolbicz/WQFiles) behavior.

## Route selection (automatic)

| iOS Version              | Escape Used     | Requirement          |
|--------------------------|-----------------|----------------------|
| 15.0 – 18.x              | hotd0g          | application-identifier (TrollStore preferred on 16/17) |
| 26.0 – 26.7.x            | worse_query     | App Group entitlement |
| 27.0 – 27.3 beta 1       | worse_query     | App Group entitlement |
| 27.3 beta 2+             | hotd0g          | FileProvider carrier (iOS 18+) |
| No App Group / fallback  | hotd0g          | —                    |

## Files
- `Services/SandboxAccessManager.swift` — version detection + route selection
- Real implementation requires linking the C/ObjC code from:
  - worse_query (forcequitOS)
  - hotd0g (lostfnm)

## Signing notes
- **worse_query**: needs App Group (`group.com.ath.flux.ios`)
- **hotd0g**: works without special entitlement; on iOS 16/17 prefer TrollStore .tipa with application-identifier; on iOS 18+ needs FileProvider carrier (auto-setup possible)

## Next step
Copy the relevant `.m` files from WQFiles (`WQAccess.m`, `WQHotdog.m`, etc.) into the project and bridge them to `SandboxAccessManager.openContainer`.
