# Meet · Video conferencing backend

This repository contains the Go media server for Nirmal Nemade’s Meet project. It uses the [upstream LiveKit server](https://github.com/livekit/livekit) to route real-time audio, video and data between participants over WebRTC.

[Meeting frontend and copilot source](https://github.com/NirmalNemade/-vc-frontend) · [Open the meeting app](https://vc-frontend-zeta.vercel.app/)

## Run locally

Use Go 1.26 or later and make sure the Go binary directory (`$(go env GOPATH)/bin` by default) is on your PATH. From the root of this checkout, run:

```sh
./bootstrap.sh
mage
./bin/livekit-server --dev
```

For local development, point the frontend’s `LIVEKIT_URL` at `ws://localhost:7880` and configure its server-side API key and secret for the development server. The frontend README covers captions and meeting copilot configuration.

## Project resources

- [Sample server configuration](./config-sample.yaml)
- [Deployment references and monitoring](./deploy/README.md)
- [Upstream server release history](./CHANGELOG.md)
- [Apache 2.0 license](./LICENSE) and [upstream notices](./NOTICE)
