# SIGNAL-99 Pager for Kiro Crew

Install the SIGNAL-99 sidebar app to triage ordinary coding events, receive
same-channel pages, and ACK a page without closing it. Dead-Line Dan can
brief you, update shift rules, and page you when explicitly asked.

[Product and CLI Skill](https://github.com/leftlive/signal99) ·
[Offline Showcase](https://leftlive.github.io/signal99/showcase/) ·
[Crew releases](https://github.com/leftlive/signal99-crew/releases)

## Install 0.2.2

Download `signal99-crew.tar.gz` from this repository's release, check its
SHA-256 against `SHA256SUMS`, and extract it. In Crew's local app install,
select the extracted `signal99` directory. Review execution trust, enable
the app, and open **SIGNAL-99** from the sidebar. Existing Kiro sign-in is reused.
For updates, approve new permissions and follow the [restart prompt](crew-app/README.md#updating-in-place) if shown. See the
[plugin guide](crew-app/README.md) for the first-run check and receiver setup.

The manifest requires Kiro Crew 0.14.1 or later on macOS or Linux.
Kiro Crew 0.14.1 with App Kit SDK level 20 is the compatibility baseline.
Use Node.js 24 LTS. The app also supports Node.js 22.12+ on the 22.x line.

## Kiro project files

`.kiro/` holds the Kiro steering, specs, development agent and hook used to build SIGNAL-99. The specs and the core steering are copied from the pinned [core repository revision](https://github.com/leftlive/signal99/tree/59402fdc66f7b0eb3574290906a68a4888ec60e7/.kiro); `crew-plugin.md`, the `signal99-crew-dev` agent and the build-check hook are specific to this plugin repository.

## Build and package

Clone this repository, select the exact Node version in `.nvmrc`, and
run `./build.sh`. It fetches the pinned
[SIGNAL-99 core source](https://github.com/leftlive/signal99/tree/59402fdc66f7b0eb3574290906a68a4888ec60e7)
and uses its lockfile, web app, service, protocol packages and shared
Skill. The plugin source in this repository is used for the build. The
script runs the Crew backend and stdio smoke check before producing
`dist/signal99` and `dist/signal99-crew.tar.gz`.

For a release, pass the matching public core manifest through
`SIGNAL99_RELEASE_MANIFEST=/path/to/release.json` and use a fresh output
directory. The manifest enables the optional Mac Receiver installer and
verifies the core revision. Publish the archive and the generated
`SHA256SUMS` from this repository only after the matching core assets
are available on the main release. Local builds without the manifest support
the Crew and browser receivers.

[MIT license](LICENSE) · [Media provenance](https://github.com/leftlive/signal99/blob/59402fdc66f7b0eb3574290906a68a4888ec60e7/docs/media-provenance.md)
