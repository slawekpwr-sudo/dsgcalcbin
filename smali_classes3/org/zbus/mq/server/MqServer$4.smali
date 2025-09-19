.class final Lorg/zbus/mq/server/MqServer$4;
.super Ljava/lang/Thread;
.source "MqServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/mq/server/MqServer;->main([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$server:Lorg/zbus/mq/server/MqServer;


# direct methods
.method constructor <init>(Lorg/zbus/mq/server/MqServer;)V
    .locals 0

    .line 278
    iput-object p1, p0, Lorg/zbus/mq/server/MqServer$4;->val$server:Lorg/zbus/mq/server/MqServer;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 281
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer$4;->val$server:Lorg/zbus/mq/server/MqServer;

    invoke-virtual {v0}, Lorg/zbus/mq/server/MqServer;->close()V

    .line 282
    invoke-static {}, Lorg/zbus/mq/server/MqServer;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const-string v1, "MqServer shutdown completed"

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 284
    invoke-static {}, Lorg/zbus/mq/server/MqServer;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
