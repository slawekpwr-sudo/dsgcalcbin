.class public Lorg/zbus/mq/disk/DiskQueue;
.super Ljava/util/AbstractQueue;
.source "DiskQueue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractQueue<",
        "[B>;"
    }
.end annotation


# instance fields
.field private fileBackupPath:Ljava/lang/String;

.field private index:Lorg/zbus/mq/disk/DiskQueueIndex;

.field private final pool:Lorg/zbus/mq/disk/DiskQueuePool;

.field private queueName:Ljava/lang/String;

.field private readBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

.field private readLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private size:Ljava/util/concurrent/atomic/AtomicInteger;

.field private writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

.field private writeLock:Ljava/util/concurrent/locks/ReentrantLock;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Lorg/zbus/mq/disk/DiskQueuePool;)V
    .locals 3

    .line 20
    invoke-direct {p0}, Ljava/util/AbstractQueue;-><init>()V

    .line 21
    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueue;->queueName:Ljava/lang/String;

    .line 22
    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueue;->pool:Lorg/zbus/mq/disk/DiskQueuePool;

    .line 23
    iget-object p2, p0, Lorg/zbus/mq/disk/DiskQueue;->pool:Lorg/zbus/mq/disk/DiskQueuePool;

    invoke-virtual {p2}, Lorg/zbus/mq/disk/DiskQueuePool;->getFileBackupPath()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueue;->fileBackupPath:Ljava/lang/String;

    .line 24
    new-instance p2, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p2}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueue;->readLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 25
    new-instance p2, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p2}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueue;->writeLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 26
    new-instance p2, Lorg/zbus/mq/disk/DiskQueueIndex;

    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->fileBackupPath:Ljava/lang/String;

    invoke-static {p1, v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->formatIndexFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Lorg/zbus/mq/disk/DiskQueueIndex;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    .line 27
    new-instance p2, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteCounter()I

    move-result v0

    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadCounter()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-direct {p2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueue;->size:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 28
    new-instance p2, Lorg/zbus/mq/disk/DiskQueueBlock;

    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    .line 29
    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteNum()I

    move-result v1

    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueue;->fileBackupPath:Ljava/lang/String;

    .line 28
    invoke-static {p1, v1, v2}, Lorg/zbus/mq/disk/DiskQueueBlock;->formatBlockFilePath(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Lorg/zbus/mq/disk/DiskQueueBlock;-><init>(Lorg/zbus/mq/disk/DiskQueueIndex;Ljava/lang/String;)V

    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    .line 30
    iget-object p2, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {p2}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadNum()I

    move-result p2

    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteNum()I

    move-result v0

    if-ne p2, v0, :cond_0

    .line 31
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {p1}, Lorg/zbus/mq/disk/DiskQueueBlock;->duplicate()Lorg/zbus/mq/disk/DiskQueueBlock;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueue;->readBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    goto :goto_0

    .line 33
    :cond_0
    new-instance p2, Lorg/zbus/mq/disk/DiskQueueBlock;

    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    .line 34
    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadNum()I

    move-result v1

    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueue;->fileBackupPath:Ljava/lang/String;

    .line 33
    invoke-static {p1, v1, v2}, Lorg/zbus/mq/disk/DiskQueueBlock;->formatBlockFilePath(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Lorg/zbus/mq/disk/DiskQueueBlock;-><init>(Lorg/zbus/mq/disk/DiskQueueIndex;Ljava/lang/String;)V

    iput-object p2, p0, Lorg/zbus/mq/disk/DiskQueue;->readBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    :goto_0
    return-void
.end method

.method private rotateNextReadBlock()V
    .locals 7

    .line 90
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadNum()I

    move-result v0

    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteNum()I

    move-result v1

    if-ne v0, v1, :cond_0

    return-void

    .line 94
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadNum()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    if-gez v0, :cond_1

    const/4 v0, 0x0

    .line 96
    :cond_1
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueue;->readBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v2}, Lorg/zbus/mq/disk/DiskQueueBlock;->close()V

    .line 97
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueue;->readBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v2}, Lorg/zbus/mq/disk/DiskQueueBlock;->getBlockFilePath()Ljava/lang/String;

    move-result-object v2

    .line 98
    iget-object v3, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v3}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteNum()I

    move-result v3

    if-ne v0, v3, :cond_2

    .line 99
    iget-object v3, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v3}, Lorg/zbus/mq/disk/DiskQueueBlock;->duplicate()Lorg/zbus/mq/disk/DiskQueueBlock;

    move-result-object v3

    iput-object v3, p0, Lorg/zbus/mq/disk/DiskQueue;->readBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    goto :goto_0

    .line 101
    :cond_2
    new-instance v3, Lorg/zbus/mq/disk/DiskQueueBlock;

    iget-object v4, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    iget-object v5, p0, Lorg/zbus/mq/disk/DiskQueue;->queueName:Ljava/lang/String;

    iget-object v6, p0, Lorg/zbus/mq/disk/DiskQueue;->fileBackupPath:Ljava/lang/String;

    invoke-static {v5, v0, v6}, Lorg/zbus/mq/disk/DiskQueueBlock;->formatBlockFilePath(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lorg/zbus/mq/disk/DiskQueueBlock;-><init>(Lorg/zbus/mq/disk/DiskQueueIndex;Ljava/lang/String;)V

    iput-object v3, p0, Lorg/zbus/mq/disk/DiskQueue;->readBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    .line 104
    :goto_0
    iget-object v3, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v3, v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->putReadNum(I)V

    .line 105
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0, v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->putReadPosition(I)V

    .line 106
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->pool:Lorg/zbus/mq/disk/DiskQueuePool;

    invoke-virtual {v0, v2}, Lorg/zbus/mq/disk/DiskQueuePool;->toClear(Ljava/lang/String;)V

    return-void
.end method

.method private rotateNextWriteBlock()V
    .locals 6

    .line 57
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteNum()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    if-gez v0, :cond_0

    const/4 v0, 0x0

    .line 59
    :cond_0
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v2}, Lorg/zbus/mq/disk/DiskQueueBlock;->putEOF()V

    .line 60
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v2}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadNum()I

    move-result v2

    iget-object v3, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v3}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteNum()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 61
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v2}, Lorg/zbus/mq/disk/DiskQueueBlock;->sync()V

    goto :goto_0

    .line 63
    :cond_1
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v2}, Lorg/zbus/mq/disk/DiskQueueBlock;->close()V

    .line 65
    :goto_0
    new-instance v2, Lorg/zbus/mq/disk/DiskQueueBlock;

    iget-object v3, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    iget-object v4, p0, Lorg/zbus/mq/disk/DiskQueue;->queueName:Ljava/lang/String;

    iget-object v5, p0, Lorg/zbus/mq/disk/DiskQueue;->fileBackupPath:Ljava/lang/String;

    invoke-static {v4, v0, v5}, Lorg/zbus/mq/disk/DiskQueueBlock;->formatBlockFilePath(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lorg/zbus/mq/disk/DiskQueueBlock;-><init>(Lorg/zbus/mq/disk/DiskQueueIndex;Ljava/lang/String;)V

    iput-object v2, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    .line 67
    iget-object v2, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v2, v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWriteNum(I)V

    .line 68
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0, v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->putWritePosition(I)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 138
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueBlock;->close()V

    .line 139
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getReadNum()I

    move-result v0

    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->getWriteNum()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 140
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->readBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueBlock;->close()V

    .line 142
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->reset()V

    .line 143
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->close()V

    return-void
.end method

.method public declared-synchronized destroyFromDisk()V
    .locals 8

    monitor-enter p0

    .line 147
    :try_start_0
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskQueue;->close()V

    .line 148
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->fileBackupPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 149
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->queueName:Ljava/lang/String;

    invoke-static {v1}, Lorg/zbus/mq/disk/DiskQueueIndex;->indexFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 150
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 151
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 152
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lorg/zbus/mq/disk/DiskQueue;->queueName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 153
    :cond_0
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 156
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getExt(I)Ljava/lang/String;
    .locals 1

    .line 163
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0, p1}, Lorg/zbus/mq/disk/DiskQueueIndex;->getExt(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getFlag()I
    .locals 1

    .line 39
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->getFlag()I

    move-result v0

    return v0
.end method

.method public getQueueName()Ljava/lang/String;
    .locals 1

    .line 159
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->queueName:Ljava/lang/String;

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

    .line 48
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public bridge synthetic offer(Ljava/lang/Object;)Z
    .locals 0

    .line 9
    check-cast p1, [B

    invoke-virtual {p0, p1}, Lorg/zbus/mq/disk/DiskQueue;->offer([B)Z

    move-result p1

    return p1
.end method

.method public offer([B)Z
    .locals 3

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    .line 73
    array-length v1, p1

    if-nez v1, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->writeLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 78
    :try_start_0
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    array-length v2, p1

    invoke-virtual {v1, v2}, Lorg/zbus/mq/disk/DiskQueueBlock;->isSpaceAvailable(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 79
    invoke-direct {p0}, Lorg/zbus/mq/disk/DiskQueue;->rotateNextWriteBlock()V

    .line 81
    :cond_1
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v1, p1}, Lorg/zbus/mq/disk/DiskQueueBlock;->write([B)I

    .line 82
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueue;->size:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    iget-object p1, p0, Lorg/zbus/mq/disk/DiskQueue;->writeLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->writeLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1

    :cond_2
    :goto_0
    return v0
.end method

.method public bridge synthetic peek()Ljava/lang/Object;
    .locals 1

    .line 9
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskQueue;->peek()[B

    move-result-object v0

    return-object v0
.end method

.method public peek()[B
    .locals 1

    .line 128
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public bridge synthetic poll()Ljava/lang/Object;
    .locals 1

    .line 9
    invoke-virtual {p0}, Lorg/zbus/mq/disk/DiskQueue;->poll()[B

    move-result-object v0

    return-object v0
.end method

.method public poll()[B
    .locals 2

    .line 111
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->readLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 113
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->readBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueBlock;->eof()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 114
    invoke-direct {p0}, Lorg/zbus/mq/disk/DiskQueue;->rotateNextReadBlock()V

    .line 116
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->readBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueBlock;->read()[B

    move-result-object v0

    if-eqz v0, :cond_1

    .line 118
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->size:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 122
    :cond_1
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->readLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueue;->readLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method

.method public setExt(ILjava/lang/String;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0, p1, p2}, Lorg/zbus/mq/disk/DiskQueueIndex;->putExt(ILjava/lang/String;)V

    return-void
.end method

.method public setFlag(I)V
    .locals 1

    .line 43
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0, p1}, Lorg/zbus/mq/disk/DiskQueueIndex;->putFlag(I)V

    return-void
.end method

.method public size()I
    .locals 1

    .line 53
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->size:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public sync()V
    .locals 1

    .line 132
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->index:Lorg/zbus/mq/disk/DiskQueueIndex;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueIndex;->sync()V

    .line 134
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueue;->writeBlock:Lorg/zbus/mq/disk/DiskQueueBlock;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueueBlock;->sync()V

    return-void
.end method
