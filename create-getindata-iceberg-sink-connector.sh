# IP = $(hostname -I | cut -d ' ' -f 1)
# change hostname accordingly
# $1 = bucket name (without s3://)
# $2 = access key id
# $3 = secret access key
# $4 = session token
curl --location 'http://localhost:8083/connectors' \
   --header 'Accept: application/json' \
   --header 'Content-Type: application/json' \
   --data '{
   "name": "kafka-connect-iceberg",
   "config": {
         "connector.class": "com.traveloka.eci.dtpl.kafka.connect.iceberg.sink.IcebergSink",
         "key.converter": "org.apache.kafka.connect.json.JsonConverter",
         "value.converter": "org.apache.kafka.connect.json.JsonConverter",
         "key.converter.schemas.enable": "true",
         "value.converter.schemas.enable": "true",
         "tasks.max": "1",
         "errors.log.enable": "true",
         "commit.interval-ms": 3000,
         "commit.flush-size": 5,
         "topics.regex": "cdc.*",
         "upsert": "true",
         "upsert.keep-deletes": "false",
         "table.auto-create": "true",
         "table.namespace": "cdc",
         "iceberg.catalog-impl": "org.apache.iceberg.aws.glue.GlueCatalog",
         "iceberg.io-impl": "org.apache.iceberg.aws.s3.S3FileIO",
         "iceberg.warehouse": "s3://'"$1"'/sagar/iceberg_warehouse/",
         "iceberg.s3.access-key-id": "'"$2"'",
         "iceberg.s3.secret-access-key": "'"$3"'",
         "iceberg.s3.session-token": "'"$4"'",
         "iceberg.client.region": "ap-southeast-1",
         "iceberg.tables.schema-case-insensitive" :  "true"
   }
}'
