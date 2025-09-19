.class Lorg/zbus/kit/pool/impl/CommonsPool2;
.super Lorg/zbus/kit/pool/Pool;
.source "CommonsPool2Factory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/kit/pool/impl/CommonsPool2$Commons2PoolFactory;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/zbus/kit/pool/Pool<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private support:Lorg/apache/commons/pool2/impl/GenericObjectPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/pool2/impl/GenericObjectPool<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/zbus/kit/pool/ObjectFactory;Lorg/zbus/kit/pool/PoolConfig;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/kit/pool/ObjectFactory<",
            "TT;>;",
            "Lorg/zbus/kit/pool/PoolConfig;",
            ")V"
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Lorg/zbus/kit/pool/Pool;-><init>()V

    .line 50
    new-instance v0, Lorg/zbus/kit/pool/impl/CommonsPool2$Commons2PoolFactory;

    invoke-direct {v0, p0, p1}, Lorg/zbus/kit/pool/impl/CommonsPool2$Commons2PoolFactory;-><init>(Lorg/zbus/kit/pool/impl/CommonsPool2;Lorg/zbus/kit/pool/ObjectFactory;)V

    .line 52
    invoke-virtual {p2}, Lorg/zbus/kit/pool/PoolConfig;->getSupport()Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    if-eqz p1, :cond_0

    .line 53
    invoke-virtual {p2}, Lorg/zbus/kit/pool/PoolConfig;->getSupport()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    goto :goto_0

    .line 55
    :cond_0
    new-instance p1, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    invoke-direct {p1}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;-><init>()V

    .line 56
    invoke-virtual {p2}, Lorg/zbus/kit/pool/PoolConfig;->getMaxTotal()I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;->setMaxTotal(I)V

    .line 57
    invoke-virtual {p2}, Lorg/zbus/kit/pool/PoolConfig;->getMaxIdle()I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;->setMaxIdle(I)V

    .line 58
    invoke-virtual {p2}, Lorg/zbus/kit/pool/PoolConfig;->getMinIdle()I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;->setMinIdle(I)V

    .line 59
    invoke-virtual {p2}, Lorg/zbus/kit/pool/PoolConfig;->getMinEvictableIdleTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;->setMinEvictableIdleTimeMillis(J)V

    .line 62
    :goto_0
    new-instance p2, Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-direct {p2, v0, p1}, Lorg/apache/commons/pool2/impl/GenericObjectPool;-><init>(Lorg/apache/commons/pool2/PooledObjectFactory;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    iput-object p2, p0, Lorg/zbus/kit/pool/impl/CommonsPool2;->support:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    return-void
.end method


# virtual methods
.method public borrowObject()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/CommonsPool2;->support:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->borrowObject()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .locals 1

    .line 77
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/CommonsPool2;->support:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->close()V

    return-void
.end method

.method public returnObject(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/CommonsPool2;->support:Lorg/apache/commons/pool2/impl/GenericObjectPool;

    invoke-virtual {v0, p1}, Lorg/apache/commons/pool2/impl/GenericObjectPool;->returnObject(Ljava/lang/Object;)V

    return-void
.end method
