.class public Lcom/umeng/message/proguard/c;
.super Ljava/lang/Object;
.source "UMExecutors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/proguard/c$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "UMExecutors"

.field private static volatile b:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private static volatile c:Ljava/util/concurrent/ExecutorService;

.field private static final d:Landroid/os/Handler;

.field private static final e:Ljava/util/concurrent/ThreadFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 92
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/umeng/message/proguard/c;->d:Landroid/os/Handler;

    .line 141
    new-instance v0, Lcom/umeng/message/proguard/c$1;

    invoke-direct {v0}, Lcom/umeng/message/proguard/c$1;-><init>()V

    sput-object v0, Lcom/umeng/message/proguard/c;->e:Ljava/util/concurrent/ThreadFactory;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Landroid/os/Handler;
    .locals 1

    .line 130
    sget-object v0, Lcom/umeng/message/proguard/c;->d:Landroid/os/Handler;

    return-object v0
.end method

.method public static a(Ljava/lang/Runnable;J)Ljava/lang/Runnable;
    .locals 1

    .line 120
    invoke-static {p0}, Lcom/umeng/message/proguard/c;->f(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p0

    .line 121
    sget-object v0, Lcom/umeng/message/proguard/c;->d:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-object p0
.end method

.method public static varargs a(Landroid/os/AsyncTask;[Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Params:",
            "Ljava/lang/Object;",
            "Progress:",
            "Ljava/lang/Object;",
            "Result:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/os/AsyncTask<",
            "TParams;TProgress;TResult;>;[TParams;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 51
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/c;->c()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "executeOnExecutor error:"

    aput-object v1, p1, v0

    const/4 v0, 0x1

    aput-object p0, p1, v0

    const-string p0, "UMExecutors"

    .line 53
    invoke-static {p0, p1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static a(Ljava/lang/Runnable;)V
    .locals 3

    .line 59
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/c;->c()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "submitSingleTask error:"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const-string p0, "UMExecutors"

    .line 61
    invoke-static {p0, v0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V
    .locals 1

    .line 135
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/c;->b()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2, p3}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 p1, 0x0

    const-string p2, "schedule exception"

    aput-object p2, p0, p1

    const-string p1, "UMExecutors"

    .line 137
    invoke-static {p1, p0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private static b()Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .locals 5

    .line 23
    sget-object v0, Lcom/umeng/message/proguard/c;->b:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez v0, :cond_1

    .line 24
    const-class v0, Lcom/umeng/message/proguard/c;

    monitor-enter v0

    .line 25
    :try_start_0
    sget-object v1, Lcom/umeng/message/proguard/c;->b:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez v1, :cond_0

    const/4 v1, 0x2

    .line 26
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v2

    const/4 v3, 0x4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 27
    new-instance v2, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v3, Lcom/umeng/message/proguard/c;->e:Ljava/util/concurrent/ThreadFactory;

    invoke-direct {v2, v1, v3}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    sput-object v2, Lcom/umeng/message/proguard/c;->b:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 28
    sget-object v1, Lcom/umeng/message/proguard/c;->b:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const-wide/16 v2, 0xa

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v4}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->setKeepAliveTime(JLjava/util/concurrent/TimeUnit;)V

    .line 29
    sget-object v1, Lcom/umeng/message/proguard/c;->b:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 31
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 33
    :cond_1
    :goto_0
    sget-object v0, Lcom/umeng/message/proguard/c;->b:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object v0
.end method

.method public static b(Ljava/lang/Runnable;)V
    .locals 2

    .line 67
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/c;->b()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "execute exception"

    aput-object v1, p0, v0

    const-string v0, "UMExecutors"

    .line 69
    invoke-static {v0, p0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private static c()Ljava/util/concurrent/ExecutorService;
    .locals 2

    .line 37
    sget-object v0, Lcom/umeng/message/proguard/c;->c:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 38
    const-class v0, Lcom/umeng/message/proguard/c;

    monitor-enter v0

    .line 39
    :try_start_0
    sget-object v1, Lcom/umeng/message/proguard/c;->c:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_0

    .line 40
    sget-object v1, Lcom/umeng/message/proguard/c;->e:Ljava/util/concurrent/ThreadFactory;

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lcom/umeng/message/proguard/c;->c:Ljava/util/concurrent/ExecutorService;

    .line 42
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 44
    :cond_1
    :goto_0
    sget-object v0, Lcom/umeng/message/proguard/c;->c:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public static c(Ljava/lang/Runnable;)V
    .locals 2

    .line 98
    new-instance v0, Lcom/umeng/message/proguard/c$a;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/c$a;-><init>(Ljava/lang/Runnable;)V

    .line 99
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    sget-object v1, Lcom/umeng/message/proguard/c;->d:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p0, v1, :cond_0

    .line 100
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 102
    :cond_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method public static d(Ljava/lang/Runnable;)V
    .locals 2

    .line 111
    invoke-static {p0}, Lcom/umeng/message/proguard/c;->f(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p0

    .line 112
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    sget-object v1, Lcom/umeng/message/proguard/c;->d:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 113
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 115
    :cond_0
    sget-object v0, Lcom/umeng/message/proguard/c;->d:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public static e(Ljava/lang/Runnable;)V
    .locals 1

    .line 126
    sget-object v0, Lcom/umeng/message/proguard/c;->d:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static f(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 1

    .line 107
    new-instance v0, Lcom/umeng/message/proguard/c$a;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/c$a;-><init>(Ljava/lang/Runnable;)V

    return-object v0
.end method
