.class Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;
.super Ljava/lang/Object;
.source "VoiceMessageItemProvider.java"

# interfaces
.implements Lio/rong/imkit/manager/IAudioPlayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VoiceMessagePlayListener"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private holder:Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$ViewHolder;

.field private listened:Z

.field private message:Lio/rong/imkit/model/UIMessage;

.field final synthetic this$0:Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;


# direct methods
.method public constructor <init>(Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;Landroid/content/Context;Lio/rong/imkit/model/UIMessage;Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$ViewHolder;Z)V
    .locals 0

    .line 192
    iput-object p1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->this$0:Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    iput-object p2, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->context:Landroid/content/Context;

    .line 194
    iput-object p3, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    .line 195
    iput-object p4, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->holder:Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$ViewHolder;

    .line 196
    iput-boolean p5, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->listened:Z

    return-void
.end method


# virtual methods
.method public onComplete(Landroid/net/Uri;)V
    .locals 4

    .line 219
    invoke-static {}, Lio/rong/imkit/model/Event$PlayAudioEvent;->obtain()Lio/rong/imkit/model/Event$PlayAudioEvent;

    move-result-object p1

    .line 220
    iget-object v0, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v0

    iput v0, p1, Lio/rong/imkit/model/Event$PlayAudioEvent;->messageId:I

    .line 222
    iget-object v0, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->isListening()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 224
    :try_start_0
    iget-object v0, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$bool;->rc_play_audio_continuous:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p1, Lio/rong/imkit/model/Event$PlayAudioEvent;->continuously:Z
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 226
    invoke-virtual {v0}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    .line 229
    :cond_0
    :goto_0
    iget-boolean v0, p1, Lio/rong/imkit/model/Event$PlayAudioEvent;->continuously:Z

    if-eqz v0, :cond_1

    .line 230
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 232
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lio/rong/imkit/model/UIMessage;->setListening(Z)V

    .line 233
    iget-object p1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->this$0:Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;

    iget-object v1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->context:Landroid/content/Context;

    iget-object v2, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->holder:Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$ViewHolder;

    iget-object v3, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-static {p1, v1, v2, v3, v0}, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;->access$100(Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;Landroid/content/Context;Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$ViewHolder;Lio/rong/imkit/model/UIMessage;Z)V

    return-void
.end method

.method public onStart(Landroid/net/Uri;)V
    .locals 4

    .line 201
    iget-object p1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lio/rong/imkit/model/UIMessage;->continuePlayAudio:Z

    const/4 v0, 0x1

    .line 202
    invoke-virtual {p1, v0}, Lio/rong/imkit/model/UIMessage;->setListening(Z)V

    .line 203
    iget-object p1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/model/Message$ReceivedStatus;->setListened()V

    .line 204
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v1

    iget-object v2, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v3}, Lio/rong/imlib/RongIMClient;->setMessageReceivedStatus(ILio/rong/imlib/model/Message$ReceivedStatus;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 205
    iget-object p1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->this$0:Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;

    iget-object v1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->context:Landroid/content/Context;

    iget-object v2, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->holder:Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$ViewHolder;

    iget-object v3, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-static {p1, v1, v2, v3, v0}, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;->access$100(Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;Landroid/content/Context;Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$ViewHolder;Lio/rong/imkit/model/UIMessage;Z)V

    .line 206
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lio/rong/imkit/model/Event$AudioListenedEvent;

    iget-object v1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/rong/imkit/model/Event$AudioListenedEvent;-><init>(Lio/rong/imlib/model/Message;)V

    invoke-virtual {p1, v0}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public onStop(Landroid/net/Uri;)V
    .locals 4

    .line 211
    iget-object p1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    instance-of p1, p1, Lio/rong/message/VoiceMessage;

    if-eqz p1, :cond_0

    .line 212
    iget-object p1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lio/rong/imkit/model/UIMessage;->setListening(Z)V

    .line 213
    iget-object p1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->this$0:Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;

    iget-object v1, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->context:Landroid/content/Context;

    iget-object v2, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->holder:Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$ViewHolder;

    iget-object v3, p0, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$VoiceMessagePlayListener;->message:Lio/rong/imkit/model/UIMessage;

    invoke-static {p1, v1, v2, v3, v0}, Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;->access$100(Lio/rong/imkit/widget/provider/VoiceMessageItemProvider;Landroid/content/Context;Lio/rong/imkit/widget/provider/VoiceMessageItemProvider$ViewHolder;Lio/rong/imkit/model/UIMessage;Z)V

    :cond_0
    return-void
.end method
