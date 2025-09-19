.class public Lnet/Sync;
.super Ljava/lang/Object;
.source "Sync.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/Sync$Id;,
        Lnet/Sync$ResultCallback;,
        Lnet/Sync$Ticket;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<REQ::",
        "Lnet/Sync$Id;",
        "RES::",
        "Lnet/Sync$Id;",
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
            "Lnet/Sync$Ticket<",
            "TREQ;TRES;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 16
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lnet/Sync;->idGenerator:Ljava/util/concurrent/atomic/AtomicLong;

    const/4 v0, 0x0

    .line 17
    sput-boolean v0, Lnet/Sync;->useUuid:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lnet/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method

.method static synthetic access$0()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    .line 16
    sget-object v0, Lnet/Sync;->idGenerator:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$1()Z
    .locals 1

    .line 17
    sget-boolean v0, Lnet/Sync;->useUuid:Z

    return v0
.end method

.method public static enableUuid(Z)V
    .locals 0

    .line 24
    sput-boolean p0, Lnet/Sync;->useUuid:Z

    return-void
.end method


# virtual methods
.method public clearTicket()V
    .locals 2

    .line 57
    iget-object v0, p0, Lnet/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 59
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 64
    iget-object v0, p0, Lnet/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    return-void

    .line 60
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/Sync$Ticket;

    .line 61
    invoke-static {v1}, Lnet/Sync$Ticket;->access$0(Lnet/Sync$Ticket;)V

    goto :goto_0
.end method

.method public createTicket(Lnet/Sync$Id;J)Lnet/Sync$Ticket;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;J)",
            "Lnet/Sync$Ticket<",
            "TREQ;TRES;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 32
    invoke-virtual {p0, p1, p2, p3, v0}, Lnet/Sync;->createTicket(Lnet/Sync$Id;JLnet/Sync$ResultCallback;)Lnet/Sync$Ticket;

    move-result-object p1

    return-object p1
.end method

.method public createTicket(Lnet/Sync$Id;JLnet/Sync$ResultCallback;)Lnet/Sync$Ticket;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;J",
            "Lnet/Sync$ResultCallback<",
            "TRES;>;)",
            "Lnet/Sync$Ticket<",
            "TREQ;TRES;>;"
        }
    .end annotation

    .line 36
    new-instance v0, Lnet/Sync$Ticket;

    invoke-direct {v0, p1, p2, p3}, Lnet/Sync$Ticket;-><init>(Lnet/Sync$Id;J)V

    .line 37
    invoke-virtual {v0, p4}, Lnet/Sync$Ticket;->setCallback(Lnet/Sync$ResultCallback;)V

    .line 38
    iget-object p1, p0, Lnet/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {v0}, Lnet/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v0}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v0

    .line 39
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "duplicate ticket number."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getTicket(Ljava/lang/String;)Lnet/Sync$Ticket;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lnet/Sync$Ticket<",
            "TREQ;TRES;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 28
    :cond_0
    iget-object v0, p0, Lnet/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/Sync$Ticket;

    :goto_0
    return-object p1
.end method

.method public removeTicket(Ljava/lang/String;)Lnet/Sync$Ticket;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lnet/Sync$Ticket<",
            "TREQ;TRES;>;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 47
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 50
    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "netty:removeTicket:id:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",iscontainsKey:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lnet/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 51
    iget-object v0, p0, Lnet/Sync;->tickets:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/Sync$Ticket;

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
