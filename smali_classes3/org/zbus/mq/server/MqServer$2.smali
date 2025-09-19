.class Lorg/zbus/mq/server/MqServer$2;
.super Ljava/lang/Object;
.source "MqServer.java"

# interfaces
.implements Lorg/zbus/net/Client$ConnectedHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/mq/server/MqServer;->setupTracker(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/mq/server/MqServer;


# direct methods
.method constructor <init>(Lorg/zbus/mq/server/MqServer;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lorg/zbus/mq/server/MqServer$2;->this$0:Lorg/zbus/mq/server/MqServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer$2;->this$0:Lorg/zbus/mq/server/MqServer;

    invoke-static {v0}, Lorg/zbus/mq/server/MqServer;->access$200(Lorg/zbus/mq/server/MqServer;)Lorg/zbus/broker/ha/TrackPub;

    move-result-object v0

    iget-object v1, p0, Lorg/zbus/mq/server/MqServer$2;->this$0:Lorg/zbus/mq/server/MqServer;

    invoke-static {v1}, Lorg/zbus/mq/server/MqServer;->access$100(Lorg/zbus/mq/server/MqServer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/broker/ha/TrackPub;->pubServerJoin(Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer$2;->this$0:Lorg/zbus/mq/server/MqServer;

    invoke-static {v0}, Lorg/zbus/mq/server/MqServer;->access$000(Lorg/zbus/mq/server/MqServer;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/AbstractMQ;

    .line 208
    iget-object v2, p0, Lorg/zbus/mq/server/MqServer$2;->this$0:Lorg/zbus/mq/server/MqServer;

    invoke-virtual {v2, v1}, Lorg/zbus/mq/server/MqServer;->pubEntryUpdate(Lorg/zbus/mq/server/AbstractMQ;)V

    goto :goto_0

    :cond_0
    return-void
.end method
