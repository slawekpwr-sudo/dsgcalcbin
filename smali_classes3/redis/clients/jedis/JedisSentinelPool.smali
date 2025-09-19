.class public Lredis/clients/jedis/JedisSentinelPool;
.super Lredis/clients/util/Pool;
.source "JedisSentinelPool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lredis/clients/jedis/JedisSentinelPool$MasterListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/util/Pool<",
        "Lredis/clients/jedis/Jedis;",
        ">;"
    }
.end annotation


# instance fields
.field protected clientName:Ljava/lang/String;

.field protected connectionTimeout:I

.field private volatile currentHostMaster:Lredis/clients/jedis/HostAndPort;

.field protected database:I

.field private volatile factory:Lredis/clients/jedis/JedisFactory;

.field protected log:Ljava/util/logging/Logger;

.field protected masterListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lredis/clients/jedis/JedisSentinelPool$MasterListener;",
            ">;"
        }
    .end annotation
.end field

.field protected password:Ljava/lang/String;

.field protected poolConfig:Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

.field protected soTimeout:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 44
    new-instance v3, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    invoke-direct {v3}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;-><init>()V

    const/16 v4, 0x7d0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisSentinelPool;-><init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;ILjava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 49
    new-instance v3, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    invoke-direct {v3}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;-><init>()V

    const/16 v4, 0x7d0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisSentinelPool;-><init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            ")V"
        }
    .end annotation

    const/16 v4, 0x7d0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 39
    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisSentinelPool;-><init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;ILjava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;I)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "I)V"
        }
    .end annotation

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 59
    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisSentinelPool;-><init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;ILjava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;I)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "II",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    move/from16 v7, p7

    .line 82
    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisSentinelPool;-><init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;ILjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "II",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 87
    invoke-direct {p0}, Lredis/clients/util/Pool;-><init>()V

    const/16 v0, 0x7d0

    .line 21
    iput v0, p0, Lredis/clients/jedis/JedisSentinelPool;->connectionTimeout:I

    .line 22
    iput v0, p0, Lredis/clients/jedis/JedisSentinelPool;->soTimeout:I

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lredis/clients/jedis/JedisSentinelPool;->database:I

    .line 30
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->masterListeners:Ljava/util/Set;

    .line 32
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    iput-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    .line 88
    iput-object p3, p0, Lredis/clients/jedis/JedisSentinelPool;->poolConfig:Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    .line 89
    iput p4, p0, Lredis/clients/jedis/JedisSentinelPool;->connectionTimeout:I

    .line 90
    iput p5, p0, Lredis/clients/jedis/JedisSentinelPool;->soTimeout:I

    .line 91
    iput-object p6, p0, Lredis/clients/jedis/JedisSentinelPool;->password:Ljava/lang/String;

    .line 92
    iput p7, p0, Lredis/clients/jedis/JedisSentinelPool;->database:I

    .line 93
    iput-object p8, p0, Lredis/clients/jedis/JedisSentinelPool;->clientName:Ljava/lang/String;

    .line 95
    invoke-direct {p0, p2, p1}, Lredis/clients/jedis/JedisSentinelPool;->initSentinels(Ljava/util/Set;Ljava/lang/String;)Lredis/clients/jedis/HostAndPort;

    move-result-object p1

    .line 96
    invoke-direct {p0, p1}, Lredis/clients/jedis/JedisSentinelPool;->initPool(Lredis/clients/jedis/HostAndPort;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;ILjava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    .line 54
    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisSentinelPool;-><init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;ILjava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;ILjava/lang/String;I)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "I",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p4

    move-object v6, p5

    move v7, p6

    .line 70
    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisSentinelPool;-><init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;ILjava/lang/String;ILjava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "I",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p4

    move-object v6, p5

    move v7, p6

    move-object/from16 v8, p7

    .line 76
    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisSentinelPool;-><init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/16 v4, 0x7d0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 64
    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisSentinelPool;-><init>(Ljava/lang/String;Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lredis/clients/jedis/JedisSentinelPool;Ljava/util/List;)Lredis/clients/jedis/HostAndPort;
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lredis/clients/jedis/JedisSentinelPool;->toHostAndPort(Ljava/util/List;)Lredis/clients/jedis/HostAndPort;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lredis/clients/jedis/JedisSentinelPool;Lredis/clients/jedis/HostAndPort;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lredis/clients/jedis/JedisSentinelPool;->initPool(Lredis/clients/jedis/HostAndPort;)V

    return-void
.end method

