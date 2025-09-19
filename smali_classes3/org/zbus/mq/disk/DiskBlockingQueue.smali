.class public Lorg/zbus/mq/disk/DiskBlockingQueue;
.super Ljava/util/AbstractQueue;
.source "DiskBlockingQueue.java"

# interfaces
.implements Ljava/util/concurrent/BlockingQueue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractQueue<",
        "[B>;",
        "Ljava/util/concurrent/BlockingQueue<",
        "[B>;"
    }
.end annotation


# instance fields
.field final lock:Ljava/util/concurrent/locks/ReentrantLock;

.field private final notEmpty:Ljava/util/concurrent/locks/Condition;

.field private final notFull:Ljava/util/concurrent/locks/Condition;

.field private final support:Lorg/zbus/mq/disk/DiskQueue;


# direct methods
.method public constructor <init>(Lorg/zbus/mq/disk/DiskQueue;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/util/AbstractQueue;-><init>()V

    .line 25
    iput-object p1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->support:Lorg/zbus/mq/disk/DiskQueue;

    .line 26
    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 27
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->notEmpty:Ljava/util/concurrent/locks/Condition;

    .line 28
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->notFull:Ljava/util/concurrent/locks/Condition;

    return-void
.end method


# virtual methods
.method public drainTo(Ljava/util/Collection;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "-[B>;)I"
        }
    .end annotation

    .line 108
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public drainTo(Ljava/util/Collection;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "-[B>;I)I"
        }
    .end annotation

    .line 113
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->support:Lorg/zbus/mq/disk/DiskQueue;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueue;->getQueueName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "[B>;"
        }
    .end annotation

    .line 123
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public bridge synthetic offer(Ljava/lang/Object;)Z
    .locals 0

    .line 18
    check-cast p1, [B

    invoke-virtual {p0, p1}, Lorg/zbus/mq/disk/DiskBlockingQueue;->offer([B)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic offer(Ljava/lang/Object;JLjava/util/concurrent/TimeUnit;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 18
    check-cast p1, [B

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/zbus/mq/disk/DiskBlockingQueue;->offer([BJLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    return p1
.end method

.method public offer([B)Z
    .locals 2

    .line 33
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 34
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 36
    :try_start_0
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->support:Lorg/zbus/mq/disk/DiskQueue;

    invoke-virtual {v1, p1}, Lorg/zbus/mq/disk/DiskQueue;->offer([B)Z

    move-result p1

    .line 37
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->notEmpty:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Condition;->signal()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return p1

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method public offer([BJLjava/util/concurrent/TimeUnit;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 92
    invoke-virtual {p0, p1}, Lorg/zbus/mq/disk/DiskBlockingQueue;->offer([B)Z

    const/4 p1, 0x1

    return p1
.end method

.method public bridge synthetic peek()Ljava/lang/Object;
    .locals 1

    .line 18
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskBlockingQueue;->peek()[B

    move-result-object v0

    return-object v0
.end method

.method public peek()[B
    .locals 1

    .line 118
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public bridge synthetic poll()Ljava/lang/Object;
    .locals 1

    .line 18
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskBlockingQueue;->poll()[B

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 18
    invoke-virtual {p0, p1, p2, p3}, Lorg/zbus/mq/disk/DiskBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)[B

    move-result-object p1

    return-object p1
.end method

.method public poll()[B
    .locals 3

    .line 46
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 47
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 49
    :try_start_0
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->support:Lorg/zbus/mq/disk/DiskQueue;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueue;->poll()[B

    move-result-object v1

    .line 50
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->notFull:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Condition;->signal()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v1

    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v1
.end method

.method public poll(JLjava/util/concurrent/TimeUnit;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 98
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskBlockingQueue;->poll()[B

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic put(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 18
    check-cast p1, [B

    invoke-virtual {p0, p1}, Lorg/zbus/mq/disk/DiskBlockingQueue;->put([B)V

    return-void
.end method

.method public put([B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 87
    invoke-virtual {p0, p1}, Lorg/zbus/mq/disk/DiskBlockingQueue;->offer([B)Z

    return-void
.end method

.method public remainingCapacity()I
    .locals 1

    .line 103
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public size()I
    .locals 2

    .line 72
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 73
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 75
    :try_start_0
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->support:Lorg/zbus/mq/disk/DiskQueue;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueue;->size()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v1

    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v1
.end method

.method public bridge synthetic take()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 18
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskBlockingQueue;->take()[B

    move-result-object v0

    return-object v0
.end method

.method public take()[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 59
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lockInterruptibly()V

    .line 61
    :goto_0
    :try_start_0
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->support:Lorg/zbus/mq/disk/DiskQueue;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueue;->size()I

    move-result v1

    if-nez v1, :cond_0

    .line 62
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskBlockingQueue;->notEmpty:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Condition;->await()V

    goto :goto_0

    .line 64
    :cond_0
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskBlockingQueue;->poll()[B

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v1

    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v1
.end method
