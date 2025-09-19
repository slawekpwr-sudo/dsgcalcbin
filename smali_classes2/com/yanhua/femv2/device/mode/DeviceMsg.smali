.class public Lcom/yanhua/femv2/device/mode/DeviceMsg;
.super Ljava/lang/Object;
.source "DeviceMsg.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private check:Ljava/util/Timer;

.field private endSend:J

.field private isRepeat:Z

.field private latch:Ljava/util/concurrent/CountDownLatch;

.field private mTimeoutTimer:Ljava/util/Timer;

.field private recvData:[B

.field private repeatCount:I

.field private sendData:[B

.field private startSend:J

.field private timeout:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 18
    iput-wide v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->startSend:J

    .line 19
    iput-wide v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->endSend:J

    const/4 v0, 0x3

    .line 21
    iput v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->timeout:I

    .line 22
    iput v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->repeatCount:I

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->isRepeat:Z

    return-void
.end method

.method public constructor <init>([B)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 18
    iput-wide v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->startSend:J

    .line 19
    iput-wide v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->endSend:J

    const/4 v0, 0x3

    .line 21
    iput v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->timeout:I

    .line 22
    iput v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->repeatCount:I

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->isRepeat:Z

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->sendData:[B

    .line 33
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->latch:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method

.method public constructor <init>([BI)V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 18
    iput-wide v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->startSend:J

    .line 19
    iput-wide v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->endSend:J

    const/4 v0, 0x3

    .line 21
    iput v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->timeout:I

    .line 22
    iput v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->repeatCount:I

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->isRepeat:Z

    .line 37
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->sendData:[B

    .line 38
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->latch:Ljava/util/concurrent/CountDownLatch;

    .line 39
    iput p2, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->timeout:I

    .line 40
    new-instance p1, Ljava/util/Timer;

    invoke-direct {p1}, Ljava/util/Timer;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->mTimeoutTimer:Ljava/util/Timer;

    return-void
.end method


# virtual methods
.method public check()V
    .locals 4

    .line 116
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->check:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    const/4 v0, 0x0

    .line 118
    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->check:Ljava/util/Timer;

    .line 120
    :cond_0
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->check:Ljava/util/Timer;

    .line 121
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->check:Ljava/util/Timer;

    new-instance v1, Lcom/yanhua/femv2/device/mode/DeviceMsg$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/mode/DeviceMsg$1;-><init>(Lcom/yanhua/femv2/device/mode/DeviceMsg;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method public getCheck()Ljava/util/Timer;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->check:Ljava/util/Timer;

    return-object v0
.end method

.method public getEndSend()J
    .locals 2

    .line 108
    iget-wide v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->endSend:J

    return-wide v0
.end method

.method public getLatch()Ljava/util/concurrent/CountDownLatch;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->latch:Ljava/util/concurrent/CountDownLatch;

    return-object v0
.end method

.method public getRecvData()[B
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->recvData:[B

    return-object v0
.end method

.method public getRepeatCount()I
    .locals 1

    .line 76
    iget v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->repeatCount:I

    return v0
.end method

.method public getSendData()[B
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->sendData:[B

    return-object v0
.end method

.method public getStartSend()J
    .locals 2

    .line 100
    iget-wide v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->startSend:J

    return-wide v0
.end method

.method public getTimeout()I
    .locals 1

    .line 60
    iget v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->timeout:I

    return v0
.end method

.method public getTimeoutTimer()Ljava/util/Timer;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->mTimeoutTimer:Ljava/util/Timer;

    return-object v0
.end method

.method public isRepeat()Z
    .locals 1

    .line 84
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->isRepeat:Z

    return v0
.end method

.method public setCheck(Ljava/util/Timer;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->check:Ljava/util/Timer;

    return-void
.end method

.method public setEndSend(J)V
    .locals 0

    .line 112
    iput-wide p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->endSend:J

    return-void
.end method

.method public setLatch(Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->latch:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method

.method public setRecvData([B)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->recvData:[B

    return-void
.end method

.method public setRepeat(Z)V
    .locals 0

    .line 88
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->isRepeat:Z

    return-void
.end method

.method public setRepeatCount(I)V
    .locals 0

    .line 80
    iput p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->repeatCount:I

    return-void
.end method

.method public setSendData([B)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->sendData:[B

    return-void
.end method

.method public setStartSend(J)V
    .locals 0

    .line 104
    iput-wide p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->startSend:J

    return-void
.end method

.method public setTimeout(I)V
    .locals 0

    .line 64
    iput p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->timeout:I

    return-void
.end method

.method public setTimeoutTimer(Ljava/util/Timer;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceMsg;->mTimeoutTimer:Ljava/util/Timer;

    return-void
.end method
