.class public Lredis/clients/jedis/JedisClusterInfoCache;
.super Ljava/lang/Object;
.source "JedisClusterInfoCache.java"


# static fields
.field private static final MASTER_NODE_INDEX:I = 0x2


# instance fields
.field private connectionTimeout:I

.field private final nodes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/JedisPool;",
            ">;"
        }
    .end annotation
.end field

.field private password:Ljava/lang/String;

.field private final poolConfig:Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

.field private final r:Ljava/util/concurrent/locks/Lock;

.field private volatile rediscovering:Z

.field private final rwl:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field private final slots:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lredis/clients/jedis/JedisPool;",
            ">;"
        }
    .end annotation
.end field

.field private soTimeout:I

.field private final w:Ljava/util/concurrent/locks/Lock;


# direct methods
.method public constructor <init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;I)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, p2, p2, v0}, Lredis/clients/jedis/JedisClusterInfoCache;-><init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->slots:Ljava/util/Map;

    .line 25
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->rwl:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 26
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->rwl:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    iput-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    .line 27
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->rwl:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    iput-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    .line 43
    iput-object p1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->poolConfig:Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    .line 44
    iput p2, p0, Lredis/clients/jedis/JedisClusterInfoCache;->connectionTimeout:I

    .line 45
    iput p3, p0, Lredis/clients/jedis/JedisClusterInfoCache;->soTimeout:I

    .line 46
    iput-object p4, p0, Lredis/clients/jedis/JedisClusterInfoCache;->password:Ljava/lang/String;

    return-void
.end method

