# SmartCapture SDK for iOS

Swift package for GBG SmartCapture on iOS, version 1.8.1. Add this repository in Xcode and pick the
products your app uses:

| Product | Frameworks |
| --- | --- |
| `SmartCaptureDocument` | Document, IDSCamera (and Lottie) |
| `SmartCaptureFace` | FaceCamera, IDLiveFaceCamera, IDLiveFaceIAD |
| `SmartCaptureNFC` | OzoneNFC (and OpenSSL) |

The frameworks download from GBG Developer Packages (https://packages.gbg.com). Put your machine client's ID and secret in
`~/.netrc`:

```
machine packages.gbg.com
  login <client id>
  password <client secret>
```

GBG's release process writes this repository for every release; changes made here directly are overwritten.
