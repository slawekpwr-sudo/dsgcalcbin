.class public Lcom/yanhua/femv2/acdp2tcp/SendDataObject;
.super Ljava/lang/Object;
.source "SendDataObject.java"


# instance fields
.field private buffer:[B

.field private endIndex:I

.field private id:J

.field private isresend:Z

.field private lastSendTime:J

.field private sendCount:I

.field private sendType:I

.field private startIndex:I

.field private timeout:I


# direct methods
.method public constructor <init>(I[BIIIIJ)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->isresend:Z

    .line 34
    invoke-direct/range {p0 .. p8}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->init(I[BIIIIJ)V

    return-void
.end method

.method private init(I[BIIIIJ)V
    .locals 0

    .line 112
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->sendType:I

    .line 113
    iput-object p2, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->buffer:[B

    .line 114
    iput p3, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->startIndex:I

    .line 115
    iput p4, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->endIndex:I

    .line 116
    iput p5, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->sendCount:I

    .line 117
    iput p6, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->timeout:I

    .line 118
    iput-wide p7, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->id:J

    return-void
.end method


# virtual methods
.method public declared-synchronized decreaseSendCount()V
    .locals 1

    monitor-enter p0

    .line 107
    :try_start_0
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->sendCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->sendCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getBuffer()[B
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->buffer:[B

    return-object v0
.end method

.method public getEndIndex()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->endIndex:I

    return v0
.end method

.method public getId()J
    .locals 2

    .line 83
    iget-wide v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->id:J

    return-wide v0
.end method

.method public getIsresend()Z
    .locals 1

    .line 27
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->isresend:Z

    return v0
.end method

.method public getLastSendTime()J
    .locals 2

    .line 91
    iget-wide v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->lastSendTime:J

    return-wide v0
.end method

.method public getSendCount()I
    .locals 1

    .line 67
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->sendCount:I

    return v0
.end method

.method public getSendType()I
    .locals 1

    .line 99
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->sendType:I

    return v0
.end method

.method public getStartIndex()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->startIndex:I

    return v0
.end method

.method public getTimeout()I
    .locals 1

    .line 75
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->timeout:I

    return v0
.end method

.method public reset(I[BIIIIJ)V
    .locals 0

    .line 39
    invoke-direct/range {p0 .. p8}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->init(I[BIIIIJ)V

    return-void
.end method

.method public setBuffer([B)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->buffer:[B

    return-void
.end method

.method public setEndIndex(I)V
    .locals 0

    .line 63
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->endIndex:I

    return-void
.end method

.method public setId(J)V
    .locals 0

    .line 87
    iput-wide p1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->id:J

    return-void
.end method

.method public setIsresend(Z)V
    .locals 0

    .line 23
    iput-boolean p1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->isresend:Z

    return-void
.end method

.method public setLastSendTime(J)V
    .locals 0

    .line 95
    iput-wide p1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->lastSendTime:J

    return-void
.end method

.method public setSendCount(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->sendCount:I

    return-void
.end method

.method public setSendType(I)V
    .locals 0

    .line 103
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->sendType:I

    return-void
.end method

.method public setStartIndex(I)V
    .locals 0

    .line 55
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->startIndex:I

    return-void
.end method

.method public setTimeout(I)V
    .locals 0

    .line 79
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->timeout:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SendDataObject{buffer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->buffer:[B

    .line 124
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", startIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->startIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", endIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->endIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sendCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->sendCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", timeout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->timeout:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastSendTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->lastSendTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", sendType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->sendType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isresend="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->isresend:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
