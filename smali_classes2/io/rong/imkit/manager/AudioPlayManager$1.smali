.class Lio/rong/imkit/manager/AudioPlayManager$1;
.super Ljava/lang/Object;
.source "AudioPlayManager.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/manager/AudioPlayManager;->onSensorChanged(Landroid/hardware/SensorEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/manager/AudioPlayManager;

.field final synthetic val$positions:I


# direct methods
.method constructor <init>(Lio/rong/imkit/manager/AudioPlayManager;I)V
    .locals 0

    .line 63
    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$1;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    iput p2, p0, Lio/rong/imkit/manager/AudioPlayManager$1;->val$positions:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 66
    iget v0, p0, Lio/rong/imkit/manager/AudioPlayManager$1;->val$positions:I

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    return-void
.end method
