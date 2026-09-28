# Cubase 12 Wine graphics compatibility

Validated 2026-09-27 on X11 :88.

Vanilla Wine 11.17 returned E_NOTIMPL from the DirectComposition path used by Steinberg graphics2d.dll, producing Cubase 0x80004001. The validated session used a reversible app-local x64 dcomp.dll compatibility shim (SHA-256 bdb62fa1b2b831ebcb513df45179b9780cea9cdf6e2e6977bb8d644eeb0d1642) and then a single WCT import redirect: CloseThreadWaitChainSession -> CloseEventLog.

Original Cubase EXE SHA-256: bd127d3515547e6fbc09f3eb9db82f4fbdaf39989d9788384ace51b4af48586b
Patched Cubase EXE SHA-256: 0d27f6aceb50ac7e03c3baf2b4e9576190fc5be272a34f00f60bab99b2cf4ed0

Cubase then reaches Checking Licenses without the previous graphics crash. No licensing or entitlement bypass is part of this workbench.
