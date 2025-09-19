.class Lio/rong/imkit/manager/AudioPlayManager$5;
.super Ljava/lang/Object;
.source "AudioPlayManager.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/manager/AudioPlayManager;->startPlay(Landroid/content/Context;Landroid/net/Uri;Lio/rong/imkit/manager/IAudioPlayListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/manager/AudioPlayManager;


# direct methods
.method constructor <init>(Lio/rong/imkit/manager/AudioPlayManager;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$5;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 195
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$5;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {p1}, Lio/rong/imkit/manager/AudioPlayManager;->access$200(Lio/rong/imkit/manager/AudioPlayManager;)Lio/rong/imkit/manager/IAudioPlayListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 196
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$5;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {p1}, Lio/rong/imkit/manager/AudioPlayManager;->access$200(Lio/rong/imkit/manager/AudioPlayManager;)Lio/rong/imkit/manager/IAudioPlayListener;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager$5;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {v0}, Lio/rong/imkit/manager/AudioPlayManager;->access$300(Lio/rong/imkit/manager/AudioPlayManager;)Landroid/net/Uri;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/rong/imkit/manager/IAudioPlayListener;->onComplete(Landroid/net/Uri;)V

    .line 197
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$5;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/rong/imkit/manager/AudioPlayManager;->access$202(Lio/rong/imkit/manager/AudioPlayManager;Lio/rong/imkit/manager/IAudioPlayListener;)Lio/rong/imkit/manager/IAudioPlayListener;

    .line 199
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$5;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {p1}, Lio/rong/imkit/manager/AudioPlayManager;->access$400(Lio/rong/imkit/manager/AudioPlayManager;)V

    return-void
.end method
