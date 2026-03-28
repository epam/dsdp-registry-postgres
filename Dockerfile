FROM liquibase/liquibase:5.0.2
WORKDIR /liquibase
COPY platform-db ./platform-db
ARG POSTGRESQL_VERSION=42.7.8
RUN curl -fsSL \
  -o /liquibase/lib/postgresql-${POSTGRESQL_VERSION}.jar \
  "https://jdbc.postgresql.org/download/postgresql-${POSTGRESQL_VERSION}.jar"
USER root
RUN apt-get update && \
    apt-get upgrade -y && \
    rm -rf /var/lib/apt/lists/*
RUN chown -R liquibase /liquibase/platform-db/changesets/postgres && chmod -R u+rw /liquibase/platform-db/changesets/postgres
USER liquibase