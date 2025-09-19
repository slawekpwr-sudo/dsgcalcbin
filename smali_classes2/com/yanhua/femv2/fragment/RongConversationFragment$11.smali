.class Lcom/yanhua/femv2/fragment/RongConversationFragment$11;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V
    .locals 0

    .line 589
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$11;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReadReceiptStateClick(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 606
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$11;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onReadReceiptStateClick(Lio/rong/imlib/model/Message;)V

    return-void
.end method

.method public onWarningViewClick(ILio/rong/imlib/model/Message;Landroid/view/View;)Z
    .locals 4

    .line 591
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p3

    const/4 v0, 0x1

    new-array v1, v0, [I

    invoke-virtual {p2}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    new-instance v2, Lcom/yanhua/femv2/fragment/RongConversationFragment$11$1;

    invoke-direct {v2, p0, p1, p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment$11$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$11;ILio/rong/imlib/model/Message;)V

    invoke-virtual {p3, v1, v2}, Lio/rong/imlib/RongIMClient;->deleteMessages([ILio/rong/imlib/RongIMClient$ResultCallback;)V

    return v0
.end method
