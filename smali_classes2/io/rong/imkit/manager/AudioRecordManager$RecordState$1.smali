.class Lio/rong/imkit/manager/AudioRecordManager$RecordState$1;
.super Ljava/lang/Object;
.source "AudioRecordManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/manager/AudioRecordManager$RecordState;->handleMessage(Lio/rong/imkit/manager/AudioStateMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/manager/AudioRecordManager$RecordState;

.field final synthetic val$checked:Z


# direct methods
.method constructor <init>(Lio/rong/imkit/manager/AudioRecordManager$RecordState;Z)V
    .locals 0

    .line 158
    iput-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager$RecordState$1;->this$1:Lio/rong/imkit/manager/AudioRecordManager$RecordState;

    iput-boolean p2, p0, Lio/rong/imkit/manager/AudioRecordManager$RecordState$1;->val$checked:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 161
    invoke-static {}, Lio/rong/imkit/manager/AudioStateMessage;->obtain()Lio/rong/imkit/manager/AudioStateMessage;

    move-result-object v0

    const/16 v1, 0x9

    .line 162
    iput v1, v0, Lio/rong/imkit/manager/AudioStateMessage;->what:I

    .line 163
    iget-boolean v1, p0, Lio/rong/imkit/manager/AudioRecordManager$RecordState$1;->val$checked:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lio/rong/imkit/manager/AudioStateMessage;->obj:Ljava/lang/Object;

    .line 164
    iget-object v1, p0, Lio/rong/imkit/manager/AudioRecordManager$RecordState$1;->this$1:Lio/rong/imkit/manager/AudioRecordManager$RecordState;

    iget-object v1, v1, Lio/rong/imkit/manager/AudioRecordManager$RecordState;->this$0:Lio/rong/imkit/manager/AudioRecordManager;

    invoke-virtual {v1, v0}, Lio/rong/imkit/manager/AudioRecordManager;->sendMessage(Lio/rong/imkit/manager/AudioStateMessage;)V

    return-void
.end method
