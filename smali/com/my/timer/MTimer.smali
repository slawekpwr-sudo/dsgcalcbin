.class public Lcom/my/timer/MTimer;
.super Ljava/util/concurrent/ScheduledThreadPoolExecutor;
.source "MTimer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/my/timer/MTimer$TimeoutProcess;
    }
.end annotation


# static fields
.field private static final DEF_CORE_POOL_SIZE:I = 0x1

.field private static final DEF_MAX_POOL_SIZE:I = 0xa


# instance fields
.field private callback:Lcom/my/timer/MyTimer$TimeoutCallback;

.field scheduleHandle:Ljava/util/concurrent/ScheduledFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;"
        }
    .end annotation
.end field

.field scheduleMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;>;"
        }
    .end annotation
.end field

.field private timeoutSec:I


# direct methods
.method public constructor <init>(ILjava/lang/Object;I)V
    .locals 1

    .line 22
    invoke-direct {p0, p1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    const/4 p1, 0x0

    .line 16
    iput-object p1, p0, Lcom/my/timer/MTimer;->scheduleHandle:Ljava/util/concurrent/ScheduledFuture;

    .line 19
    new-instance p1, Ljava/util/HashMap;

    const/16 v0, 0xa

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object p1, p0, Lcom/my/timer/MTimer;->scheduleMap:Ljava/util/HashMap;

    .line 23
    invoke-direct {p0, p2, p3}, Lcom/my/timer/MTimer;->init(Ljava/lang/Object;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;I)V
    .locals 2

    const/4 v0, 0x1

    .line 26
    invoke-direct {p0, v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    const/4 v0, 0x0

    .line 16
    iput-object v0, p0, Lcom/my/timer/MTimer;->scheduleHandle:Ljava/util/concurrent/ScheduledFuture;

    .line 19
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/my/timer/MTimer;->scheduleMap:Ljava/util/HashMap;

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/my/timer/MTimer;->init(Ljava/lang/Object;I)V

    return-void
.end method

.method private _cancel(J)V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/my/timer/MTimer;->scheduleMap:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 77
    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 78
    iget-object v0, p0, Lcom/my/timer/MTimer;->scheduleMap:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private _getTimerId()J
    .locals 4

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 47
    :goto_0
    iget-object v2, p0, Lcom/my/timer/MTimer;->scheduleMap:Ljava/util/HashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 48
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private _reStart(J)J
    .locals 4

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/my/timer/MTimer;->getRunnable(J)Ljava/lang/Runnable;

    move-result-object v0

    iget v1, p0, Lcom/my/timer/MTimer;->timeoutSec:I

    int-to-long v1, v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/my/timer/MTimer;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, p0, Lcom/my/timer/MTimer;->scheduleHandle:Ljava/util/concurrent/ScheduledFuture;

    .line 66
    iget-object v0, p0, Lcom/my/timer/MTimer;->scheduleMap:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lcom/my/timer/MTimer;->scheduleHandle:Ljava/util/concurrent/ScheduledFuture;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-wide p1
.end method

.method private _reStart(JJ)J
    .locals 2

    .line 70
    invoke-direct {p0, p1, p2}, Lcom/my/timer/MTimer;->getRunnable(J)Ljava/lang/Runnable;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, p3, p4, v1}, Lcom/my/timer/MTimer;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p3

    iput-object p3, p0, Lcom/my/timer/MTimer;->scheduleHandle:Ljava/util/concurrent/ScheduledFuture;

    .line 71
    iget-object p3, p0, Lcom/my/timer/MTimer;->scheduleMap:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    iget-object v0, p0, Lcom/my/timer/MTimer;->scheduleHandle:Ljava/util/concurrent/ScheduledFuture;

    invoke-virtual {p3, p4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-wide p1
.end method

.method private _start()J
    .locals 6

    .line 53
    invoke-direct {p0}, Lcom/my/timer/MTimer;->_getTimerId()J

    move-result-wide v0

    .line 54
    invoke-direct {p0, v0, v1}, Lcom/my/timer/MTimer;->getRunnable(J)Ljava/lang/Runnable;

    move-result-object v2

    iget v3, p0, Lcom/my/timer/MTimer;->timeoutSec:I

    int-to-long v3, v3

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/my/timer/MTimer;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v2

    iput-object v2, p0, Lcom/my/timer/MTimer;->scheduleHandle:Ljava/util/concurrent/ScheduledFuture;

    .line 55
    iget-object v2, p0, Lcom/my/timer/MTimer;->scheduleMap:Ljava/util/HashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-object v4, p0, Lcom/my/timer/MTimer;->scheduleHandle:Ljava/util/concurrent/ScheduledFuture;

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-wide v0
.end method

.method private _start(J)J
    .locals 4

    .line 59
    invoke-direct {p0}, Lcom/my/timer/MTimer;->_getTimerId()J

    move-result-wide v0

    .line 60
    invoke-direct {p0, v0, v1}, Lcom/my/timer/MTimer;->getRunnable(J)Ljava/lang/Runnable;

    move-result-object v2

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v2, p1, p2, v3}, Lcom/my/timer/MTimer;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    iput-object p1, p0, Lcom/my/timer/MTimer;->scheduleHandle:Ljava/util/concurrent/ScheduledFuture;

    .line 61
    iget-object p1, p0, Lcom/my/timer/MTimer;->scheduleMap:Ljava/util/HashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    iget-object v2, p0, Lcom/my/timer/MTimer;->scheduleHandle:Ljava/util/concurrent/ScheduledFuture;

    invoke-virtual {p1, p2, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-wide v0
.end method

.method static synthetic access$000(Lcom/my/timer/MTimer;)Lcom/my/timer/MyTimer$TimeoutCallback;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/my/timer/MTimer;->callback:Lcom/my/timer/MyTimer$TimeoutCallback;

    return-object p0
.end method

.method private getRunnable(J)Ljava/lang/Runnable;
    .locals 1

    .line 102
    new-instance v0, Lcom/my/timer/MTimer$TimeoutProcess;

    invoke-direct {v0, p0, p1, p2}, Lcom/my/timer/MTimer$TimeoutProcess;-><init>(Lcom/my/timer/MTimer;J)V

    return-object v0
.end method

.method private init(Ljava/lang/Object;I)V
    .locals 1

    .line 31
    iput p2, p0, Lcom/my/timer/MTimer;->timeoutSec:I

    .line 33
    instance-of p2, p1, Lcom/my/timer/MyTimer$TimeoutCallback;

    if-eqz p2, :cond_0

    .line 34
    check-cast p1, Lcom/my/timer/MyTimer$TimeoutCallback;

    iput-object p1, p0, Lcom/my/timer/MTimer;->callback:Lcom/my/timer/MyTimer$TimeoutCallback;

    return-void

    .line 36
    :cond_0
    new-instance p2, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " must implement MQXTimeoutCallback."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public cancel(J)V
    .locals 0

    .line 91
    invoke-direct {p0, p1, p2}, Lcom/my/timer/MTimer;->_cancel(J)V

    return-void
.end method

.method public reStart(J)J
    .locals 0

    .line 94
    invoke-virtual {p0, p1, p2}, Lcom/my/timer/MTimer;->cancel(J)V

    .line 95
    invoke-direct {p0, p1, p2}, Lcom/my/timer/MTimer;->_reStart(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public reStart(JJ)J
    .locals 0

    .line 98
    invoke-virtual {p0, p1, p2}, Lcom/my/timer/MTimer;->cancel(J)V

    .line 99
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/my/timer/MTimer;->_reStart(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public setTimeoutSec(I)V
    .locals 0

    .line 42
    iput p1, p0, Lcom/my/timer/MTimer;->timeoutSec:I

    return-void
.end method

.method public start()J
    .locals 2

    .line 83
    invoke-direct {p0}, Lcom/my/timer/MTimer;->_start()J

    move-result-wide v0

    return-wide v0
.end method

.method public start(J)J
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2}, Lcom/my/timer/MTimer;->_start(J)J

    move-result-wide p1

    return-wide p1
.end method
