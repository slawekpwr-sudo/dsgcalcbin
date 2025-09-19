.class public Lio/rong/imlib/IRongCallback$MediaMessageUploader;
.super Ljava/lang/Object;
.source "IRongCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/IRongCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaMessageUploader"
.end annotation


# instance fields
.field private callbackWithUploader:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

.field private message:Lio/rong/imlib/model/Message;

.field private pushContent:Ljava/lang/String;

.field private pushData:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p4, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->callbackWithUploader:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    .line 91
    iput-object p1, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->message:Lio/rong/imlib/model/Message;

    .line 92
    iput-object p2, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->pushContent:Ljava/lang/String;

    .line 93
    iput-object p3, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->pushData:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imlib/IRongCallback$MediaMessageUploader;)Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;
    .locals 0

    .line 83
    iget-object p0, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->callbackWithUploader:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    return-object p0
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 122
    iget-object v0, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->callbackWithUploader:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    if-eqz v0, :cond_0

    .line 123
    iget-object v1, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->message:Lio/rong/imlib/model/Message;

    invoke-interface {v0, v1}, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;->onCanceled(Lio/rong/imlib/model/Message;)V

    :cond_0
    return-void
.end method

.method public error()V
    .locals 4

    .line 111
    iget-object v0, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->message:Lio/rong/imlib/model/Message;

    sget-object v1, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 112
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    sget-object v2, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lio/rong/imlib/RongIMClient;->setMessageSentStatus(ILio/rong/imlib/model/Message$SentStatus;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 113
    iget-object v0, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->callbackWithUploader:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    if-eqz v0, :cond_0

    .line 114
    iget-object v1, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->message:Lio/rong/imlib/model/Message;

    sget-object v2, Lio/rong/imlib/RongIMClient$ErrorCode;->RC_MSG_SEND_FAIL:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-interface {v0, v1, v2}, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;->onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void
.end method

.method public success(Landroid/net/Uri;)V
    .locals 4

    if-nez p1, :cond_1

    const-string p1, "MediaMessageUploader"

    const-string v0, "uploadedUri is null."

    .line 134
    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object p1, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->callbackWithUploader:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    if-eqz p1, :cond_0

    .line 136
    iget-object v0, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->message:Lio/rong/imlib/model/Message;

    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->RC_MSG_SEND_FAIL:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-interface {p1, v0, v1}, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;->onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void

    .line 140
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/MediaMessageContent;

    .line 141
    invoke-virtual {v0, p1}, Lio/rong/message/MediaMessageContent;->setMediaUrl(Landroid/net/Uri;)V

    .line 142
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->message:Lio/rong/imlib/model/Message;

    iget-object v1, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->pushContent:Ljava/lang/String;

    iget-object v2, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->pushData:Ljava/lang/String;

    new-instance v3, Lio/rong/imlib/IRongCallback$MediaMessageUploader$1;

    invoke-direct {v3, p0}, Lio/rong/imlib/IRongCallback$MediaMessageUploader$1;-><init>(Lio/rong/imlib/IRongCallback$MediaMessageUploader;)V

    invoke-virtual {p1, v0, v1, v2, v3}, Lio/rong/imlib/RongIMClient;->sendMediaMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;)V

    return-void
.end method

.method public update(I)V
    .locals 2

    .line 102
    iget-object v0, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->callbackWithUploader:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    if-eqz v0, :cond_0

    .line 103
    iget-object v1, p0, Lio/rong/imlib/IRongCallback$MediaMessageUploader;->message:Lio/rong/imlib/model/Message;

    invoke-interface {v0, v1, p1}, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;->onProgress(Lio/rong/imlib/model/Message;I)V

    :cond_0
    return-void
.end method
