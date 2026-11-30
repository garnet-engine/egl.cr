# EGL context host for Crystal

`require "egl"` exposes `EGL::Context.open(width, height)` and direct `LibEGL` bindings. The scoped helper creates a GLES 3 pbuffer context, makes it current, and releases it afterward. Its default platform is Mesa surfaceless; applications can supply platform/native-display arguments.

This is a small offscreen host, independent of Garnet and GL bindings. It does not provide Android window or lifecycle integration. See the [GLES integration test](../renderer-gl/spec/gles/renderer_spec.cr) and run `scripts/check-gles` from the workspace.
