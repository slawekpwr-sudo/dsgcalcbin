.class public Lredis/clients/jedis/JedisSentinelPool$MasterListener;
.super Ljava/lang/Thread;
.source "JedisSentinelPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lredis/clients/jedis/JedisSentinelPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "MasterListener"
.end annotation


# instance fields
.field protected host:Ljava/lang/String;

.field protected volatile j:Lredis/clients/jedis/Jedis;

.field protected masterName:Ljava/lang/String;

.field protected port:I

.field protected running:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected subscribeRetryWaitTimeMillis:J

.field final synthetic this$0:Lredis/clients/jedis/JedisSentinelPool;


# direct methods
.method protected constructor <init>(Lredis/clients/jedis/JedisSentinelPool;)V
    .locals 2

    .line 260
    iput-object p1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const-wide/16 v0, 0x1388

    .line 256
    iput-wide v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->subscribeRetryWaitTimeMillis:J

    .line 258
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/JedisSentinelPool;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    .line 263
    iput-object p1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    const/4 p1, 0x3

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p1, v0

    const/4 v1, 0x1

    aput-object p3, p1, v1

    .line 264
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, p1, v2

    const-string v1, "MasterListener-%s-[%s:%d]"

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const-wide/16 v1, 0x1388

    .line 256
    iput-wide v1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->subscribeRetryWaitTimeMillis:J

    .line 258
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 265
    iput-object p2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->masterName:Ljava/lang/String;

    .line 266
    iput-object p3, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->host:Ljava/lang/String;

    .line 267
    iput p4, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->port:I

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/JedisSentinelPool;Ljava/lang/String;Ljava/lang/String;IJ)V
    .locals 0

    .line 272
    invoke-direct {p0, p1, p2, p3, p4}, Lredis/clients/jedis/JedisSentinelPool$MasterListener;-><init>(Lredis/clients/jedis/JedisSentinelPool;Ljava/lang/String;Ljava/lang/String;I)V

    .line 273
    iput-wide p5, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->subscribeRetryWaitTimeMillis:J

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 279
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 281
    :goto_0
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 283
    new-instance v0, Lredis/clients/jedis/Jedis;

    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->host:Ljava/lang/String;

    iget v2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->port:I

    invoke-direct {v0, v1, v2}, Lredis/clients/jedis/Jedis;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->j:Lredis/clients/jedis/Jedis;

    .line 287
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 328
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->j:Lredis/clients/jedis/Jedis;

    invoke-virtual {v0}, Lredis/clients/jedis/Jedis;->close()V

    goto/16 :goto_3

    .line 291
    :cond_0
    :try_start_1
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->j:Lredis/clients/jedis/Jedis;

    new-instance v1, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;

    invoke-direct {v1, p0}, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;-><init>(Lredis/clients/jedis/JedisSentinelPool$MasterListener;)V

    const-string v2, "+switch-master"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lredis/clients/jedis/Jedis;->subscribe(Lredis/clients/jedis/JedisPubSub;[Ljava/lang/String;)V
    :try_end_1
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 328
    :goto_1
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->j:Lredis/clients/jedis/Jedis;

    invoke-virtual {v0}, Lredis/clients/jedis/Jedis;->close()V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 316
    :try_start_2
    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v2, ":"

    if-eqz v1, :cond_1

    .line 317
    :try_start_3
    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    iget-object v1, v1, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Lost connection to Sentinel at "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->host:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->port:I

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". Sleeping 5000ms and retrying."

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 320
    :try_start_4
    iget-wide v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->subscribeRetryWaitTimeMillis:J

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 322
    :try_start_5
    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    iget-object v1, v1, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v3, "Sleep interrupted: "

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 325
    :cond_1
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    iget-object v0, v0, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsubscribing from Sentinel at "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->host:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->port:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    .line 328
    :goto_2
    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->j:Lredis/clients/jedis/Jedis;

    invoke-virtual {v1}, Lredis/clients/jedis/Jedis;->close()V

    throw v0

    :cond_2
    :goto_3
    return-void
.end method

.method public shutdown()V
    .locals 4

    .line 335
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    iget-object v0, v0, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Shutting down listener on "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->host:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->port:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 336
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 338
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->j:Lredis/clients/jedis/Jedis;

    if-eqz v0, :cond_0

    .line 339
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->j:Lredis/clients/jedis/Jedis;

    invoke-virtual {v0}, Lredis/clients/jedis/Jedis;->disconnect()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 342
    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    iget-object v1, v1, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v3, "Caught exception while shutting down: "

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method
