.class Lio/rong/imkit/manager/AudioRecordManager$IdleState;
.super Lio/rong/imkit/manager/IAudioState;
.source "AudioRecordManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/manager/AudioRecordManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "IdleState"
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/manager/AudioRecordManager;


# direct methods
.method public constructor <init>(Lio/rong/imkit/manager/AudioRecordManager;)V
    .locals 1

    .line 101
    iput-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    invoke-direct {p0}, Lio/rong/imkit/manager/IAudioState;-><init>()V

    const-string p1, "AudioRecordManager"

    const-string v0, "IdleState"

    .line 102
    invoke-static {p1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method enter()V
    .locals 2

    .line 107
    invoke-super {p0}, Lio/rong/imkit/manager/IAudioState;->enter()V

    .line 108
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    invoke-static {v0}, Lio/rong/imkit/manager/AudioRecordManager;->access$100(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 109
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    invoke-static {v0}, Lio/rong/imkit/manager/AudioRecordManager;->access$100(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 110
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    invoke-static {v0}, Lio/rong/imkit/manager/AudioRecordManager;->access$100(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 111
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    invoke-static {v0}, Lio/rong/imkit/manager/AudioRecordManager;->access$100(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method handleMessage(Lio/rong/imkit/manager/AudioStateMessage;)V
    .locals 2

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IdleState handleMessage : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lio/rong/imkit/manager/AudioStateMessage;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRecordManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget p1, p1, Lio/rong/imkit/manager/AudioStateMessage;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 120
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    invoke-static {p1}, Lio/rong/imkit/manager/AudioRecordManager;->access$200(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/imkit/manager/AudioRecordManager;->access$300(Lio/rong/imkit/manager/AudioRecordManager;Landroid/view/View;)V

    .line 121
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    invoke-static {p1}, Lio/rong/imkit/manager/AudioRecordManager;->access$400(Lio/rong/imkit/manager/AudioRecordManager;)V

    .line 122
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    invoke-static {p1}, Lio/rong/imkit/manager/AudioRecordManager;->access$500(Lio/rong/imkit/manager/AudioRecordManager;)V

    .line 123
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lio/rong/imkit/manager/AudioRecordManager;->access$602(Lio/rong/imkit/manager/AudioRecordManager;J)J

    .line 124
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    iget-object v0, p1, Lio/rong/imkit/manager/AudioRecordManager;->recordState:Lio/rong/imkit/manager/IAudioState;

    invoke-static {p1, v0}, Lio/rong/imkit/manager/AudioRecordManager;->access$702(Lio/rong/imkit/manager/AudioRecordManager;Lio/rong/imkit/manager/IAudioState;)Lio/rong/imkit/manager/IAudioState;

    .line 125
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lio/rong/imkit/manager/AudioRecordManager;->sendEmptyMessage(I)V

    :goto_0
    return-void
.end method
