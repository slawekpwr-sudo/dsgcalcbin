.class Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;
.super Lredis/clients/jedis/JedisPubSub;
.source "JedisSentinelPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisSentinelPool$MasterListener;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisSentinelPool$MasterListener;)V
    .locals 0

    .line 291
    iput-object p1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    invoke-direct {p0}, Lredis/clients/jedis/JedisPubSub;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 294
    iget-object p1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget-object p1, p1, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    iget-object p1, p1, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sentinel "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget-object v1, v1, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget v2, v2, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->port:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " published: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    const-string p1, " "

    .line 296
    invoke-virtual {p2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 298
    array-length v0, p1

    const/4 v2, 0x3

    if-le v0, v2, :cond_1

    .line 300
    iget-object p2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget-object p2, p2, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->masterName:Ljava/lang/String;

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 301
    iget-object p2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget-object p2, p2, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget-object v1, v1, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    aget-object v2, p1, v2

    aput-object v2, v3, v0

    const/4 v0, 0x1

    const/4 v2, 0x4

    aget-object p1, p1, v2

    aput-object p1, v3, v0

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {v1, p1}, Lredis/clients/jedis/JedisSentinelPool;->access$000(Lredis/clients/jedis/JedisSentinelPool;Ljava/util/List;)Lredis/clients/jedis/HostAndPort;

    move-result-object p1

    invoke-static {p2, p1}, Lredis/clients/jedis/JedisSentinelPool;->access$100(Lredis/clients/jedis/JedisSentinelPool;Lredis/clients/jedis/HostAndPort;)V

    goto :goto_0

    .line 303
    :cond_0
    iget-object p2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget-object p2, p2, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    iget-object p2, p2, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignoring message on +switch-master for master name "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p1, v0

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", our master name is "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget-object p1, p1, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->masterName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    goto :goto_0

    .line 308
    :cond_1
    iget-object p1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget-object p1, p1, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->this$0:Lredis/clients/jedis/JedisSentinelPool;

    iget-object p1, p1, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid message received on Sentinel "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget-object v2, v2, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->host:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool$MasterListener$1;->this$1:Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    iget v1, v1, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " on channel +switch-master: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/logging/Logger;->severe(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
