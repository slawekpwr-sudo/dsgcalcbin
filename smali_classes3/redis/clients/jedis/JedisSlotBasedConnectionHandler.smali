.class public Lredis/clients/jedis/JedisSlotBasedConnectionHandler;
.super Lredis/clients/jedis/JedisClusterConnectionHandler;
.source "JedisSlotBasedConnectionHandler.java"


# direct methods
.method public constructor <init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "I)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1, p2, p3, p3}, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;-><init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;II)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;II)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "II)V"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 20
    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisClusterConnectionHandler;-><init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "II",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 24
    invoke-direct/range {p0 .. p5}, Lredis/clients/jedis/JedisClusterConnectionHandler;-><init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getConnection()Lredis/clients/jedis/Jedis;
    .locals 4

    .line 34
    iget-object v0, p0, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;->cache:Lredis/clients/jedis/JedisClusterInfoCache;

    invoke-virtual {v0}, Lredis/clients/jedis/JedisClusterInfoCache;->getShuffledNodesPool()Ljava/util/List;

    move-result-object v0

    .line 36
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lredis/clients/jedis/JedisPool;

    const/4 v2, 0x0

    .line 39
    :try_start_0
    invoke-virtual {v1}, Lredis/clients/jedis/JedisPool;->getResource()Lredis/clients/jedis/Jedis;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 45
    :cond_1
    invoke-virtual {v2}, Lredis/clients/jedis/Jedis;->ping()Ljava/lang/String;

    move-result-object v1

    const-string v3, "pong"

    .line 47
    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v2

    .line 49
    :cond_2
    invoke-virtual {v2}, Lredis/clients/jedis/Jedis;->close()V
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    if-eqz v2, :cond_0

    .line 52
    invoke-virtual {v2}, Lredis/clients/jedis/Jedis;->close()V

    goto :goto_0

    .line 57
    :cond_3
    new-instance v0, Lredis/clients/jedis/exceptions/JedisNoReachableClusterNodeException;

    const-string v1, "No reachable node in cluster"

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisNoReachableClusterNodeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getConnectionFromSlot(I)Lredis/clients/jedis/Jedis;
    .locals 1

    .line 62
    iget-object v0, p0, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;->cache:Lredis/clients/jedis/JedisClusterInfoCache;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisClusterInfoCache;->getSlotPool(I)Lredis/clients/jedis/JedisPool;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {v0}, Lredis/clients/jedis/JedisPool;->getResource()Lredis/clients/jedis/Jedis;

    move-result-object p1

    return-object p1

    .line 68
    :cond_0
    invoke-virtual {p0}, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;->renewSlotCache()V

    .line 69
    iget-object v0, p0, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;->cache:Lredis/clients/jedis/JedisClusterInfoCache;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisClusterInfoCache;->getSlotPool(I)Lredis/clients/jedis/JedisPool;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 71
    invoke-virtual {p1}, Lredis/clients/jedis/JedisPool;->getResource()Lredis/clients/jedis/Jedis;

    move-result-object p1

    return-object p1

    .line 74
    :cond_1
    invoke-virtual {p0}, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;->getConnection()Lredis/clients/jedis/Jedis;

    move-result-object p1

    return-object p1
.end method