.method private initPool(Lredis/clients/jedis/HostAndPort;)V
    .locals 13

    .line 112
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->currentHostMaster:Lredis/clients/jedis/HostAndPort;

    invoke-virtual {p1, v0}, Lredis/clients/jedis/HostAndPort;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 113
    iput-object p1, p0, Lredis/clients/jedis/JedisSentinelPool;->currentHostMaster:Lredis/clients/jedis/HostAndPort;

    .line 114
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->factory:Lredis/clients/jedis/JedisFactory;

    if-nez v0, :cond_0

    .line 115
    new-instance v0, Lredis/clients/jedis/JedisFactory;

    invoke-virtual {p1}, Lredis/clients/jedis/HostAndPort;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lredis/clients/jedis/HostAndPort;->getPort()I

    move-result v3

    iget v4, p0, Lredis/clients/jedis/JedisSentinelPool;->connectionTimeout:I

    iget v5, p0, Lredis/clients/jedis/JedisSentinelPool;->soTimeout:I

    iget-object v6, p0, Lredis/clients/jedis/JedisSentinelPool;->password:Ljava/lang/String;

    iget v7, p0, Lredis/clients/jedis/JedisSentinelPool;->database:I

    iget-object v8, p0, Lredis/clients/jedis/JedisSentinelPool;->clientName:Ljava/lang/String;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v12}, Lredis/clients/jedis/JedisFactory;-><init>(Ljava/lang/String;IIILjava/lang/String;ILjava/lang/String;ZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    iput-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->factory:Lredis/clients/jedis/JedisFactory;

    .line 117
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->poolConfig:Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool;->factory:Lredis/clients/jedis/JedisFactory;

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/JedisSentinelPool;->initPool(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Lorg/apache/commons/pool2/PooledObjectFactory;)V

    goto :goto_0

    .line 119
    :cond_0
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->factory:Lredis/clients/jedis/JedisFactory;

    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool;->currentHostMaster:Lredis/clients/jedis/HostAndPort;

    invoke-virtual {v0, v1}, Lredis/clients/jedis/JedisFactory;->setHostAndPort(Lredis/clients/jedis/HostAndPort;)V

    .line 124
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->clear()V

    .line 127
    :goto_0
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Created JedisPool to master at "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/logging/Logger;->info(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private initSentinels(Ljava/util/Set;Ljava/lang/String;)Lredis/clients/jedis/HostAndPort;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/HostAndPort;"
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    const-string v1, "Trying to find master from available Sentinels..."

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->info(Ljava/lang/String;)V

    .line 138
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v3, v2

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 139
    invoke-static {v5}, Lredis/clients/jedis/HostAndPort;->parseString(Ljava/lang/String;)Lredis/clients/jedis/HostAndPort;

    move-result-object v5

    .line 141
    iget-object v6, p0, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Connecting to Sentinel "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 145
    :try_start_0
    new-instance v6, Lredis/clients/jedis/Jedis;

    invoke-virtual {v5}, Lredis/clients/jedis/HostAndPort;->getHost()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lredis/clients/jedis/HostAndPort;->getPort()I

    move-result v8

    invoke-direct {v6, v7, v8}, Lredis/clients/jedis/Jedis;-><init>(Ljava/lang/String;I)V
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 147
    :try_start_1
    invoke-virtual {v6, p2}, Lredis/clients/jedis/Jedis;->sentinelGetMasterAddrByName(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4
    :try_end_1
    .catch Lredis/clients/jedis/exceptions/JedisException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v4, :cond_1

    .line 152
    :try_start_2
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x2

    if-eq v7, v8, :cond_0

    goto :goto_1

    .line 158
    :cond_0
    invoke-direct {p0, v4}, Lredis/clients/jedis/JedisSentinelPool;->toHostAndPort(Ljava/util/List;)Lredis/clients/jedis/HostAndPort;

    move-result-object v3

    .line 159
    iget-object v4, p0, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Found Redis master at "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V
    :try_end_2
    .catch Lredis/clients/jedis/exceptions/JedisException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 168
    invoke-virtual {v6}, Lredis/clients/jedis/Jedis;->close()V

    const/4 v4, 0x1

    goto/16 :goto_4

    .line 153
    :cond_1
    :goto_1
    :try_start_3
    iget-object v4, p0, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Can not get master addr, master name: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ". Sentinel: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V
    :try_end_3
    .catch Lredis/clients/jedis/exceptions/JedisException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 168
    invoke-virtual {v6}, Lredis/clients/jedis/Jedis;->close()V

    const/4 v4, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception v4

    const/4 v7, 0x1

    goto :goto_2

    :catch_1
    move-exception v7

    move-object v11, v7

    move v7, v4

    move-object v4, v11

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v6, v2

    goto :goto_3

    :catch_2
    move-exception v6

    move v7, v4

    move-object v4, v6

    move-object v6, v2

    .line 164
    :goto_2
    :try_start_4
    iget-object v8, p0, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Cannot get master address from sentinel running @ "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ". Reason: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ". Trying next one."

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v6, :cond_2

    .line 168
    invoke-virtual {v6}, Lredis/clients/jedis/Jedis;->close()V

    :cond_2
    move v4, v7

    goto/16 :goto_0

    :catchall_1
    move-exception p1

    :goto_3
    if-eqz v6, :cond_3

    invoke-virtual {v6}, Lredis/clients/jedis/Jedis;->close()V

    :cond_3
    throw p1

    :cond_4
    :goto_4
    if-nez v3, :cond_6

    if-eqz v4, :cond_5

    .line 177
    new-instance p1, Lredis/clients/jedis/exceptions/JedisException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Can connect to sentinel, but "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " seems to be not monitored..."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 180
    :cond_5
    new-instance p1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "All sentinels down, cannot determine where is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " master is running..."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 185
    :cond_6
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->log:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Redis master running at "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", starting Sentinel listeners..."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/logging/Logger;->info(Ljava/lang/String;)V

    .line 187
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 188
    invoke-static {v0}, Lredis/clients/jedis/HostAndPort;->parseString(Ljava/lang/String;)Lredis/clients/jedis/HostAndPort;

    move-result-object v0

    .line 189
    new-instance v2, Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    invoke-virtual {v0}, Lredis/clients/jedis/HostAndPort;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lredis/clients/jedis/HostAndPort;->getPort()I

    move-result v0

    invoke-direct {v2, p0, p2, v4, v0}, Lredis/clients/jedis/JedisSentinelPool$MasterListener;-><init>(Lredis/clients/jedis/JedisSentinelPool;Ljava/lang/String;Ljava/lang/String;I)V

    .line 191
    invoke-virtual {v2, v1}, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->setDaemon(Z)V

    .line 192
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->masterListeners:Ljava/util/Set;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 193
    invoke-virtual {v2}, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->start()V

    goto :goto_5

    :cond_7
    return-object v3
.end method

.method private toHostAndPort(Ljava/util/List;)Lredis/clients/jedis/HostAndPort;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lredis/clients/jedis/HostAndPort;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 200
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    .line 201
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 203
    new-instance v1, Lredis/clients/jedis/HostAndPort;

    invoke-direct {v1, v0, p1}, Lredis/clients/jedis/HostAndPort;-><init>(Ljava/lang/String;I)V

    return-object v1
.end method


# virtual methods
.method public destroy()V
    .locals 2

    .line 100
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->masterListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lredis/clients/jedis/JedisSentinelPool$MasterListener;

    .line 101
    invoke-virtual {v1}, Lredis/clients/jedis/JedisSentinelPool$MasterListener;->shutdown()V

    goto :goto_0

    .line 104
    :cond_0
    invoke-super {p0}, Lredis/clients/util/Pool;->destroy()V

    return-void
.end method

.method public getCurrentHostMaster()Lredis/clients/jedis/HostAndPort;
    .locals 1

    .line 108
    iget-object v0, p0, Lredis/clients/jedis/JedisSentinelPool;->currentHostMaster:Lredis/clients/jedis/HostAndPort;

    return-object v0
.end method

.method public bridge synthetic getResource()Ljava/lang/Object;
    .locals 1

    .line 17
    invoke-virtual {p0}, Lredis/clients/jedis/JedisSentinelPool;->getResource()Lredis/clients/jedis/Jedis;

    move-result-object v0

    return-object v0
.end method

.method public getResource()Lredis/clients/jedis/Jedis;
    .locals 5

    .line 209
    :goto_0
    invoke-super {p0}, Lredis/clients/util/Pool;->getResource()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 210
    invoke-virtual {v0, p0}, Lredis/clients/jedis/Jedis;->setDataSource(Lredis/clients/util/Pool;)V

    .line 213
    iget-object v1, p0, Lredis/clients/jedis/JedisSentinelPool;->currentHostMaster:Lredis/clients/jedis/HostAndPort;

    .line 214
    new-instance v2, Lredis/clients/jedis/HostAndPort;

    invoke-virtual {v0}, Lredis/clients/jedis/Jedis;->getClient()Lredis/clients/jedis/Client;

    move-result-object v3

    invoke-virtual {v3}, Lredis/clients/jedis/Client;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lredis/clients/jedis/Jedis;->getClient()Lredis/clients/jedis/Client;

    move-result-object v4

    .line 215
    invoke-virtual {v4}, Lredis/clients/jedis/Client;->getPort()I

    move-result v4

    invoke-direct {v2, v3, v4}, Lredis/clients/jedis/HostAndPort;-><init>(Ljava/lang/String;I)V

    .line 217
    invoke-virtual {v1, v2}, Lredis/clients/jedis/HostAndPort;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 221
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/JedisSentinelPool;->returnBrokenResource(Lredis/clients/jedis/Jedis;)V

    goto :goto_0
.end method

.method public bridge synthetic returnBrokenResource(Ljava/lang/Object;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 17
    check-cast p1, Lredis/clients/jedis/Jedis;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisSentinelPool;->returnBrokenResource(Lredis/clients/jedis/Jedis;)V

    return-void
.end method

.method public returnBrokenResource(Lredis/clients/jedis/Jedis;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_0

    .line 234
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisSentinelPool;->returnBrokenResourceObject(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic returnResource(Ljava/lang/Object;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 17
    check-cast p1, Lredis/clients/jedis/Jedis;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisSentinelPool;->returnResource(Lredis/clients/jedis/Jedis;)V

    return-void
.end method

.method public returnResource(Lredis/clients/jedis/Jedis;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_0

    .line 246
    invoke-virtual {p1}, Lredis/clients/jedis/Jedis;->resetState()V

    .line 247
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisSentinelPool;->returnResourceObject(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
