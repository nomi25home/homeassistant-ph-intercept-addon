# Thin Home Assistant Supervisor wrapper around the upstream, multi-arch
# ph-intercept image (https://github.com/m00grin/ph-intercept). No ph-intercept
# source is vendored here; only the options.json -> env var bridge needed to
# run it as a Supervisor add-on.
FROM ghcr.io/m00grin/ph-intercept:1.7.3@sha256:fad5ca592b21a035ec2d48dd627d84ffe32910dcdb8f1edb4783064def5137c4

USER root

COPY run.sh /run.sh
COPY ingress_paths.py /tmp/ingress_paths.py
RUN chmod +x /run.sh \
    && python3 /tmp/ingress_paths.py /app \
    && rm /tmp/ingress_paths.py

ENTRYPOINT ["/run.sh"]
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "4653", "--timeout-graceful-shutdown", "2", "--no-server-header", "--log-level", "warning"]
