.class public Lcom/yanhua/tcp/SendDataObject;
.super Ljava/lang/Object;
.source "SendDataObject.java"


# instance fields
.field private buffer:[B

.field private endIndex:I

.field private id:J

.field private isresend:Z

.field private lastSendTime:J

.field private sendCount:I

.field private startIndex:I

.field private timeout:I


# direct methods
.method public constructor <init>([BIIIIJ)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lcom/yanhua/tcp/SendDataObject;->isresend:Z

    .line 31
    invoke-direct/range {p0 .. p7}, Lcom/yanhua/tcp/SendDataObject;->init([BIIIIJ)V

    return-void
.end method

.method private init([BIIIIJ)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/yanhua/tcp/SendDataObject;->buffer:[B

    .line 101
    iput p2, p0, Lcom/yanhua/tcp/SendDataObject;->startIndex:I

    .line 102
    iput p3, p0, Lcom/yanhua/tcp/SendDataObject;->endIndex:I

    .line 103
    iput p4, p0, Lcom/yanhua/tcp/SendDataObject;->sendCount:I

    .line 104
    iput p5, p0, Lcom/yanhua/tcp/SendDataObject;->timeout:I

    .line 105
    iput-wide p6, p0, Lcom/yanhua/tcp/SendDataObject;->id:J

    return-void
.end method


# virtual methods
.method public declared-synchronized decreaseSendCount()V
    .locals 1

    monitor-enter p0

    .line 96
    :try_start_0
    iget v0, p0, Lcom/yanhua/tcp/SendDataObject;->sendCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/yanhua/tcp/SendDataObject;->sendCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getBuffer()[B
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/yanhua/tcp/SendDataObject;->buffer:[B

    return-object v0
.end method

.method public getEndIndex()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/yanhua/tcp/SendDataObject;->endIndex:I

    return v0
.end method

.method public getId()J
    .locals 2

    .line 80
    iget-wide v0, p0, Lcom/yanhua/tcp/SendDataObject;->id:J

    return-wide v0
.end method

.method public getIsresend()Z
    .locals 1

    .line 24
    iget-boolean v0, p0, Lcom/yanhua/tcp/SendDataObject;->isresend:Z

    return v0
.end method

.method public getLastSendTime()J
    .locals 2

    .line 88
    iget-wide v0, p0, Lcom/yanhua/tcp/SendDataObject;->lastSendTime:J

    return-wide v0
.end method

.method public getSendCount()I
    .locals 1

    .line 64
    iget v0, p0, Lcom/yanhua/tcp/SendDataObject;->sendCount:I

    return v0
.end method

.method public getStartIndex()I
    .locals 1

    .line 48
    iget v0, p0, Lcom/yanhua/tcp/SendDataObject;->startIndex:I

    return v0
.end method

.method public getTimeout()I
    .locals 1

    .line 72
    iget v0, p0, Lcom/yanhua/tcp/SendDataObject;->timeout:I

    return v0
.end method

.method public reset([BIIIIJ)V
    .locals 0

    .line 36
    invoke-direct/range {p0 .. p7}, Lcom/yanhua/tcp/SendDataObject;->init([BIIIIJ)V

    return-void
.end method

.method public setBuffer([B)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/yanhua/tcp/SendDataObject;->buffer:[B

    return-void
.end method

.method public setEndIndex(I)V
    .locals 0

    .line 60
    iput p1, p0, Lcom/yanhua/tcp/SendDataObject;->endIndex:I

    return-void
.end method

.method public setId(J)V
    .locals 0

    .line 84
    iput-wide p1, p0, Lcom/yanhua/tcp/SendDataObject;->id:J

    return-void
.end method

.method public setIsresend(Z)V
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/yanhua/tcp/SendDataObject;->isresend:Z

    return-void
.end method

.method public setLastSendTime(J)V
    .locals 0

    .line 92
    iput-wide p1, p0, Lcom/yanhua/tcp/SendDataObject;->lastSendTime:J

    return-void
.end method

.method public setSendCount(I)V
    .locals 0

    .line 68
    iput p1, p0, Lcom/yanhua/tcp/SendDataObject;->sendCount:I

    return-void
.end method

.method public setStartIndex(I)V
    .locals 0

    .line 52
    iput p1, p0, Lcom/yanhua/tcp/SendDataObject;->startIndex:I

    return-void
.end method

.method public setTimeout(I)V
    .locals 0

    .line 76
    iput p1, p0, Lcom/yanhua/tcp/SendDataObject;->timeout:I

    return-void
.end method
