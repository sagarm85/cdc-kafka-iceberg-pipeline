# syntax=docker/dockerfile:1
FROM alpine:3.19 AS unzipper
RUN apk add unzip wget curl
# RUN mkdir /opt/ ; \
#   curl -Lo iceberg.zip \
#   https://github.com/tabular-io/iceberg-kafka-connect/releases/download/v0.6.15/iceberg-kafka-connect-runtime-0.6.15.zip && \
#   curl -Lo kafka-connect-transform.zip \
#   https://d2p6pa21dvn84.cloudfront.net/api/plugins/jcustenborder/kafka-connect-transform-common/versions/0.1.0.58/jcustenborder-kafka-connect-transform-common-0.1.0.58.zip && \
#   unzip -j iceberg.zip "*/lib*" -d /opt/lib && \
#   unzip -j kafka-connect-transform.zip "*/lib*" -d /opt/lib

# RUN mkdir /opt/ ; \
#   curl -Lo iceberg.zip \
#   https://github.com/tabular-io/iceberg-kafka-connect/releases/download/v0.6.15/iceberg-kafka-connect-runtime-0.6.15.zip && \
#   unzip -j iceberg.zip "*/lib*" -d /opt/lib

# COPY iceberg-kafka-connect-runtime-1.11.0-SNAPSHOT.zip iceberg.zip
COPY iceberg-kafka-connect-runtime-1.11.0-tvlk.zip iceberg.zip
RUN unzip -j iceberg.zip "*/lib*" -d /opt/lib


COPY guava-31.1-jre.jar /opt/lib

# COPY iceberg-fix.zip iceberg.zip
# RUN unzip -j iceberg.zip "*/lib*" -d /opt/lib

# GetInData Plugin
# RUN mkdir /opt/ ; \
#   curl -Lo getindata_iceberg.zip \
#   https://github.com/getindata/kafka-connect-iceberg-sink/releases/download/0.4.0/kafka-connect-iceberg-sink-0.4.0-plugin.zip && \
#   unzip -j getindata_iceberg.zip "*" -d /opt/lib

# COPY getindata_iceberg.zip getindata_iceberg.zip
# RUN  unzip -j getindata_iceberg.zip "*" -d /opt/lib


FROM quay.io/debezium/connect-base:2.7
# FROM debezium/connect:${DEBEZIUM_VERSION}

ENV DEBEZIUM_VERSION="2.7.1.Final" \
    MAVEN_REPO_CENTRAL="" \
    MAVEN_REPOS_ADDITIONAL="" \
    POSTGRES_MD5=bf11bd82133150d7a79ddd549ff44fb8

RUN docker-maven-download debezium postgres "$DEBEZIUM_VERSION" "$POSTGRES_MD5"

# ARG ICEBERG_CONNECTOR_VERSION=0.6.19

ENV KAFKA_CONNECT_IS_DIR=$KAFKA_CONNECT_PLUGINS_DIR/kafka-connect-iceberg

RUN cd /kafka/libs && \
curl -sO https://repo1.maven.org/maven2/org/apache/commons/commons-configuration2/2.11.0/commons-configuration2-2.11.0.jar && \
curl -sO https://repo1.maven.org/maven2/org/apache/hadoop/hadoop-auth/3.3.6/hadoop-auth-3.3.6.jar

# Copy the connector plugin into the Kafka Connect image
COPY --from=unzipper /opt/lib $KAFKA_CONNECT_IS_DIR/
# for direct creating of image - TODO - Check fix
#COPY target/tabular-iceberg-kafka-connect-${ICEBERG_CONNECTOR_VERSION}/lib $KAFKA_CONNECT_IS_DIR/
