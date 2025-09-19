.class public Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;
.super Ljava/lang/Object;
.source "ThreadCachePoolUtil.java"


# static fields
.field private static volatile cacheThreadPool:Ljava/util/concurrent/ExecutorService;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Ljava/util/concurrent/ExecutorService;
    .locals 2

    .line 27
    sget-object v0, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->cacheThreadPool:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 28
    const-class v0, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;

    monitor-enter v0

    .line 29
    :try_start_0
    sget-object v1, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->cacheThreadPool:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_0

    .line 30
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->cacheThreadPool:Ljava/util/concurrent/ExecutorService;

    .line 32
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 34
    :cond_1
    :goto_0
    sget-object v0, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->cacheThreadPool:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method
