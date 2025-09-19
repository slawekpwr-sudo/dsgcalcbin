.class Lorg/zbus/mq/Consumer$1$1;
.super Ljava/lang/Object;
.source "Consumer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/mq/Consumer$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/zbus/mq/Consumer$1;

.field final synthetic val$msg:Lorg/zbus/net/http/Message;


# direct methods
.method constructor <init>(Lorg/zbus/mq/Consumer$1;Lorg/zbus/net/http/Message;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lorg/zbus/mq/Consumer$1$1;->this$1:Lorg/zbus/mq/Consumer$1;

    iput-object p2, p0, Lorg/zbus/mq/Consumer$1$1;->val$msg:Lorg/zbus/net/http/Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 242
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer$1$1;->this$1:Lorg/zbus/mq/Consumer$1;

    iget-object v0, v0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v0}, Lorg/zbus/mq/Consumer;->access$200(Lorg/zbus/mq/Consumer;)Lorg/zbus/mq/Consumer$ConsumerHandler;

    move-result-object v0

    iget-object v1, p0, Lorg/zbus/mq/Consumer$1$1;->val$msg:Lorg/zbus/net/http/Message;

    iget-object v2, p0, Lorg/zbus/mq/Consumer$1$1;->this$1:Lorg/zbus/mq/Consumer$1;

    iget-object v2, v2, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-interface {v0, v1, v2}, Lorg/zbus/mq/Consumer$ConsumerHandler;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/mq/Consumer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 244
    invoke-static {}, Lorg/zbus/mq/Consumer;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
