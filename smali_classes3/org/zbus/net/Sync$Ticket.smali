.class public Lorg/zbus/net/Sync$Ticket;
.super Ljava/lang/Object;
.source "Sync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/net/Sync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Ticket"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<REQ::",
        "Lorg/zbus/net/Sync$Id;",
        "RES:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private callback:Lorg/zbus/net/Sync$ResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/zbus/net/Sync$ResultCallback<",
            "TRES;>;"
        }
    .end annotation
.end field

.field private id:Ljava/lang/String;

.field private latch:Ljava/util/concurrent/CountDownLatch;

.field private request:Lorg/zbus/net/Sync$Id;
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
.method public constructor <init>(Lorg/zbus/net/Sync$Id;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;J)V"
        }
    .end annotation

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lorg/zbus/net/Sync$Ticket;->latch:Ljava/util/concurrent/CountDownLatch;

    const-string v0, ""

    .line 60
    iput-object v0, p0, Lorg/zbus/net/Sync$Ticket;->id:Ljava/lang/String;

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lorg/zbus/net/Sync$Ticket;->request:Lorg/zbus/net/Sync$Id;

    .line 62
    iput-object v0, p0, Lorg/zbus/net/Sync$Ticket;->response:Ljava/lang/Object;

    .line 63
    iput-object v0, p0, Lorg/zbus/net/Sync$Ticket;->callback:Lorg/zbus/net/Sync$ResultCallback;

    const-wide/16 v0, 0x3e8

    .line 65
    iput-wide v0, p0, Lorg/zbus/net/Sync$Ticket;->timeout:J

    .line 66
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/zbus/net/Sync$Ticket;->startTime:J

    .line 70
    invoke-static {}, Lorg/zbus/net/Sync$Ticket;->nextId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/net/Sync$Ticket;->id:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 72
    iget-object v0, p0, Lorg/zbus/net/Sync$Ticket;->id:Ljava/lang/String;

    invoke-interface {p1, v0}, Lorg/zbus/net/Sync$Id;->setId(Ljava/lang/String;)V

    .line 75
    :cond_0
    iput-object p1, p0, Lorg/zbus/net/Sync$Ticket;->request:Lorg/zbus/net/Sync$Id;

    .line 76
    iput-wide p2, p0, Lorg/zbus/net/Sync$Ticket;->timeout:J

    return-void
.end method

.method static synthetic access$200(Lorg/zbus/net/Sync$Ticket;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lorg/zbus/net/Sync$Ticket;->countDown()V

    return-void
.end method

.method private countDown()V
    .locals 1

    .line 101
    iget-object v0, p0, Lorg/zbus/net/Sync$Ticket;->latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public static nextId()Ljava/lang/String;
    .locals 3

    .line 80
    invoke-static {}, Lorg/zbus/net/Sync;->access$000()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 83
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lorg/zbus/net/Sync;->access$100()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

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

    .line 93
    iget-object v0, p0, Lorg/zbus/net/Sync$Ticket;->latch:Ljava/util/concurrent/CountDownLatch;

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

    .line 88
    iget-object v0, p0, Lorg/zbus/net/Sync$Ticket;->latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    return p1
.end method

.method public expired()V
    .locals 0

    .line 97
    invoke-direct {p0}, Lorg/zbus/net/Sync$Ticket;->countDown()V

    return-void
.end method

.method public getCallback()Lorg/zbus/net/Sync$ResultCallback;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/zbus/net/Sync$ResultCallback<",
            "TRES;>;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lorg/zbus/net/Sync$Ticket;->callback:Lorg/zbus/net/Sync$ResultCallback;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 124
    iget-object v0, p0, Lorg/zbus/net/Sync$Ticket;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getStartTime()J
    .locals 2

    .line 137
    iget-wide v0, p0, Lorg/zbus/net/Sync$Ticket;->startTime:J

    return-wide v0
.end method

.method public getTimeout()J
    .locals 2

    .line 134
    iget-wide v0, p0, Lorg/zbus/net/Sync$Ticket;->timeout:J

    return-wide v0
.end method

.method public isDone()Z
    .locals 5

    .line 105
    iget-object v0, p0, Lorg/zbus/net/Sync$Ticket;->latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public notifyResponse(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TRES;)V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lorg/zbus/net/Sync$Ticket;->response:Ljava/lang/Object;

    .line 110
    iget-object v0, p0, Lorg/zbus/net/Sync$Ticket;->callback:Lorg/zbus/net/Sync$ResultCallback;

    if-eqz v0, :cond_0

    .line 111
    invoke-interface {v0, p1}, Lorg/zbus/net/Sync$ResultCallback;->onReturn(Ljava/lang/Object;)V

    .line 112
    :cond_0
    invoke-direct {p0}, Lorg/zbus/net/Sync$Ticket;->countDown()V

    return-void
.end method

.method public request()Lorg/zbus/net/Sync$Id;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TREQ;"
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lorg/zbus/net/Sync$Ticket;->request:Lorg/zbus/net/Sync$Id;

    return-object v0
.end method

.method public response()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TRES;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lorg/zbus/net/Sync$Ticket;->response:Ljava/lang/Object;

    return-object v0
.end method

.method public setCallback(Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/net/Sync$ResultCallback<",
            "TRES;>;)V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lorg/zbus/net/Sync$Ticket;->callback:Lorg/zbus/net/Sync$ResultCallback;

    return-void
.end method
