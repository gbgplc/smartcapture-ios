# SmartCapture SDK for iOS

Swift package for GBG SmartCapture on iOS. Add `https://github.com/gbgplc/smartcapture-ios` in Xcode and pick
the products your app uses:

| Product | Frameworks |
| --- | --- |
| `SmartCaptureDocument` | Document, IDSCamera (and Lottie) |
| `SmartCaptureFace` | FaceCamera, IDLiveFaceCamera, IDLiveFaceIAD |
| `SmartCaptureNFC` | OzoneNFC (and OpenSSL) |

The frameworks download from GBG Developer Packages. Put your client ID and secret in `~/.netrc`, for the
registry host in `Package.swift`:

```
machine dev.packages.gbg.com
  login <client id>
  password <client secret>
```

## Status

Not released. The download addresses in `Package.swift` point at the GBG Developer Packages **dev** registry
(SmartCapture iOS 1.7.0) while the SmartCapture team decide whether to publish this package. Before a release
they move to the production registry.

The GO Bridge SDK add-ons (`gbgplc/gbg-go-ios-smartcapture`) will depend on this package once it is public.
Until then they include the SmartCapture frameworks themselves, so an app must not add both packages.
