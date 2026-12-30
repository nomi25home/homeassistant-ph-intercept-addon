# Thin Home Assistant Supervisor wrapper around the upstream, multi-arch
# ph-intercept image (https://github.com/m00grin/ph-intercept). No ph-intercept
# source is vendored here; only the options.json -> env var bridge needed to
# run it as a Supervisor add-on.
FROM ghcr.io/m00grin/ph-intercept:1.8.0@sha256:5e6bd0beeec5db0d869bb902233bbe8b679ac1ee69d45efdf8f52333d0668712

USER root

COPY run.sh /run.sh
COPY ingress_paths.py /tmp/ingress_paths.py
RUN chmod +x /run.sh \
    && python3 /tmp/ingress_paths.py /app \
    && rm /tmp/ingress_paths.py

ENTRYPOINT ["/run.sh"]
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "4653", "--timeout-graceful-shutdown", "2", "--no-server-header", "--log-level", "warning"]
