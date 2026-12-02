FROM liquibase/liquibase:5.0.4@sha256:060f96efff4811ccf03957ff3160f21ea04139b89940640f8ad54a065cdc6906

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

WORKDIR /liquibase
COPY platform-db ./platform-db
COPY pgjdbc-releases-pubkey.asc /tmp/pgjdbc-releases-pubkey.asc

ARG POSTGRESQL_VERSION=42.7.13

USER root
#hadolint ignore=DL3008
RUN apt-get update && \
    apt-get install -y --no-install-recommends gnupg && \
    apt-get upgrade -y && \
    rm -rf /var/lib/apt/lists/*

RUN curl -fsSL \
  -o /liquibase/lib/postgresql-${POSTGRESQL_VERSION}.jar \
  "https://repo1.maven.org/maven2/org/postgresql/postgresql/${POSTGRESQL_VERSION}/postgresql-${POSTGRESQL_VERSION}.jar" \
  && curl -fsSL \
  -o /tmp/postgresql.jar.asc \
  "https://repo1.maven.org/maven2/org/postgresql/postgresql/${POSTGRESQL_VERSION}/postgresql-${POSTGRESQL_VERSION}.jar.asc" \
  && gpg --batch --import /tmp/pgjdbc-releases-pubkey.asc \
  && gpg --batch --with-colons --fingerprint pgjdbc-releases@jdbc.postgresql.org | grep -q "^fpr:::::::::86C0144909739E0EE3D1B545305F296EAC47556B:" \
  && gpg --batch --verify /tmp/postgresql.jar.asc /liquibase/lib/postgresql-${POSTGRESQL_VERSION}.jar \
  && rm -f /tmp/postgresql.jar.asc /tmp/pgjdbc-releases-pubkey.asc \
  && rm -rf /root/.gnupg \
  && apt-get purge -y --auto-remove gnupg

RUN chown -R liquibase \
        /liquibase/platform-db/changesets/postgres \
        /liquibase/platform-db/changesets/excerpt \
    && chmod -R u+rw \
        /liquibase/platform-db/changesets/postgres \
        /liquibase/platform-db/changesets/excerpt
USER liquibase
