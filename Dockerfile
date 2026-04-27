FROM --platform=linux/amd64 matrixdotorg/dendrite-monolith:latest

# Copy config and entrypoint
COPY dendrite.yaml /etc/dendrite/dendrite.yaml
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Dendrite data dirs
RUN mkdir -p /var/dendrite/media /etc/dendrite

# SnapDeploy health proxy hits HTTP on this port - Dendrite serves HTTP here
EXPOSE 8008

ENTRYPOINT ["/entrypoint.sh"]
