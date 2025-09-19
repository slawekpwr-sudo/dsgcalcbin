.class public abstract Lredis/clients/util/Pool;
.super Ljava/lang/Object;
.source "Pool.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/io/Closeable;"
    }
.end annotation


# instance fields
.field protected internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/pool2/impl/GenericObjectPool<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Lorg/apache/commons/pool2/PooledObjectFactory;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "Lorg/apache/commons/pool2/PooledObjectFactory<",
            "TT;>;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    invoke-virtual {p0, p1, p2}, Lredis/clients/util/Pool;->initPool(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Lorg/apache/commons/pool2/PooledObjectFactory;)V

    return-void
.end method

.method private poolInactive()Z
    .locals 1

    .line 156
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method


# virtual methods
.method public addObjects(I)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 162
    :try_start_0
    iget-object v1, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v1}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->addObject()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 165
    new-instance v0, Lredis/clients/jedis/exceptions/JedisException;

    const-string v1, "Error trying to add idle objects"

    invoke-direct {v0, v1, p1}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    return-void
.end method

.method public close()V
    .locals 0

    .line 28
    invoke-virtual {p0}, Lredis/clients/util/Pool;->destroy()V

    return-void
.end method

.method protected closeInternalPool()V
    .locals 3

    .line 109
    :try_start_0
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 111
    new-instance v1, Lredis/clients/jedis/exceptions/JedisException;

    const-string v2, "Could not destroy the pool"

    invoke-direct {v1, v2, v0}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public destroy()V
    .locals 0

    .line 96
    invoke-virtual {p0}, Lredis/clients/util/Pool;->closeInternalPool()V

    return-void
.end method

.method public getMaxBorrowWaitTimeMillis()J
    .locals 2

    .line 148
    invoke-direct {p0}, Lredis/clients/util/Pool;->poolInactive()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 152
    :cond_0
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->getMaxBorrowWaitTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMeanBorrowWaitTimeMillis()J
    .locals 2

    .line 140
    invoke-direct {p0}, Lredis/clients/util/Pool;->poolInactive()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 144
    :cond_0
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->getMeanBorrowWaitTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNumActive()I
    .locals 1

    .line 116
    invoke-direct {p0}, Lredis/clients/util/Pool;->poolInactive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 120
    :cond_0
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->getNumActive()I

    move-result v0

    return v0
.end method

.method public getNumIdle()I
    .locals 1

    .line 124
    invoke-direct {p0}, Lredis/clients/util/Pool;->poolInactive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 128
    :cond_0
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->getNumIdle()I

    move-result v0

    return v0
.end method

.method public getNumWaiters()I
    .locals 1

    .line 132
    invoke-direct {p0}, Lredis/clients/util/Pool;->poolInactive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 136
    :cond_0
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->getNumWaiters()I

    move-result v0

    return v0
.end method

.method public getResource()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const-string v0, "Could not get a resource from the pool"

    .line 49
    :try_start_0
    iget-object v1, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v1}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->borrowObject()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 53
    new-instance v2, Lredis/clients/jedis/exceptions/JedisConnectionException;

    invoke-direct {v2, v0, v1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_1
    move-exception v1

    .line 51
    new-instance v2, Lredis/clients/jedis/exceptions/JedisException;

    invoke-direct {v2, v0, v1}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public initPool(Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;Lorg/apache/commons/pool2/PooledObjectFactory;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            "Lorg/apache/commons/pool2/PooledObjectFactory<",
            "TT;>;)V"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    if-eqz v0, :cond_0

    .line 39
    :try_start_0
    invoke-virtual {p0}, Lredis/clients/util/Pool;->closeInternalPool()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 44
    :catch_0
    :cond_0
    new-instance v0, Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-direct {v0, p2, p1}, Lorg/apache/commons/pool2/impl/GenericObjectPool;-><init>(Lorg/apache/commons/pool2/PooledObjectFactory;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    iput-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    return-void
.end method

.method public isClosed()Z
    .locals 1

    .line 32
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->isClosed()Z

    move-result v0

    return v0
.end method

.method public returnBrokenResource(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_0

    .line 80
    invoke-virtual {p0, p1}, Lredis/clients/util/Pool;->returnBrokenResourceObject(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method protected returnBrokenResourceObject(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 101
    :try_start_0
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0, p1}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->invalidateObject(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 103
    new-instance v0, Lredis/clients/jedis/exceptions/JedisException;

    const-string v1, "Could not return the resource to the pool"

    invoke-direct {v0, v1, p1}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public returnResource(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_0

    .line 91
    invoke-virtual {p0, p1}, Lredis/clients/util/Pool;->returnResourceObject(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public returnResourceObject(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 67
    :cond_0
    :try_start_0
    iget-object v0, p0, Lredis/clients/util/Pool;->internalPool:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0, p1}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->returnObject(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 69
    new-instance v0, Lredis/clients/jedis/exceptions/JedisException;

    const-string v1, "Could not return the resource to the pool"

    invoke-direct {v0, v1, p1}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
