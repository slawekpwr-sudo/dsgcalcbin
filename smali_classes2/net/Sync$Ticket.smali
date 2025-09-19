.class public Lnet/Sync$Ticket;
.super Ljava/lang/Object;
.source "Sync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/Sync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Ticket"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<REQ::",
        "Lnet/Sync$Id;",
        "RES:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private callback:Lnet/Sync$ResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lnet/Sync$ResultCallback<",
            "TRES;>;"
        }
    .end annotation
.end field

.field private id:Ljava/lang/String;

.field private latch:Ljava/util/concurrent/CountDownLatch;

.field private request:Lnet/Sync$Id;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TREQ;"
        }
    .end annotation
.end field

.field private response:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TRES;"
        }
    .end annotation
.end field

.field private final startTime:J

.field private timeout:J


# direct methods
.method public constructor <init>(Lnet/Sync$Id;J)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;J)V"
        }
    .end annotation

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lnet/Sync$Ticket;->latch:Ljava/util/concurrent/CountDownLatch;

    const-string v0, ""

    .line 79
    iput-object v0, p0, Lnet/Sync$Ticket;->id:Ljava/lang/String;

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lnet/Sync$Ticket;->request:Lnet/Sync$Id;

    .line 81
    iput-object v0, p0, Lnet/Sync$Ticket;->response:Ljava/lang/Object;

    .line 82
    iput-object v0, p0, Lnet/Sync$Ticket;->callback:Lnet/Sync$ResultCallback;

    const-wide/16 v0, 0x3e8

    .line 83
    iput-wide v0, p0, Lnet/Sync$Ticket;->timeout:J

    .line 84
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lnet/Sync$Ticket;->startTime:J

    .line 87
    invoke-static {}, Lnet/Sync$Ticket;->nextId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/Sync$Ticket;->id:Ljava/lang/String;

    .line 88
    iget-object v0, p0, Lnet/Sync$Ticket;->id:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x7fff

    if-le v0, v1, :cond_0

    .line 89
    invoke-static {}, Lnet/Sync;->access$0()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 90
    invoke-static {}, Lnet/Sync$Ticket;->nextId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/Sync$Ticket;->id:Ljava/lang/String;

    :cond_0
    if-eqz p1, :cond_1

    .line 93
    iget-object v0, p0, Lnet/Sync$Ticket;->id:Ljava/lang/String;

    invoke-interface {p1, v0}, Lnet/Sync$Id;->setId(Ljava/lang/String;)V

    .line 95
    :cond_1
    iput-object p1, p0, Lnet/Sync$Ticket;->request:Lnet/Sync$Id;

    .line 96
    iput-wide p2, p0, Lnet/Sync$Ticket;->timeout:J

    return-void
.end method

.method static synthetic access$0(Lnet/Sync$Ticket;)V
    .locals 0

    .line 116
    invoke-direct {p0}, Lnet/Sync$Ticket;->countDown()V

    return-void
.end method

.method private countDown()V
    .locals 1

    .line 117
    iget-object v0, p0, Lnet/Sync$Ticket;->latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public static nextId()Ljava/lang/String;
    .locals 3

    .line 100
    invoke-static {}, Lnet/Sync;->access$1()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lnet/Sync;->access$0()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method


# virtual methods
.method public await()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lnet/Sync$Ticket;->latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V

    return-void
.end method

.method public await(JLjava/util/concurrent/TimeUnit;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lnet/Sync$Ticket;->latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    return p1
.end method

.method public expired()V
    .locals 0

    .line 113
    invoke-direct {p0}, Lnet/Sync$Ticket;->countDown()V

    return-void
.end method

.method public getCallback()Lnet/Sync$ResultCallback;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lnet/Sync$ResultCallback<",
            "TRES;>;"
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lnet/Sync$Ticket;->callback:Lnet/Sync$ResultCallback;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 142
    iget-object v0, p0, Lnet/Sync$Ticket;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getStartTime()J
    .locals 2

    .line 158
    iget-wide v0, p0, Lnet/Sync$Ticket;->startTime:J

    return-wide v0
.end method

.method public getTimeout()J
    .locals 2

    .line 154
    iget-wide v0, p0, Lnet/Sync$Ticket;->timeout:J

    return-wide v0
.end method

.method public isDone()Z
    .locals 5

    .line 121
    iget-object v0, p0, Lnet/Sync$Ticket;->latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public notifyResponse(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TRES;)V"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lnet/Sync$Ticket;->response:Ljava/lang/Object;

    .line 126
    iget-object v0, p0, Lnet/Sync$Ticket;->callback:Lnet/Sync$ResultCallback;

    if-eqz v0, :cond_0

    .line 127
    invoke-interface {v0, p1}, Lnet/Sync$ResultCallback;->onReturn(Ljava/lang/Object;)V

    .line 130
    :cond_0
    invoke-direct {p0}, Lnet/Sync$Ticket;->countDown()V

    return-void
.end method

.method public request()Lnet/Sync$Id;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TREQ;"
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lnet/Sync$Ticket;->request:Lnet/Sync$Id;

    return-object v0
.end method

.method public response()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TRES;"
        }
    .end annotation

    .line 150
    iget-object v0, p0, Lnet/Sync$Ticket;->response:Ljava/lang/Object;

    return-object v0
.end method

.method public setCallback(Lnet/Sync$ResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/Sync$ResultCallback<",
            "TRES;>;)V"
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lnet/Sync$Ticket;->callback:Lnet/Sync$ResultCallback;

    return-void
.end method
