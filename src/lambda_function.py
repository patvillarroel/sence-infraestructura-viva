import os, uuid, boto3
from datetime import datetime, timezone

ddb = boto3.resource("dynamodb")
sns = boto3.client("sns")
table = ddb.Table(os.environ["TABLE_NAME"])
topic_arn = os.environ["TOPIC_ARN"]


def lambda_handler(event, context):
    print(f"Recibidos {len(event['Records'])} mensajes desde SQS")
    for record in event["Records"]:
        body = record["body"]
        item = {
            "eventId": str(uuid.uuid4()),
            "createdAt": datetime.now(timezone.utc).isoformat(),
            "eventType": "ticket.created",
            "payload": body,
        }
        table.put_item(Item=item)
        sns.publish(
            TopicArn=topic_arn,
            Subject="Nuevo evento procesado",
            Message=f"Evento {item['eventId']} guardado: {body}",
        )
    return {"processed": len(event["Records"])}
