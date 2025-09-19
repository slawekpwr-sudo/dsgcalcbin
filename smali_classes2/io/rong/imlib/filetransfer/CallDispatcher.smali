.class public Lio/rong/imlib/filetransfer/CallDispatcher;
.super Ljava/lang/Object;
.source "CallDispatcher.java"


# static fields
.field private static final MAX_RUNNING_TASK:I = 0x4


# instance fields
.field private executorService:Ljava/util/concurrent/ExecutorService;

.field private final readyCalls:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lio/rong/imlib/filetransfer/Call$AsyncCall;",
            ">;"
        }
    .end annotation
.end field

.field private final runningCalls:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lio/rong/imlib/filetransfer/Call$AsyncCall;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->readyCalls:Ljava/util/Deque;

    .line 17
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    return-void
.end method

.method private promoteCalls()V
    .locals 4

    .line 103
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->size()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_2

    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->readyCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->readyCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 108
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/filetransfer/Call$AsyncCall;

    .line 109
    iget-object v3, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    invoke-interface {v3, v2}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    .line 110
    invoke-virtual {p0}, Lio/rong/imlib/filetransfer/CallDispatcher;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/filetransfer/Call$AsyncCall;->future:Ljava/util/concurrent/Future;

    .line 111
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 112
    iget-object v2, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    invoke-interface {v2}, Ljava/util/Deque;->size()I

    move-result v2

    if-lt v2, v1, :cond_1

    :cond_2
    :goto_0
    return-void
.end method

.method private threadFactory(Ljava/lang/String;Z)Ljava/util/concurrent/ThreadFactory;
    .locals 1

    .line 33
    new-instance v0, Lio/rong/imlib/filetransfer/CallDispatcher$1;

    invoke-direct {v0, p0, p1, p2}, Lio/rong/imlib/filetransfer/CallDispatcher$1;-><init>(Lio/rong/imlib/filetransfer/CallDispatcher;Ljava/lang/String;Z)V

    return-object v0
.end method


# virtual methods
.method public declared-synchronized cancel(Ljava/lang/Object;Lio/rong/imlib/filetransfer/CancelCallback;)V
    .locals 3

    monitor-enter p0

    .line 53
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->readyCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/filetransfer/Call$AsyncCall;

    .line 54
    invoke-virtual {v1}, Lio/rong/imlib/filetransfer/Call$AsyncCall;->tag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 55
    iget-object p1, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->readyCalls:Ljava/util/Deque;

    invoke-interface {p1, v1}, Ljava/util/Deque;->remove(Ljava/lang/Object;)Z

    .line 56
    invoke-virtual {v1, p2}, Lio/rong/imlib/filetransfer/Call$AsyncCall;->cancel(Lio/rong/imlib/filetransfer/CancelCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    monitor-exit p0

    return-void

    .line 61
    :cond_1
    :try_start_1
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/filetransfer/Call$AsyncCall;

    .line 62
    invoke-virtual {v1}, Lio/rong/imlib/filetransfer/Call$AsyncCall;->tag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 63
    invoke-virtual {v1, p2}, Lio/rong/imlib/filetransfer/Call$AsyncCall;->cancel(Lio/rong/imlib/filetransfer/CancelCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 64
    monitor-exit p0

    return-void

    :cond_3
    const/4 p1, -0x3

    .line 68
    :try_start_2
    invoke-interface {p2, p1}, Lio/rong/imlib/filetransfer/CancelCallback;->onError(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 69
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized cancelAll()V
    .locals 4

    monitor-enter p0

    .line 72
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->readyCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/filetransfer/Call$AsyncCall;

    .line 73
    iget-object v3, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->readyCalls:Ljava/util/Deque;

    invoke-interface {v3, v1}, Ljava/util/Deque;->remove(Ljava/lang/Object;)Z

    .line 74
    invoke-virtual {v1, v2}, Lio/rong/imlib/filetransfer/Call$AsyncCall;->cancel(Lio/rong/imlib/filetransfer/CancelCallback;)V

    goto :goto_0

    .line 76
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->readyCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->clear()V

    .line 78
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/filetransfer/Call$AsyncCall;

    .line 79
    invoke-virtual {v1, v2}, Lio/rong/imlib/filetransfer/Call$AsyncCall;->cancel(Lio/rong/imlib/filetransfer/CancelCallback;)V

    goto :goto_1

    .line 81
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized enqueue(Lio/rong/imlib/filetransfer/Call$AsyncCall;)V
    .locals 2

    monitor-enter p0

    .line 44
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->size()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    .line 45
    invoke-virtual {p0}, Lio/rong/imlib/filetransfer/CallDispatcher;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p1, Lio/rong/imlib/filetransfer/Call$AsyncCall;->future:Ljava/util/concurrent/Future;

    .line 46
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    invoke-interface {v0, p1}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 48
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->readyCalls:Ljava/util/Deque;

    invoke-interface {v0, p1}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized finish(Lio/rong/imlib/filetransfer/Call$AsyncCall;)V
    .locals 1

    monitor-enter p0

    .line 96
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    invoke-interface {v0, p1}, Ljava/util/Deque;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 99
    invoke-direct {p0}, Lio/rong/imlib/filetransfer/CallDispatcher;->promoteCalls()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    monitor-exit p0

    return-void

    .line 97
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not in running list."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getExecutorService()Ljava/util/concurrent/ExecutorService;
    .locals 9

    monitor-enter p0

    .line 21
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->executorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_0

    .line 22
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v2, 0x4

    const v3, 0x7fffffff

    const-wide/16 v4, 0x3c

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/SynchronousQueue;

    invoke-direct {v7}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    const-string v1, "HttpEngine Dispatcher"

    const/4 v8, 0x0

    .line 27
    invoke-direct {p0, v1, v8}, Lio/rong/imlib/filetransfer/CallDispatcher;->threadFactory(Ljava/lang/String;Z)Ljava/util/concurrent/ThreadFactory;

    move-result-object v8

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 29
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->executorService:Ljava/util/concurrent/ExecutorService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized pause(Ljava/lang/Object;Lio/rong/imlib/filetransfer/PauseCallback;)V
    .locals 3

    monitor-enter p0

    .line 85
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/filetransfer/CallDispatcher;->runningCalls:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/filetransfer/Call$AsyncCall;

    .line 86
    invoke-virtual {v1}, Lio/rong/imlib/filetransfer/Call$AsyncCall;->tag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 87
    invoke-virtual {v1, p2}, Lio/rong/imlib/filetransfer/Call$AsyncCall;->pause(Lio/rong/imlib/filetransfer/PauseCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    monitor-exit p0

    return-void

    :cond_1
    const/4 p1, -0x3

    .line 92
    :try_start_1
    invoke-interface {p2, p1}, Lio/rong/imlib/filetransfer/PauseCallback;->onError(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 93
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
