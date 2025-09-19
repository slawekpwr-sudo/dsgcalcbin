.class Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1$1;
.super Ljava/lang/Object;
.source "BargainingOrderMessageProvider.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;->onSuccess(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1$1;->this$3:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 88
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1$1;->this$3:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1$1;->this$2:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;->val$messageContent:Lio/rong/imlib/model/MessageContent;

    check-cast p1, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    const-string v0, "1"

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setMsgsendstatus(Ljava/lang/String;)V

    return-void
.end method
