# IP = $(hostname -I | cut -d ' ' -f 1)
IP=$(ipconfig getifaddr en0)
# change hostname accordingly
# to delete: 
# curl -X DELETE http://localhost:8083/connectors/cdc-using-debezium-connector
curl --location 'http://localhost:8083/connectors' \
   --header 'Accept: application/json' \
   --header 'Content-Type: application/json' \
   --data '{
   "name": "cdc-using-debezium-connector",
   "config": {
       "connector.class": "io.debezium.connector.postgresql.PostgresConnector",
       "database.hostname": "'"$IP"'",
       "database.port": "5443",
       "database.user": "postgres",
       "database.password": "123",
       "database.dbname": "cdc",
       "database.server.id": "184054",
       "table.include.list": "public.employee,public.debezium_signals,public.bulk_data,public.employee_1",     
       "topic.creation.default.partitions": "1",
       "topic.creation.default.replication.factor": "1",
       "slot.name": "kafka_poc",
       "slot.max.retries": "2",
       "tasks.max":"1",
       "topic.prefix": "cdc",
       "plugin.name": "pgoutput",
       "snapshot.mode": "initial",
       "offset.flush.interval.ms": "60000",
        
       "incremental.snapshot.chunk.size": "5000",

       "signal.enabled.channels": "source,kafka",
       "signal.kafka.bootstrap.servers": "'"$1"'",
       "signal.kafka.topic": "debezium_kafka_signal_topic",
       "signal.data.collection": "public.debezium_signals",


       "notification.enabled.channels": "sink",
       "notification.sink.topic.name": "signal_channel"
    
   }
}'
