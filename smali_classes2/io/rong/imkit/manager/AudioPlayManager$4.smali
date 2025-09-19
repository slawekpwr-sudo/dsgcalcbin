.class Lio/rong/imkit/manager/AudioPlayManager$4;
.super Ljava/lang/Object;
.source "AudioPlayManager.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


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

    .line 163
    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$4;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .locals 2

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OnAudioFocusChangeListener "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioPlayManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager$4;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {v0}, Lio/rong/imkit/manager/AudioPlayManager;->access$000(Lio/rong/imkit/manager/AudioPlayManager;)Landroid/media/AudioManager;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    .line 167
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$4;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {p1}, Lio/rong/imkit/manager/AudioPlayManager;->access$000(Lio/rong/imkit/manager/AudioPlayManager;)Landroid/media/AudioManager;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager$4;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {v0}, Lio/rong/imkit/manager/AudioPlayManager;->access$100(Lio/rong/imkit/manager/AudioPlayManager;)Landroid/media/AudioManager$OnAudioFocusChangeListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    .line 168
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$4;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/rong/imkit/manager/AudioPlayManager;->access$102(Lio/rong/imkit/manager/AudioPlayManager;Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 170
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$4;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {p1}, Lio/rong/imkit/manager/AudioPlayManager;->access$200(Lio/rong/imkit/manager/AudioPlayManager;)Lio/rong/imkit/manager/IAudioPlayListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 171
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$4;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {p1}, Lio/rong/imkit/manager/AudioPlayManager;->access$200(Lio/rong/imkit/manager/AudioPlayManager;)Lio/rong/imkit/manager/IAudioPlayListener;

    move-result-object p1

    iget-object v1, p0, Lio/rong/imkit/manager/AudioPlayManager$4;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {v1}, Lio/rong/imkit/manager/AudioPlayManager;->access$300(Lio/rong/imkit/manager/AudioPlayManager;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {p1, v1}, Lio/rong/imkit/manager/IAudioPlayListener;->onComplete(Landroid/net/Uri;)V

    .line 172
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$4;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {p1, v0}, Lio/rong/imkit/manager/AudioPlayManager;->access$202(Lio/rong/imkit/manager/AudioPlayManager;Lio/rong/imkit/manager/IAudioPlayListener;)Lio/rong/imkit/manager/IAudioPlayListener;

    .line 174
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager$4;->this$0:Lio/rong/imkit/manager/AudioPlayManager;

    invoke-static {p1}, Lio/rong/imkit/manager/AudioPlayManager;->access$400(Lio/rong/imkit/manager/AudioPlayManager;)V

    :cond_1
    return-void
.end method
