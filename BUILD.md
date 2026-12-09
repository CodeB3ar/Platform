# Web build

Rebuild the web export. Run this from the project root:

    mkdir -p web && .tools/godot --headless --path . --export-release "Web" web/index.html

Check the build. It must list four files and no size may be 0:

    ls -l web/index.html web/index.js web/index.wasm web/index.pck

The playable build is `web/index.html`. Serve the `web` folder to play it.
