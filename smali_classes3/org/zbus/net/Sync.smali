.class public Lorg/zbus/net/Sync;
.super Ljava/lang/Object;
.source "Sync.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/net/Sync$ResultCallback;,
        Lorg/zbus/net/Sync$Id;,
        Lorg/zbus/net/Sync$Ticket;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<REQ::",
        "Lorg/zbus/net/Sync$Id;",
        "RES::",
        "Lorg/zbus/net/Sync$Id;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static idGenerator:Ljava/util/concurrent/atomic/AtomicLong;

.field private static useUuid:Z


# instance fields
.field private tickets:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/Sync$Ticket<",
            "TREQ;TRES;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 45
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lorg/zbus/net/Sync;->idGenerator:Ljava/util/concurrent/atomic/AtomicLong;

    const/4 v0, 0x1

    .line 46
    sput-boolean v0, Lorg/zbus/net/Sync;->useUuid:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 44
    sget-boolean v0, Lorg/zbus/net/Sync;->useUuid:Z

    return v0
.end method

.method static synthetic access$100()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    .line 44
    sget-object v0, Lorg/zbus/net/Sync;->idGenerator:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method public static enableUuid(Z)V
    .locals 0

    .line 48
    sput-boolean p0, Lorg/zbus/net/Sync;->useUuid:Z

    return-void
.end method


# virtual methods
.method public clearTicket()V
    .locals 2

    .line 171
    iget-object v0, p0, Lorg/zbus/net/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/Sync$Ticket;

    .line 172
    invoke-static {v1}, Lorg/zbus/net/Sync$Ticket;->access$200(Lorg/zbus/net/Sync$Ticket;)V

    goto :goto_0

    .line 174
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    return-void
.end method

.method public createTicket(Lorg/zbus/net/Sync$Id;J)Lorg/zbus/net/Sync$Ticket;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;J)",
            "Lorg/zbus/net/Sync$Ticket<",
            "TREQ;TRES;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 150
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/zbus/net/Sync;->createTicket(Lorg/zbus/net/Sync$Id;JLorg/zbus/net/Sync$ResultCallback;)Lorg/zbus/net/Sync$Ticket;

    move-result-object p1

    return-object p1
.end method

.method public createTicket(Lorg/zbus/net/Sync$Id;JLorg/zbus/net/Sync$ResultCallback;)Lorg/zbus/net/Sync$Ticket;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;J",
            "Lorg/zbus/net/Sync$ResultCallback<",
            "TRES;>;)",
            "Lorg/zbus/net/Sync$Ticket<",
            "TREQ;TRES;>;"
        }
    .end annotation

    .line 155
    new-instance v0, Lorg/zbus/net/Sync$Ticket;

    invoke-direct {v0, p1, p2, p3}, Lorg/zbus/net/Sync$Ticket;-><init>(Lorg/zbus/net/Sync$Id;J)V

    .line 156
    invoke-virtual {v0, p4}, Lorg/zbus/net/Sync$Ticket;->setCallback(Lorg/zbus/net/Sync$ResultCallback;)V

    .line 158
    iget-object p1, p0, Lorg/zbus/net/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {v0}, Lorg/zbus/net/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v0}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v0

    .line 159
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "duplicate ticket number."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/zbus/net/Sync$Ticket<",
            "TREQ;TRES;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 146
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/Sync$Ticket;

    return-object p1
.end method

.method public removeTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/zbus/net/Sync$Ticket<",
            "TREQ;TRES;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 167
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/Sync$Ticket;

    return-object p1
.end method
