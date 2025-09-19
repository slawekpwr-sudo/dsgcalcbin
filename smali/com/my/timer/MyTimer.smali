.class public Lcom/my/timer/MyTimer;
.super Ljava/lang/Object;
.source "MyTimer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/my/timer/MyTimer$TimeoutCallback;
    }
.end annotation


# instance fields
.field private final mTimer:Lcom/my/timer/MTimer;


# direct methods
.method public constructor <init>(ILjava/lang/Object;I)V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance v0, Lcom/my/timer/MTimer;

    invoke-direct {v0, p1, p2, p3}, Lcom/my/timer/MTimer;-><init>(ILjava/lang/Object;I)V

    iput-object v0, p0, Lcom/my/timer/MyTimer;->mTimer:Lcom/my/timer/MTimer;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;I)V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Lcom/my/timer/MTimer;

    invoke-direct {v0, p1, p2}, Lcom/my/timer/MTimer;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lcom/my/timer/MyTimer;->mTimer:Lcom/my/timer/MTimer;

    return-void
.end method


# virtual methods
.method public cancel(J)V
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/my/timer/MyTimer;->mTimer:Lcom/my/timer/MTimer;

    invoke-virtual {v0, p1, p2}, Lcom/my/timer/MTimer;->cancel(J)V

    return-void
.end method

.method public reStart(J)J
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/my/timer/MyTimer;->mTimer:Lcom/my/timer/MTimer;

    invoke-virtual {v0, p1, p2}, Lcom/my/timer/MTimer;->reStart(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public reStart(JJ)J
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/my/timer/MyTimer;->mTimer:Lcom/my/timer/MTimer;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/my/timer/MTimer;->reStart(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public setTimeoutSec(I)V
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/my/timer/MyTimer;->mTimer:Lcom/my/timer/MTimer;

    invoke-virtual {v0, p1}, Lcom/my/timer/MTimer;->setTimeoutSec(I)V

    return-void
.end method

.method public start()J
    .locals 2

    .line 18
    iget-object v0, p0, Lcom/my/timer/MyTimer;->mTimer:Lcom/my/timer/MTimer;

    invoke-virtual {v0}, Lcom/my/timer/MTimer;->start()J

    move-result-wide v0

    return-wide v0
.end method

.method public start(J)J
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/my/timer/MyTimer;->mTimer:Lcom/my/timer/MTimer;

    invoke-virtual {v0, p1, p2}, Lcom/my/timer/MTimer;->start(J)J

    move-result-wide p1

    return-wide p1
.end method
