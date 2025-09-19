.class Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongConversationListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationListFragment;->syncUnreadCount()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

.field final synthetic val$first:I

.field final synthetic val$last:I

.field final synthetic val$position:I

.field final synthetic val$uiConversation:Lio/rong/imkit/model/UIConversation;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/model/UIConversation;III)V
    .locals 0

    .line 621
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    iput p3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->val$position:I

    iput p4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->val$first:I

    iput p5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->val$last:I

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/Integer;)V
    .locals 4

    .line 623
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lio/rong/imkit/model/UIConversation;->setUnReadMessageCount(I)V

    .line 624
    iget p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->val$position:I

    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->val$first:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->val$last:I

    if-gt p1, v0, :cond_0

    .line 625
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object p1

    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->val$position:I

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/ListView;

    move-result-object v1

    iget v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->val$position:I

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/ListView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/ListView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    .line 628
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUnreadCountChanged()V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 621
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$4;->onSuccess(Ljava/lang/Integer;)V

    return-void
.end method