.method private discoverClusterSlots(Lredis/clients/jedis/Jedis;)V
    .locals 3

    .line 122
    invoke-virtual {p1}, Lredis/clients/jedis/Jedis;->clusterSlots()Ljava/util/List;

    move-result-object p1

    .line 123
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->slots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 125
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 126
    check-cast v0, Ljava/util/List;

    .line 128
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-gt v1, v2, :cond_0

    goto :goto_0

    .line 132
    :cond_0
    invoke-direct {p0, v0}, Lredis/clients/jedis/JedisClusterInfoCache;->getAssignedSlotArray(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 135
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 136
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 141
    :cond_1
    invoke-direct {p0, v0}, Lredis/clients/jedis/JedisClusterInfoCache;->generateHostAndPort(Ljava/util/List;)Lredis/clients/jedis/HostAndPort;

    move-result-object v0

    .line 142
    invoke-virtual {p0, v1, v0}, Lredis/clients/jedis/JedisClusterInfoCache;->assignSlotsToNode(Ljava/util/List;Lredis/clients/jedis/HostAndPort;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private generateHostAndPort(Ljava/util/List;)Lredis/clients/jedis/HostAndPort;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Lredis/clients/jedis/HostAndPort;"
        }
    .end annotation

    .line 147
    new-instance v0, Lredis/clients/jedis/HostAndPort;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    check-cast v1, [B

    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 148
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->intValue()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lredis/clients/jedis/HostAndPort;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method private getAssignedSlotArray(Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 297
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 298
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    :goto_0
    const/4 v2, 0x1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 299
    invoke-virtual {v2}, Ljava/lang/Long;->intValue()I

    move-result v2

    if-gt v1, v2, :cond_0

    .line 300
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static getNodeKey(Lredis/clients/jedis/Client;)Ljava/lang/String;
    .locals 2

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lredis/clients/jedis/Client;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lredis/clients/jedis/Client;->getPort()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNodeKey(Lredis/clients/jedis/HostAndPort;)Ljava/lang/String;
    .locals 2

    .line 285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lredis/clients/jedis/HostAndPort;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lredis/clients/jedis/HostAndPort;->getPort()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNodeKey(Lredis/clients/jedis/Jedis;)Ljava/lang/String;
    .locals 0

    .line 293
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->getClient()Lredis/clients/jedis/Client;

    move-result-object p0

    invoke-static {p0}, Lredis/clients/jedis/JedisClusterInfoCache;->getNodeKey(Lredis/clients/jedis/Client;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public assignSlotToNode(ILredis/clients/jedis/HostAndPort;)V
    .locals 1

    .line 203
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 205
    :try_start_0
    invoke-virtual {p0, p2}, Lredis/clients/jedis/JedisClusterInfoCache;->setupNodeIfNotExist(Lredis/clients/jedis/HostAndPort;)Lredis/clients/jedis/JedisPool;

    move-result-object p2

    .line 206
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->slots:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    iget-object p1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1
.end method

.method public assignSlotsToNode(Ljava/util/List;Lredis/clients/jedis/HostAndPort;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lredis/clients/jedis/HostAndPort;",
            ")V"
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 215
    :try_start_0
    invoke-virtual {p0, p2}, Lredis/clients/jedis/JedisClusterInfoCache;->setupNodeIfNotExist(Lredis/clients/jedis/HostAndPort;)Lredis/clients/jedis/JedisPool;

    move-result-object p2

    .line 216
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 217
    iget-object v1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->slots:Ljava/util/Map;

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 220
    :cond_0
    iget-object p1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1
.end method

.method public discoverClusterNodesAndSlots(Lredis/clients/jedis/Jedis;)V
    .locals 7

    .line 50
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 53
    :try_start_0
    invoke-virtual {p0}, Lredis/clients/jedis/JedisClusterInfoCache;->reset()V

    .line 54
    invoke-virtual {p1}, Lredis/clients/jedis/Jedis;->clusterSlots()Ljava/util/List;

    move-result-object p1

    .line 56
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 57
    check-cast v0, Ljava/util/List;

    .line 59
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-gt v1, v2, :cond_1

    goto :goto_0

    .line 63
    :cond_1
    invoke-direct {p0, v0}, Lredis/clients/jedis/JedisClusterInfoCache;->getAssignedSlotArray(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 66
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x2

    :goto_1
    if-ge v4, v3, :cond_0

    .line 68
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 69
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-gtz v6, :cond_2

    goto :goto_2

    .line 73
    :cond_2
    invoke-direct {p0, v5}, Lredis/clients/jedis/JedisClusterInfoCache;->generateHostAndPort(Ljava/util/List;)Lredis/clients/jedis/HostAndPort;

    move-result-object v5

    .line 74
    invoke-virtual {p0, v5}, Lredis/clients/jedis/JedisClusterInfoCache;->setupNodeIfNotExist(Lredis/clients/jedis/HostAndPort;)Lredis/clients/jedis/JedisPool;

    if-ne v4, v2, :cond_3

    .line 76
    invoke-virtual {p0, v1, v5}, Lredis/clients/jedis/JedisClusterInfoCache;->assignSlotsToNode(Ljava/util/List;Lredis/clients/jedis/HostAndPort;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 81
    :cond_4
    iget-object p1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1
.end method

.method public getNode(Ljava/lang/String;)Lredis/clients/jedis/JedisPool;
    .locals 1

    .line 225
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 227
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/JedisPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1
.end method

.method public getNodes()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/JedisPool;",
            ">;"
        }
    .end annotation

    .line 243
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 245
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 247
    iget-object v1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method

.method public getShuffledNodesPool()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisPool;",
            ">;"
        }
    .end annotation

    .line 252
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 254
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 255
    invoke-static {v0}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 258
    iget-object v1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method

.method public getSlotPool(I)Lredis/clients/jedis/JedisPool;
    .locals 1

    .line 234
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 236
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->slots:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/JedisPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 238
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1
.end method

.method public renewClusterSlots(Lredis/clients/jedis/Jedis;)V
    .locals 3

    .line 87
    iget-boolean v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->rediscovering:Z

    if-nez v0, :cond_5

    const/4 v0, 0x0

    .line 89
    :try_start_0
    iget-object v1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x1

    .line 90
    iput-boolean v1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->rediscovering:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_1

    .line 94
    :try_start_1
    invoke-direct {p0, p1}, Lredis/clients/jedis/JedisClusterInfoCache;->discoverClusterSlots(Lredis/clients/jedis/Jedis;)V
    :try_end_1
    .catch Lredis/clients/jedis/exceptions/JedisException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 115
    :cond_0
    :goto_0
    iput-boolean v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->rediscovering:Z

    .line 116
    iget-object p1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 101
    :catch_0
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Lredis/clients/jedis/JedisClusterInfoCache;->getShuffledNodesPool()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/jedis/JedisPool;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 103
    :try_start_3
    invoke-virtual {v2}, Lredis/clients/jedis/JedisPool;->getResource()Lredis/clients/jedis/Jedis;

    move-result-object p1

    .line 104
    invoke-direct {p0, p1}, Lredis/clients/jedis/JedisClusterInfoCache;->discoverClusterSlots(Lredis/clients/jedis/Jedis;)V
    :try_end_3
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p1, :cond_0

    .line 110
    :try_start_4
    invoke-virtual {p1}, Lredis/clients/jedis/Jedis;->close()V

    goto :goto_0

    :catchall_0
    move-exception v1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lredis/clients/jedis/Jedis;->close()V

    :cond_3
    throw v1

    :catch_1
    nop

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lredis/clients/jedis/Jedis;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    .line 115
    :cond_4
    iput-boolean v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->rediscovering:Z

    .line 116
    iget-object p1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_2

    :catchall_1
    move-exception p1

    .line 115
    iput-boolean v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->rediscovering:Z

    .line 116
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1

    :cond_5
    :goto_2
    return-void
.end method

.method public reset()V
    .locals 2

    .line 266
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 268
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lredis/clients/jedis/JedisPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 271
    :try_start_1
    invoke-virtual {v1}, Lredis/clients/jedis/JedisPool;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 277
    :cond_1
    :try_start_2
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 278
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->slots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 280
    iget-object v0, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method

.method public setupNodeIfNotExist(Lredis/clients/jedis/HostAndPort;)Lredis/clients/jedis/JedisPool;
    .locals 16

    move-object/from16 v1, p0

    .line 152
    iget-object v0, v1, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 154
    :try_start_0
    invoke-static/range {p1 .. p1}, Lredis/clients/jedis/JedisClusterInfoCache;->getNodeKey(Lredis/clients/jedis/HostAndPort;)Ljava/lang/String;

    move-result-object v0

    .line 155
    iget-object v2, v1, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/jedis/JedisPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 163
    :goto_0
    iget-object v0, v1, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v2

    .line 158
    :cond_0
    :try_start_1
    new-instance v2, Lredis/clients/jedis/JedisPool;

    iget-object v4, v1, Lredis/clients/jedis/JedisClusterInfoCache;->poolConfig:Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    invoke-virtual/range {p1 .. p1}, Lredis/clients/jedis/HostAndPort;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lredis/clients/jedis/HostAndPort;->getPort()I

    move-result v6

    iget v7, v1, Lredis/clients/jedis/JedisClusterInfoCache;->connectionTimeout:I

    iget v8, v1, Lredis/clients/jedis/JedisClusterInfoCache;->soTimeout:I

    iget-object v9, v1, Lredis/clients/jedis/JedisClusterInfoCache;->password:Ljava/lang/String;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v15}, Lredis/clients/jedis/JedisPool;-><init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/lang/String;IIILjava/lang/String;ILjava/lang/String;ZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    .line 160
    iget-object v3, v1, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 163
    iget-object v2, v1, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method

.method public setupNodeIfNotExist(Lredis/clients/jedis/HostAndPort;Z)Lredis/clients/jedis/JedisPool;
    .locals 16

    move-object/from16 v1, p0

    .line 168
    iget-object v0, v1, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 170
    :try_start_0
    invoke-static/range {p1 .. p1}, Lredis/clients/jedis/JedisClusterInfoCache;->getNodeKey(Lredis/clients/jedis/HostAndPort;)Ljava/lang/String;

    move-result-object v0

    .line 171
    iget-object v2, v1, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/jedis/JedisPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 179
    :goto_0
    iget-object v0, v1, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v2

    .line 174
    :cond_0
    :try_start_1
    new-instance v2, Lredis/clients/jedis/JedisPool;

    iget-object v4, v1, Lredis/clients/jedis/JedisClusterInfoCache;->poolConfig:Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    invoke-virtual/range {p1 .. p1}, Lredis/clients/jedis/HostAndPort;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lredis/clients/jedis/HostAndPort;->getPort()I

    move-result v6

    iget v7, v1, Lredis/clients/jedis/JedisClusterInfoCache;->connectionTimeout:I

    iget v8, v1, Lredis/clients/jedis/JedisClusterInfoCache;->soTimeout:I

    iget-object v9, v1, Lredis/clients/jedis/JedisClusterInfoCache;->password:Ljava/lang/String;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v3, v2

    move/from16 v12, p2

    invoke-direct/range {v3 .. v15}, Lredis/clients/jedis/JedisPool;-><init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/lang/String;IIILjava/lang/String;ILjava/lang/String;ZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    .line 176
    iget-object v3, v1, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 179
    iget-object v2, v1, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method

.method public setupNodeIfNotExist(Lredis/clients/jedis/HostAndPort;ZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)Lredis/clients/jedis/JedisPool;
    .locals 16

    move-object/from16 v1, p0

    .line 185
    iget-object v0, v1, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 187
    :try_start_0
    invoke-static/range {p1 .. p1}, Lredis/clients/jedis/JedisClusterInfoCache;->getNodeKey(Lredis/clients/jedis/HostAndPort;)Ljava/lang/String;

    move-result-object v0

    .line 188
    iget-object v2, v1, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/jedis/JedisPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 197
    :goto_0
    iget-object v0, v1, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v2

    .line 191
    :cond_0
    :try_start_1
    new-instance v2, Lredis/clients/jedis/JedisPool;

    iget-object v4, v1, Lredis/clients/jedis/JedisClusterInfoCache;->poolConfig:Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    invoke-virtual/range {p1 .. p1}, Lredis/clients/jedis/HostAndPort;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lredis/clients/jedis/HostAndPort;->getPort()I

    move-result v6

    iget v7, v1, Lredis/clients/jedis/JedisClusterInfoCache;->connectionTimeout:I

    iget v8, v1, Lredis/clients/jedis/JedisClusterInfoCache;->soTimeout:I

    iget-object v9, v1, Lredis/clients/jedis/JedisClusterInfoCache;->password:Ljava/lang/String;

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v3, v2

    move/from16 v12, p2

    move-object/from16 v13, p3

    move-object/from16 v14, p4

    move-object/from16 v15, p5

    invoke-direct/range {v3 .. v15}, Lredis/clients/jedis/JedisPool;-><init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/lang/String;IIILjava/lang/String;ILjava/lang/String;ZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    .line 194
    iget-object v3, v1, Lredis/clients/jedis/JedisClusterInfoCache;->nodes:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 197
    iget-object v2, v1, Lredis/clients/jedis/JedisClusterInfoCache;->w:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method
