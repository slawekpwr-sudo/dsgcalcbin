.class Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;
.super Ljava/lang/Object;
.source "OrderInformationMessageProvider.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;->bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;

.field final synthetic val$messageContent:Lio/rong/imlib/model/MessageContent;

.field final synthetic val$msguserid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;->val$msguserid:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;->val$messageContent:Lio/rong/imlib/model/MessageContent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 98
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;->val$msguserid:Ljava/lang/String;

    new-instance v2, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;)V

    const/4 v3, 0x1

    invoke-virtual {p1, v0, v1, v3, v2}, Lio/rong/imkit/RongIM;->getLatestMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method
