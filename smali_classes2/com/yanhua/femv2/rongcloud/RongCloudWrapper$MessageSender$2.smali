.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$2;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongCloudWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Lio/rong/imlib/model/Message;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;

.field final synthetic val$rongMessage:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;)V
    .locals 0

    .line 398
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$2;->this$1:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$2;->val$rongMessage:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 2

    const-string v0, "ResultCallback"

    const-string v1, "ResultCallback onSuccess"

    .line 401
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$2;->val$rongMessage:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;

    iput-object p1, v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;->message:Lio/rong/imlib/model/Message;

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 398
    check-cast p1, Lio/rong/imlib/model/Message;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$2;->onSuccess(Lio/rong/imlib/model/Message;)V

    return-void
.end method
