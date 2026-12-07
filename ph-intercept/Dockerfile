# Thin Home Assistant Supervisor wrapper around the upstream, multi-arch
# ph-intercept image (https://github.com/m00grin/ph-intercept). No ph-intercept
# source is vendored here; only the options.json -> env var bridge needed to
# run it as a Supervisor add-on.
FROM ghcr.io/m00grin/ph-intercept:1.7.1@sha256:3be88bdd5eca782128de9964beab5dfbdf57fbb377171d5d63db8b8c73f6a5df

USER root

COPY run.sh /run.sh
COPY ingress_paths.py /tmp/ingress_paths.py
RUN chmod +x /run.sh \
    && python3 /tmp/ingress_paths.py /app \
    && rm /tmp/ingress_paths.py

ENTRYPOINT ["/run.sh"]
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "4653", "--timeout-graceful-shutdown", "2", "--no-server-header", "--log-level", "warning"]
