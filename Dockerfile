FROM kristophjunge/test-saml-idp

ENV SIMPLESAMLPHP_SP_ENTITY_ID="localhost"
ENV SIMPLESAMLPHP_SP_ASSERTION_CONSUMER_SERVICE="http://localhost:3000/login/saml"
ENV SIMPLESAMLPHP_USERSET="default"

WORKDIR /var/www/simplesamlphp

COPY ./build /build

RUN mv /build/config/authsources.php config/ && \
    mv /build/config/users config/ && \
    mv /build/metadata/saml20-idp-hosted.php metadata/

# Container metadata.
LABEL ca.unb.lib.generator="simplesamlphp" \
  org.opencontainers.image.created="$BUILD_DATE" \
  org.opencontainers.image.description="Image for local SAML authentication." \
  org.opencontainers.image.revision="$VCS_REF" \
  org.opencontainers.image.source="https://github.com/unb-libraries/docker-simplesamlphp" \
  org.opencontainers.image.vendor="University of New Brunswick Libraries" \
  org.opencontainers.image.version="$VERSION"