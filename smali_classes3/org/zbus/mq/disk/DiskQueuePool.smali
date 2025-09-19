.class public Lorg/zbus/mq/disk/DiskQueuePool;
.super Ljava/lang/Object;
.source "DiskQueuePool.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private final deletingQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private fileBackupPath:Ljava/lang/String;

.field private queueMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/mq/disk/DiskQueue;",
            ">;"
        }
    .end annotation
.end field

.field private syncService:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-class v0, Lorg/zbus/mq/disk/DiskQueuePool;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/mq/disk/DiskQueuePool;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 56
    invoke-direct {p0, p1, v0}, Lorg/zbus/mq/disk/DiskQueuePool;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 7

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->deletingQueue:Ljava/util/concurrent/BlockingQueue;

    .line 52
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    .line 59
    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueuePool;->fileBackupPath:Ljava/lang/String;

    .line 60
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 61
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 62
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "can not create directory: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    :goto_0
    if-eqz p2, :cond_2

    .line 65
    invoke-direct {p0, v0}, Lorg/zbus/mq/disk/DiskQueuePool;->scanDir(Ljava/io/File;)V

    .line 67
    :cond_2
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/disk/DiskQueuePool;->syncService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 68
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->syncService:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lorg/zbus/mq/disk/DiskQueuePool$1;

    invoke-direct {v1, p0}, Lorg/zbus/mq/disk/DiskQueuePool$1;-><init>(Lorg/zbus/mq/disk/DiskQueuePool;)V

    const-wide/16 v2, 0x3e8

    const-wide/16 v4, 0x2710

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method static synthetic access$000(Lorg/zbus/mq/disk/DiskQueuePool;)Ljava/util/Map;
    .locals 0

    .line 47
    iget-object p0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$100(Lorg/zbus/mq/disk/DiskQueuePool;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lorg/zbus/mq/disk/DiskQueuePool;->deleteBlockFile()V

    return-void
.end method

.method private deleteBlockFile()V
    .locals 6

    .line 85
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->deletingQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 86
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 87
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 88
    :cond_1
    sget-object v1, Lorg/zbus/mq/disk/DiskQueuePool;->log:Lorg/zbus/kit/log/Logger;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const-string v5, "Delete File[%s]"

    invoke-virtual {v1, v5, v3}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 89
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 91
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_0

    .line 92
    sget-object v1, Lorg/zbus/mq/disk/DiskQueuePool;->log:Lorg/zbus/kit/log/Logger;

    const-string v3, "block file:%s delete failed"

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v4

    invoke-virtual {v1, v3, v2}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 95
    :catch_0
    sget-object v0, Lorg/zbus/mq/disk/DiskQueuePool;->log:Lorg/zbus/kit/log/Logger;

    const-string v1, "security manager exists, delete denied"

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private scanDir(Ljava/io/File;)V
    .locals 6

    .line 105
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 108
    new-instance v0, Lorg/zbus/mq/disk/DiskQueuePool$2;

    invoke-direct {v0, p0}, Lorg/zbus/mq/disk/DiskQueuePool$2;-><init>(Lorg/zbus/mq/disk/DiskQueuePool;)V

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 114
    array-length v0, p1

    if-lez v0, :cond_1

    .line 115
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 116
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/zbus/mq/disk/DiskQueueIndex;->parseQueueName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 117
    iget-object v3, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    monitor-enter v3

    .line 118
    :try_start_0
    iget-object v4, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    monitor-exit v3

    goto :goto_1

    .line 119
    :cond_0
    iget-object v4, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    new-instance v5, Lorg/zbus/mq/disk/DiskQueue;

    invoke-direct {v5, v2, p0}, Lorg/zbus/mq/disk/DiskQueue;-><init>(Ljava/lang/String;Lorg/zbus/mq/disk/DiskQueuePool;)V

    invoke-interface {v4, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    monitor-exit v3

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    return-void

    .line 106
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "it is not a directory"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->syncService:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 128
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/disk/DiskQueue;

    .line 129
    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueue;->close()V

    goto :goto_0

    .line 131
    :cond_0
    :goto_1
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->deletingQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 132
    invoke-direct {p0}, Lorg/zbus/mq/disk/DiskQueuePool;->deleteBlockFile()V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public declared-synchronized deleteDiskQueue(Lorg/zbus/mq/disk/DiskQueue;)V
    .locals 2

    monitor-enter p0

    .line 154
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/zbus/mq/disk/DiskQueue;->getQueueName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    invoke-virtual {p1}, Lorg/zbus/mq/disk/DiskQueue;->destroyFromDisk()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getDiskQueue(Ljava/lang/String;)Lorg/zbus/mq/disk/DiskQueue;
    .locals 2

    monitor-enter p0

    if-eqz p1, :cond_1

    .line 137
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 140
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/mq/disk/DiskQueue;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 143
    :cond_0
    :try_start_1
    new-instance v0, Lorg/zbus/mq/disk/DiskQueue;

    invoke-direct {v0, p1, p0}, Lorg/zbus/mq/disk/DiskQueue;-><init>(Ljava/lang/String;Lorg/zbus/mq/disk/DiskQueuePool;)V

    .line 144
    iget-object v1, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 145
    monitor-exit p0

    return-object v0

    .line 138
    :cond_1
    :try_start_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "empty queue name"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getFileBackupPath()Ljava/lang/String;
    .locals 1

    .line 159
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->fileBackupPath:Ljava/lang/String;

    return-object v0
.end method

.method public getQueryMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/mq/disk/DiskQueue;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    return-object v0
.end method

.method public declared-synchronized releaseDiskQueue(Lorg/zbus/mq/disk/DiskQueue;)V
    .locals 2

    monitor-enter p0

    .line 149
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->queueMap:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/zbus/mq/disk/DiskQueue;->getQueueName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    invoke-virtual {p1}, Lorg/zbus/mq/disk/DiskQueue;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public toClear(Ljava/lang/String;)V
    .locals 1

    .line 101
    iget-object v0, p0, Lorg/zbus/mq/disk/DiskQueuePool;->deletingQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1}, Ljava/util/concurrent/BlockingQueue;->add(Ljava/lang/Object;)Z

    return-void
.end method
