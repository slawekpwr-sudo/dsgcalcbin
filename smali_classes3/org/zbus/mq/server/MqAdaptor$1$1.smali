.class Lorg/zbus/mq/server/MqAdaptor$1$1;
.super Ljava/lang/Object;
.source "MqAdaptor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/mq/server/MqAdaptor$1;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/zbus/mq/server/MqAdaptor$1;

.field final synthetic val$mq:Lorg/zbus/mq/server/AbstractMQ;

.field final synthetic val$msg:Lorg/zbus/net/http/Message;

.field final synthetic val$sess:Lorg/zbus/net/Session;


# direct methods
.method constructor <init>(Lorg/zbus/mq/server/MqAdaptor$1;Lorg/zbus/mq/server/AbstractMQ;Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$1$1;->this$1:Lorg/zbus/mq/server/MqAdaptor$1;

    iput-object p2, p0, Lorg/zbus/mq/server/MqAdaptor$1$1;->val$mq:Lorg/zbus/mq/server/AbstractMQ;

    iput-object p3, p0, Lorg/zbus/mq/server/MqAdaptor$1$1;->val$msg:Lorg/zbus/net/http/Message;

    iput-object p4, p0, Lorg/zbus/mq/server/MqAdaptor$1$1;->val$sess:Lorg/zbus/net/Session;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 225
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor$1$1;->val$mq:Lorg/zbus/mq/server/AbstractMQ;

    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor$1$1;->val$msg:Lorg/zbus/net/http/Message;

    iget-object v2, p0, Lorg/zbus/mq/server/MqAdaptor$1$1;->val$sess:Lorg/zbus/net/Session;

    invoke-virtual {v0, v1, v2}, Lorg/zbus/mq/server/AbstractMQ;->produce(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    .line 226
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor$1$1;->val$mq:Lorg/zbus/mq/server/AbstractMQ;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lorg/zbus/mq/server/AbstractMQ;->lastUpdateTime:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 228
    invoke-static {}, Lorg/zbus/mq/server/MqAdaptor;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
