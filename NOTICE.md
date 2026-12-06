# Notice

This repository packages [ph-intercept](https://github.com/m00grin/ph-intercept)
by [m00grin](https://github.com/m00grin) as a Home Assistant add-on. All credit
for ph-intercept itself — the application, its DNS-blocker integrations, and
its pixel-art visualizer — belongs to m00grin and its contributors.

This wrapper adds only the files needed to run the upstream
`ghcr.io/m00grin/ph-intercept` container under Home Assistant Supervisor
(`config.yaml`, `Dockerfile`, `run.sh`, docs). No ph-intercept source code is
vendored here.

ph-intercept is distributed under the MIT License:

```
MIT License

Copyright (c) 2026 m00grin

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

This wrapper repository is also MIT-licensed — see [LICENSE](LICENSE).
