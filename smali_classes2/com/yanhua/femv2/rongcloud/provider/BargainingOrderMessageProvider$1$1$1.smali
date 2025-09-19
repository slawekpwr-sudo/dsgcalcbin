.class Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "BargainingOrderMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;->onSuccess(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;->this$2:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/Boolean;)V
    .locals 11

    .line 70
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;->this$2:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;->val$messageContent:Lio/rong/imlib/model/MessageContent;

    check-cast p1, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    .line 71
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;->this$2:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;

    iget-object v0, v0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;->val$messageContent:Lio/rong/imlib/model/MessageContent;

    check-cast v0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getMsguserid()Ljava/lang/String;

    move-result-object v9

    .line 72
    new-instance v0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getOrderTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getOrderSn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getProductPrice()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getTotalPrice()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getExpressPrice()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getButtonTip()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getLink()Ljava/lang/String;

    move-result-object v8

    const-string v10, "1"

    move-object v1, v0

    invoke-direct/range {v1 .. v10}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;->this$2:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;->val$messageContent:Lio/rong/imlib/model/MessageContent;

    check-cast p1, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getMsguserid()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p1, v1, v0}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 77
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;)V

    const-string v2, "\u65f6\u95f4\u81ea\u5b9a\u4e49\u6d88\u606f1111"

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v2, v3, v1}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 67
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;->onSuccess(Ljava/lang/Boolean;)V

    return-void
.end method
