.class Lorg/zbus/mq/Consumer$1;
.super Ljava/lang/Object;
.source "Consumer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/mq/Consumer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/mq/Consumer;


# direct methods
.method constructor <init>(Lorg/zbus/mq/Consumer;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 216
    iget-object v0, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v0}, Lorg/zbus/mq/Consumer;->access$000(Lorg/zbus/mq/Consumer;)V

    .line 221
    :goto_0
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-virtual {v0}, Lorg/zbus/mq/Consumer;->take()Lorg/zbus/net/http/Message;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lorg/zbus/mq/MqException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 232
    :try_start_1
    iget-object v1, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v1}, Lorg/zbus/mq/Consumer;->access$200(Lorg/zbus/mq/Consumer;)Lorg/zbus/mq/Consumer$ConsumerHandler;

    move-result-object v1

    if-nez v1, :cond_0

    .line 233
    invoke-static {}, Lorg/zbus/mq/Consumer;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const-string v1, "Missing consumerHandler, call onMessage first"

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    goto :goto_0

    .line 237
    :cond_0
    iget-object v1, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v1}, Lorg/zbus/mq/Consumer;->access$400(Lorg/zbus/mq/Consumer;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v1}, Lorg/zbus/mq/Consumer;->access$500(Lorg/zbus/mq/Consumer;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 238
    iget-object v1, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v1}, Lorg/zbus/mq/Consumer;->access$500(Lorg/zbus/mq/Consumer;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v1

    new-instance v2, Lorg/zbus/mq/Consumer$1$1;

    invoke-direct {v2, p0, v0}, Lorg/zbus/mq/Consumer$1$1;-><init>(Lorg/zbus/mq/Consumer$1;Lorg/zbus/net/http/Message;)V

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 250
    :cond_1
    :try_start_2
    iget-object v1, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v1}, Lorg/zbus/mq/Consumer;->access$200(Lorg/zbus/mq/Consumer;)Lorg/zbus/mq/Consumer$ConsumerHandler;

    move-result-object v1

    iget-object v2, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-interface {v1, v0, v2}, Lorg/zbus/mq/Consumer$ConsumerHandler;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/mq/Consumer;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 252
    :try_start_3
    invoke-static {}, Lorg/zbus/mq/Consumer;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_2

    :catch_2
    move-exception v0

    .line 226
    iget-object v1, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v1}, Lorg/zbus/mq/Consumer;->access$100(Lorg/zbus/mq/Consumer;)Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 227
    iget-object v1, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v1}, Lorg/zbus/mq/Consumer;->access$100(Lorg/zbus/mq/Consumer;)Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;

    move-result-object v1

    iget-object v2, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-interface {v1, v0, v2}, Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;->onException(Ljava/lang/Exception;Lorg/zbus/mq/Consumer;)V

    goto :goto_1

    .line 230
    :cond_2
    throw v0

    .line 223
    :catch_3
    iget-object v0, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-virtual {v0}, Lorg/zbus/mq/Consumer;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    :goto_1
    return-void

    .line 257
    :goto_2
    iget-object v1, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v1}, Lorg/zbus/mq/Consumer;->access$100(Lorg/zbus/mq/Consumer;)Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 258
    iget-object v1, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-static {v1}, Lorg/zbus/mq/Consumer;->access$100(Lorg/zbus/mq/Consumer;)Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;

    move-result-object v1

    iget-object v2, p0, Lorg/zbus/mq/Consumer$1;->this$0:Lorg/zbus/mq/Consumer;

    invoke-interface {v1, v0, v2}, Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;->onException(Ljava/lang/Exception;Lorg/zbus/mq/Consumer;)V

    goto/16 :goto_0

    .line 260
    :cond_3
    invoke-static {}, Lorg/zbus/mq/Consumer;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_0
.end method
