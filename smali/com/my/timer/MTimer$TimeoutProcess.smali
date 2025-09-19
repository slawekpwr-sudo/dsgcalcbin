.class Lcom/my/timer/MTimer$TimeoutProcess;
.super Ljava/lang/Object;
.source "MTimer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/my/timer/MTimer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TimeoutProcess"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/my/timer/MTimer;

.field timerId:J


# direct methods
.method constructor <init>(Lcom/my/timer/MTimer;J)V
    .locals 2

    .line 108
    iput-object p1, p0, Lcom/my/timer/MTimer$TimeoutProcess;->this$0:Lcom/my/timer/MTimer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 106
    iput-wide v0, p0, Lcom/my/timer/MTimer$TimeoutProcess;->timerId:J

    .line 109
    iput-wide p2, p0, Lcom/my/timer/MTimer$TimeoutProcess;->timerId:J

    return-void
.end method


# virtual methods
.method public getTimerId()J
    .locals 2

    .line 117
    iget-wide v0, p0, Lcom/my/timer/MTimer$TimeoutProcess;->timerId:J

    return-wide v0
.end method

.method public run()V
    .locals 3

    .line 113
    iget-object v0, p0, Lcom/my/timer/MTimer$TimeoutProcess;->this$0:Lcom/my/timer/MTimer;

    invoke-static {v0}, Lcom/my/timer/MTimer;->access$000(Lcom/my/timer/MTimer;)Lcom/my/timer/MyTimer$TimeoutCallback;

    move-result-object v0

    iget-wide v1, p0, Lcom/my/timer/MTimer$TimeoutProcess;->timerId:J

    invoke-interface {v0, v1, v2}, Lcom/my/timer/MyTimer$TimeoutCallback;->myTimeoutCallback(J)V

    return-void
.end method
