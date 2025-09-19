.class Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;
.super Ljava/lang/Object;
.source "BargainingOrderMessageProvider.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;->bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;

.field final synthetic val$messageContent:Lio/rong/imlib/model/MessageContent;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;Lio/rong/imlib/model/MessageContent;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;->val$messageContent:Lio/rong/imlib/model/MessageContent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 60
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;->val$messageContent:Lio/rong/imlib/model/MessageContent;

    check-cast v1, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    invoke-virtual {v1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getMsguserid()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;)V

    const/4 v3, 0x1

    invoke-virtual {p1, v0, v1, v3, v2}, Lio/rong/imkit/RongIM;->getLatestMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method
