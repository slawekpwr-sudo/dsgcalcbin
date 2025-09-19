.class public Lorg/zbus/mq/disk/MessageMemoryQueue;
.super Lorg/zbus/mq/disk/MessageQueue;
.source "MessageMemoryQueue.java"


# instance fields
.field private accessToken:Ljava/lang/String;

.field private creator:Ljava/lang/String;

.field private slaveToMq:Ljava/lang/String;

.field private support:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lorg/zbus/net/http/Message;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Lorg/zbus/mq/disk/MessageQueue;-><init>()V

    .line 31
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->support:Ljava/util/concurrent/LinkedBlockingQueue;

    return-void
.end method


# virtual methods
.method public getAccessToken()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->accessToken:Ljava/lang/String;

    return-object v0
.end method

.method public getCreator()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->creator:Ljava/lang/String;

    return-object v0
.end method

.method public getMasterMq()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->slaveToMq:Ljava/lang/String;

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/zbus/net/http/Message;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->support:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic offer(Ljava/lang/Object;)Z
    .locals 0

    .line 30
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1}, Lorg/zbus/mq/disk/MessageMemoryQueue;->offer(Lorg/zbus/net/http/Message;)Z

    move-result p1

    return p1
.end method

.method public offer(Lorg/zbus/net/http/Message;)Z
    .locals 1

    .line 38
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->support:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic peek()Ljava/lang/Object;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lorg/zbus/mq/disk/MessageMemoryQueue;->peek()Lorg/zbus/net/http/Message;

    move-result-object v0

    return-object v0
.end method

.method public peek()Lorg/zbus/net/http/Message;
    .locals 1

    .line 48
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->support:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/net/http/Message;

    return-object v0
.end method

.method public bridge synthetic poll()Ljava/lang/Object;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lorg/zbus/mq/disk/MessageMemoryQueue;->poll()Lorg/zbus/net/http/Message;

    move-result-object v0

    return-object v0
.end method

.method public poll()Lorg/zbus/net/http/Message;
    .locals 1

    .line 43
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->support:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/net/http/Message;

    return-object v0
.end method

.method public setAccessToken(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->accessToken:Ljava/lang/String;

    return-void
.end method

.method public setCreator(Ljava/lang/String;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->creator:Ljava/lang/String;

    return-void
.end method

.method public setMasterMq(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->slaveToMq:Ljava/lang/String;

    return-void
.end method

.method public size()I
    .locals 1

    .line 68
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageMemoryQueue;->support:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    return v0
.end method
