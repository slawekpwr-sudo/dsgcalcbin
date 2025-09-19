.class public Lredis/clients/jedis/ShardedJedisPool;
.super Lredis/clients/util/Pool;
.source "ShardedJedisPool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lredis/clients/jedis/ShardedJedisPool$ShardedJedisFactory;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/util/Pool<",
        "Lredis/clients/jedis/ShardedJedis;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisShardInfo;",
            ">;)V"
        }
    .end annotation

    .line 16
    sget-object v0, Lredis/clients/util/Hashing;->MURMUR_HASH:Lredis/clients/util/Hashing;

    invoke-direct {p0, p1, p2, v0}, Lredis/clients/jedis/ShardedJedisPool;-><init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/util/List;Lredis/clients/util/Hashing;)V

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/util/List;Ljava/util/regex/Pattern;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisShardInfo;",
            ">;",
            "Ljava/util/regex/Pattern;",
            ")V"
        }
    .end annotation

    .line 26
    sget-object v0, Lredis/clients/util/Hashing;->MURMUR_HASH:Lredis/clients/util/Hashing;

    invoke-direct {p0, p1, p2, v0, p3}, Lredis/clients/jedis/ShardedJedisPool;-><init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/util/List;Lredis/clients/util/Hashing;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisShardInfo;",
            ">;",
            "Lredis/clients/util/Hashing;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, p2, p3, v0}, Lredis/clients/jedis/ShardedJedisPool;-><init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisShardInfo;",
            ">;",
            "Lredis/clients/util/Hashing;",
            "Ljava/util/regex/Pattern;",
            ")V"
        }
    .end annotation

    .line 31
    new-instance v0, Lredis/clients/jedis/ShardedJedisPool$ShardedJedisFactory;

    invoke-direct {v0, p2, p3, p4}, Lredis/clients/jedis/ShardedJedisPool$ShardedJedisFactory;-><init>(Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V

    invoke-direct {p0, p1, v0}, Lredis/clients/util/Pool;-><init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Lorg/apache/commons/pool2/PooledObjectFactory;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic getResource()Ljava/lang/Object;
    .locals 1

    .line 14
    invoke-virtual {p0}, Lredis/clients/jedis/ShardedJedisPool;->getResource()Lredis/clients/jedis/ShardedJedis;

    move-result-object v0

    return-object v0
.end method

.method public getResource()Lredis/clients/jedis/ShardedJedis;
    .locals 1

    .line 36
    invoke-super {p0}, Lredis/clients/util/Pool;->getResource()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/ShardedJedis;

    .line 37
    invoke-virtual {v0, p0}, Lredis/clients/jedis/ShardedJedis;->setDataSource(Lredis/clients/util/Pool;)V

    return-object v0
.end method

.method public bridge synthetic returnBrokenResource(Ljava/lang/Object;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 14
    check-cast p1, Lredis/clients/jedis/ShardedJedis;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedisPool;->returnBrokenResource(Lredis/clients/jedis/ShardedJedis;)V

    return-void
.end method

.method public returnBrokenResource(Lredis/clients/jedis/ShardedJedis;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_0

    .line 49
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedisPool;->returnBrokenResourceObject(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic returnResource(Ljava/lang/Object;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 14
    check-cast p1, Lredis/clients/jedis/ShardedJedis;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedisPool;->returnResource(Lredis/clients/jedis/ShardedJedis;)V

    return-void
.end method

.method public returnResource(Lredis/clients/jedis/ShardedJedis;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_0

    .line 61
    invoke-virtual {p1}, Lredis/clients/jedis/ShardedJedis;->resetState()V

    .line 62
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedisPool;->returnResourceObject(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
