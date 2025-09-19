.class public abstract Lredis/clients/jedis/JedisClusterConnectionHandler;
.super Ljava/lang/Object;
.source "JedisClusterConnectionHandler.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field protected final cache:Lredis/clients/jedis/JedisClusterInfoCache;


# direct methods
.method public constructor <init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;)V
    .locals 1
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

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lredis/clients/jedis/JedisClusterInfoCache;

    invoke-direct {v0, p2, p3, p4, p5}, Lredis/clients/jedis/JedisClusterInfoCache;-><init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;)V

    iput-object v0, p0, Lredis/clients/jedis/JedisClusterConnectionHandler;->cache:Lredis/clients/jedis/JedisClusterInfoCache;

    .line 17
    invoke-direct {p0, p1, p2, p5}, Lredis/clients/jedis/JedisClusterConnectionHandler;->initializeSlotsCache(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/lang/String;)V

    return-void
.end method

.method private initializeSlotsCache(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 33
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lredis/clients/jedis/HostAndPort;

    .line 34
    new-instance v0, Lredis/clients/jedis/Jedis;

    invoke-virtual {p2}, Lredis/clients/jedis/HostAndPort;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lredis/clients/jedis/HostAndPort;->getPort()I

    move-result p2

    invoke-direct {v0, v1, p2}, Lredis/clients/jedis/Jedis;-><init>(Ljava/lang/String;I)V

    if-eqz p3, :cond_0

    .line 36
    invoke-virtual {v0, p3}, Lredis/clients/jedis/Jedis;->auth(Ljava/lang/String;)Ljava/lang/String;

    .line 39
    :cond_0
    :try_start_0
    iget-object p2, p0, Lredis/clients/jedis/JedisClusterConnectionHandler;->cache:Lredis/clients/jedis/JedisClusterInfoCache;

    invoke-virtual {p2, v0}, Lredis/clients/jedis/JedisClusterInfoCache;->discoverClusterNodesAndSlots(Lredis/clients/jedis/Jedis;)V
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    invoke-virtual {v0}, Lredis/clients/jedis/Jedis;->close()V

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Lredis/clients/jedis/Jedis;->close()V

    throw p1

    :catch_0
    invoke-virtual {v0}, Lredis/clients/jedis/Jedis;->close()V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 61
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterConnectionHandler;->cache:Lredis/clients/jedis/JedisClusterInfoCache;

    invoke-virtual {v0}, Lredis/clients/jedis/JedisClusterInfoCache;->reset()V

    return-void
.end method

.method abstract getConnection()Lredis/clients/jedis/Jedis;
.end method

.method public getConnectionFromNode(Lredis/clients/jedis/HostAndPort;)Lredis/clients/jedis/Jedis;
    .locals 1

    .line 25
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterConnectionHandler;->cache:Lredis/clients/jedis/JedisClusterInfoCache;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisClusterInfoCache;->setupNodeIfNotExist(Lredis/clients/jedis/HostAndPort;)Lredis/clients/jedis/JedisPool;

    move-result-object p1

    invoke-virtual {p1}, Lredis/clients/jedis/JedisPool;->getResource()Lredis/clients/jedis/Jedis;

    move-result-object p1

    return-object p1
.end method

.method abstract getConnectionFromSlot(I)Lredis/clients/jedis/Jedis;
.end method

.method public getNodes()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/JedisPool;",
            ">;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterConnectionHandler;->cache:Lredis/clients/jedis/JedisClusterInfoCache;

    invoke-virtual {v0}, Lredis/clients/jedis/JedisClusterInfoCache;->getNodes()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public renewSlotCache()V
    .locals 2

    .line 52
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterConnectionHandler;->cache:Lredis/clients/jedis/JedisClusterInfoCache;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lredis/clients/jedis/JedisClusterInfoCache;->renewClusterSlots(Lredis/clients/jedis/Jedis;)V

    return-void
.end method

.method public renewSlotCache(Lredis/clients/jedis/Jedis;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterConnectionHandler;->cache:Lredis/clients/jedis/JedisClusterInfoCache;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisClusterInfoCache;->renewClusterSlots(Lredis/clients/jedis/Jedis;)V

    return-void
.end method
