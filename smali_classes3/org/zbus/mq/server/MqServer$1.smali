.class Lorg/zbus/mq/server/MqServer$1;
.super Ljava/lang/Object;
.source "MqServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/mq/server/MqServer;-><init>(Lorg/zbus/mq/server/MqServerConfig;)V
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

    .line 129
    iput-object p1, p0, Lorg/zbus/mq/server/MqServer$1;->this$0:Lorg/zbus/mq/server/MqServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 131
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer$1;->this$0:Lorg/zbus/mq/server/MqServer;

    invoke-static {v0}, Lorg/zbus/mq/server/MqServer;->access$000(Lorg/zbus/mq/server/MqServer;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 132
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 133
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 134
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/AbstractMQ;

    .line 135
    invoke-virtual {v1}, Lorg/zbus/mq/server/AbstractMQ;->cleanSession()V

    goto :goto_0

    :cond_0
    return-void
.end method
