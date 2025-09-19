.class Lredis/clients/jedis/ShardedJedisPool$ShardedJedisFactory;
.super Ljava/lang/Object;
.source "ShardedJedisPool.java"

# interfaces
.implements Lorg/apache/commons/pool2/PooledObjectFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lredis/clients/jedis/ShardedJedisPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ShardedJedisFactory"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/apache/commons/pool2/PooledObjectFactory<",
        "Lredis/clients/jedis/ShardedJedis;",
        ">;"
    }
.end annotation


# instance fields
.field private algo:Lredis/clients/util/Hashing;

.field private keyTagPattern:Ljava/util/regex/Pattern;

.field private shards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisShardInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisShardInfo;",
            ">;",
            "Lredis/clients/util/Hashing;",
            "Ljava/util/regex/Pattern;",
            ")V"
        }
    .end annotation

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lredis/clients/jedis/ShardedJedisPool$ShardedJedisFactory;->shards:Ljava/util/List;

    .line 76
    iput-object p2, p0, Lredis/clients/jedis/ShardedJedisPool$ShardedJedisFactory;->algo:Lredis/clients/util/Hashing;

    .line 77
    iput-object p3, p0, Lredis/clients/jedis/ShardedJedisPool$ShardedJedisFactory;->keyTagPattern:Ljava/util/regex/Pattern;

    return-void
.end method


# virtual methods
.method public activateObject(Lorg/apache/commons/pool2/PooledObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/PooledObject<",
            "Lredis/clients/jedis/ShardedJedis;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method public destroyObject(Lorg/apache/commons/pool2/PooledObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/PooledObject<",
            "Lredis/clients/jedis/ShardedJedis;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    invoke-interface {p1}, Lorg/apache/commons/pool2/PooledObject;->getObject()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ShardedJedis;

    .line 89
    invoke-virtual {p1}, Lredis/clients/jedis/ShardedJedis;->getAllShards()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 92
    :try_start_0
    invoke-virtual {v0}, Lredis/clients/jedis/Jedis;->quit()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 96
    :catch_0
    :try_start_1
    invoke-virtual {v0}, Lredis/clients/jedis/Jedis;->disconnect()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    nop

    goto :goto_0

    :cond_0
    return-void
.end method

.method public makeObject()Lorg/apache/commons/pool2/PooledObject;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/pool2/PooledObject<",
            "Lredis/clients/jedis/ShardedJedis;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 82
    new-instance v0, Lredis/clients/jedis/ShardedJedis;

    iget-object v1, p0, Lredis/clients/jedis/ShardedJedisPool$ShardedJedisFactory;->shards:Ljava/util/List;

    iget-object v2, p0, Lredis/clients/jedis/ShardedJedisPool$ShardedJedisFactory;->algo:Lredis/clients/util/Hashing;

    iget-object v3, p0, Lredis/clients/jedis/ShardedJedisPool$ShardedJedisFactory;->keyTagPattern:Ljava/util/regex/Pattern;

    invoke-direct {v0, v1, v2, v3}, Lredis/clients/jedis/ShardedJedis;-><init>(Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V

    .line 83
    new-instance v1, Lorg/apache/commons/pool2/impl/DefaultPooledObject;

    invoke-direct {v1, v0}, Lorg/apache/commons/pool2/impl/DefaultPooledObject;-><init>(Ljava/lang/Object;)V

    return-object v1
.end method

.method public passivateObject(Lorg/apache/commons/pool2/PooledObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/PooledObject<",
            "Lredis/clients/jedis/ShardedJedis;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method public validateObject(Lorg/apache/commons/pool2/PooledObject;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/PooledObject<",
            "Lredis/clients/jedis/ShardedJedis;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    .line 106
    :try_start_0
    invoke-interface {p1}, Lorg/apache/commons/pool2/PooledObject;->getObject()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ShardedJedis;

    .line 107
    invoke-virtual {p1}, Lredis/clients/jedis/ShardedJedis;->getAllShards()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lredis/clients/jedis/Jedis;

    .line 108
    invoke-virtual {v1}, Lredis/clients/jedis/Jedis;->ping()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PONG"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    return v0

    :cond_1
    const/4 p1, 0x1

    return p1

    :catch_0
    return v0
.end method
