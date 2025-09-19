.class public Lorg/zbus/mq/disk/MessageDiskQueue;
.super Lorg/zbus/mq/disk/MessageQueue;
.source "MessageDiskQueue.java"


# instance fields
.field private final diskQueue:Lorg/zbus/mq/disk/DiskQueue;

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILorg/zbus/mq/disk/DiskQueue;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lorg/zbus/mq/disk/MessageQueue;-><init>()V

    .line 34
    iput-object p1, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->name:Ljava/lang/String;

    .line 35
    iput-object p3, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    .line 36
    iget-object p1, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    invoke-virtual {p1, p2}, Lorg/zbus/mq/disk/DiskQueue;->setFlag(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/zbus/mq/disk/DiskQueue;)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, v0, p2}, Lorg/zbus/mq/disk/MessageDiskQueue;-><init>(Ljava/lang/String;ILorg/zbus/mq/disk/DiskQueue;)V

    return-void
.end method


# virtual methods
.method public getAccessToken()Ljava/lang/String;
    .locals 2

    .line 86
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/zbus/mq/disk/DiskQueue;->getExt(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCreator()Ljava/lang/String;
    .locals 2

    .line 96
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/zbus/mq/disk/DiskQueue;->getExt(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDiskQueue()Lorg/zbus/mq/disk/DiskQueue;
    .locals 1

    .line 105
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    return-object v0
.end method

.method public getMasterMq()Ljava/lang/String;
    .locals 2

    .line 76
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/zbus/mq/disk/DiskQueue;->getExt(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->name:Ljava/lang/String;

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

    .line 66
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public bridge synthetic offer(Ljava/lang/Object;)Z
    .locals 0

    .line 29
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1}, Lorg/zbus/mq/disk/MessageDiskQueue;->offer(Lorg/zbus/net/http/Message;)Z

    move-result p1

    return p1
.end method

.method public offer(Lorg/zbus/net/http/Message;)Z
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->toBytes()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/zbus/mq/disk/DiskQueue;->offer([B)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic peek()Ljava/lang/Object;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lorg/zbus/mq/disk/MessageDiskQueue;->peek()Lorg/zbus/net/http/Message;

    move-result-object v0

    return-object v0
.end method

.method public peek()Lorg/zbus/net/http/Message;
    .locals 1

    .line 61
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public bridge synthetic poll()Ljava/lang/Object;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lorg/zbus/mq/disk/MessageDiskQueue;->poll()Lorg/zbus/net/http/Message;

    move-result-object v0

    return-object v0
.end method

.method public poll()Lorg/zbus/net/http/Message;
    .locals 1

    .line 54
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueue;->poll()[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 56
    :cond_0
    invoke-static {v0}, Lorg/zbus/net/http/Message;->parse([B)Lorg/zbus/net/http/Message;

    move-result-object v0

    return-object v0
.end method

.method public setAccessToken(Ljava/lang/String;)V
    .locals 2

    .line 91
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lorg/zbus/mq/disk/DiskQueue;->setExt(ILjava/lang/String;)V

    return-void
.end method

.method public setCreator(Ljava/lang/String;)V
    .locals 2

    .line 101
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lorg/zbus/mq/disk/DiskQueue;->setExt(ILjava/lang/String;)V

    return-void
.end method

.method public setMasterMq(Ljava/lang/String;)V
    .locals 2

    .line 81
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lorg/zbus/mq/disk/DiskQueue;->setExt(ILjava/lang/String;)V

    return-void
.end method

.method public size()I
    .locals 1

    .line 71
    iget-object v0, p0, Lorg/zbus/mq/disk/MessageDiskQueue;->diskQueue:Lorg/zbus/mq/disk/DiskQueue;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueue;->size()I

    move-result v0

    return v0
.end method
