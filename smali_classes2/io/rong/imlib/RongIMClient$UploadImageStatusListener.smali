.class public Lio/rong/imlib/RongIMClient$UploadImageStatusListener;
.super Ljava/lang/Object;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongIMClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "UploadImageStatusListener"
.end annotation


# instance fields
.field private callback:Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

.field private message:Lio/rong/imlib/model/Message;

.field private pushContent:Ljava/lang/String;

.field private pushData:Ljava/lang/String;

.field final synthetic this$0:Lio/rong/imlib/RongIMClient;


# direct methods
.method public constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;)V
    .locals 0

    .line 7737
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7738
    iput-object p5, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->callback:Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

    .line 7739
    iput-object p2, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->message:Lio/rong/imlib/model/Message;

    .line 7740
    iput-object p3, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->pushContent:Ljava/lang/String;

    .line 7741
    iput-object p4, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->pushData:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$3900(Lio/rong/imlib/RongIMClient$UploadImageStatusListener;)Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;
    .locals 0

    .line 7731
    iget-object p0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->callback:Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

    return-object p0
.end method


# virtual methods
.method public error()V
    .locals 4

    .line 7758
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->callback:Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

    if-eqz v0, :cond_0

    .line 7759
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->message:Lio/rong/imlib/model/Message;

    sget-object v1, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 7760
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->this$0:Lio/rong/imlib/RongIMClient;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    sget-object v2, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lio/rong/imlib/RongIMClient;->setMessageSentStatus(ILio/rong/imlib/model/Message$SentStatus;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 7761
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->callback:Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->message:Lio/rong/imlib/model/Message;

    sget-object v2, Lio/rong/imlib/RongIMClient$ErrorCode;->RC_MSG_SEND_FAIL:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;->onFail(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void
.end method

.method public success(Landroid/net/Uri;)V
    .locals 4

    if-nez p1, :cond_1

    const-string p1, "RongIMClient"

    const-string v0, "UploadImageStatusListener uri is null."

    .line 7772
    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 7773
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->callback:Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

    if-eqz p1, :cond_0

    .line 7774
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->message:Lio/rong/imlib/model/Message;

    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->RC_MSG_SEND_FAIL:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {p1, v0, v1}, Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;->onFail(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void

    .line 7777
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    .line 7778
    instance-of v1, v0, Lio/rong/message/ImageMessage;

    if-eqz v1, :cond_2

    .line 7779
    check-cast v0, Lio/rong/message/ImageMessage;

    invoke-virtual {v0, p1}, Lio/rong/message/ImageMessage;->setRemoteUri(Landroid/net/Uri;)V

    .line 7781
    :cond_2
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->this$0:Lio/rong/imlib/RongIMClient;

    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->message:Lio/rong/imlib/model/Message;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->pushContent:Ljava/lang/String;

    iget-object v2, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->pushData:Ljava/lang/String;

    new-instance v3, Lio/rong/imlib/RongIMClient$UploadImageStatusListener$1;

    invoke-direct {v3, p0}, Lio/rong/imlib/RongIMClient$UploadImageStatusListener$1;-><init>(Lio/rong/imlib/RongIMClient$UploadImageStatusListener;)V

    invoke-static {p1, v0, v1, v2, v3}, Lio/rong/imlib/RongIMClient;->access$3000(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$SendImageMessageCallback;)V

    return-void
.end method

.method public update(I)V
    .locals 2

    .line 7750
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->callback:Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

    if-eqz v0, :cond_0

    .line 7751
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, v1, p1}, Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;->onProgress(Lio/rong/imlib/model/Message;I)V

    :cond_0
    return-void
.end method
