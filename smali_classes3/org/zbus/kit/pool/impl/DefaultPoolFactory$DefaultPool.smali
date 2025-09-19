.class Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;
.super Lorg/zbus/kit/pool/Pool;
.source "DefaultPoolFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/kit/pool/impl/DefaultPoolFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DefaultPool"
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
.field private final activeCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private config:Lorg/zbus/kit/pool/PoolConfig;

.field private factory:Lorg/zbus/kit/pool/ObjectFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/zbus/kit/pool/ObjectFactory<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final maxTotal:I

.field private queue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/zbus/kit/pool/ObjectFactory;Lorg/zbus/kit/pool/PoolConfig;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/kit/pool/ObjectFactory<",
            "TT;>;",
            "Lorg/zbus/kit/pool/PoolConfig;",
            ")V"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Lorg/zbus/kit/pool/Pool;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->queue:Ljava/util/concurrent/BlockingQueue;

    .line 51
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->activeCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 54
    iput-object p1, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->factory:Lorg/zbus/kit/pool/ObjectFactory;

    .line 55
    iput-object p2, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->config:Lorg/zbus/kit/pool/PoolConfig;

    .line 57
    iget-object p1, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->config:Lorg/zbus/kit/pool/PoolConfig;

    invoke-virtual {p1}, Lorg/zbus/kit/pool/PoolConfig;->getMaxTotal()I

    move-result p1

    iput p1, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->maxTotal:I

    .line 58
    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    iget p2, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->maxTotal:I

    invoke-direct {p1, p2}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object p1, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->queue:Ljava/util/concurrent/BlockingQueue;

    return-void
.end method


# virtual methods
.method public borrowObject()Ljava/lang/Object;
    .locals 2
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

    .line 72
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->activeCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget v1, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->maxTotal:I

    if-lt v0, v1, :cond_0

    .line 73
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 76
    :cond_0
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    .line 79
    :cond_1
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->factory:Lorg/zbus/kit/pool/ObjectFactory;

    invoke-interface {v0}, Lorg/zbus/kit/pool/ObjectFactory;->createObject()Ljava/lang/Object;

    move-result-object v0

    .line 80
    iget-object v1, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->activeCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-object v0
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    :goto_0
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    iget-object v1, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->factory:Lorg/zbus/kit/pool/ObjectFactory;

    invoke-interface {v1, v0}, Lorg/zbus/kit/pool/ObjectFactory;->destroyObject(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public returnObject(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->factory:Lorg/zbus/kit/pool/ObjectFactory;

    invoke-interface {v0, p1}, Lorg/zbus/kit/pool/ObjectFactory;->validateObject(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 88
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->activeCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 89
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->factory:Lorg/zbus/kit/pool/ObjectFactory;

    invoke-interface {v0, p1}, Lorg/zbus/kit/pool/ObjectFactory;->destroyObject(Ljava/lang/Object;)V

    return-void

    .line 92
    :cond_0
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method
