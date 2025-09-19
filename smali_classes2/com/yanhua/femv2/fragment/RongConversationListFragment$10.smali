.class Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongConversationListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onEventMainThread(Lio/rong/imkit/model/Event$CreateDiscussionEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Lio/rong/imlib/model/Conversation;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

.field final synthetic val$createDiscussionEvent:Lio/rong/imkit/model/Event$CreateDiscussionEvent;

.field final synthetic val$targetId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;Lio/rong/imkit/model/Event$CreateDiscussionEvent;)V
    .locals 0

    .line 828
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->val$targetId:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->val$createDiscussionEvent:Lio/rong/imkit/model/Event$CreateDiscussionEvent;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Conversation;)V
    .locals 4

    if-eqz p1, :cond_2

    .line 832
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 833
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result v0

    goto :goto_0

    .line 835
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->val$targetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v0

    .line 838
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->val$createDiscussionEvent:Lio/rong/imkit/model/Event$CreateDiscussionEvent;

    invoke-virtual {v1}, Lio/rong/imkit/model/Event$CreateDiscussionEvent;->getDiscussionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lio/rong/imlib/model/Conversation;->setConversationTitle(Ljava/lang/String;)V

    if-gez v0, :cond_1

    .line 841
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v1

    invoke-static {v0, p1, v1}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Conversation;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object p1

    .line 842
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1100(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/model/UIConversation;)I

    move-result v0

    .line 843
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    .line 844
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUIConversationCreated(Lio/rong/imkit/model/UIConversation;)V

    .line 845
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    goto :goto_1

    .line 847
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIConversation;

    .line 848
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getGatherState(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v2

    invoke-virtual {v1, p1, v2}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/Conversation;Z)V

    .line 849
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object p1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/ListView;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, v0, v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/ListView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_2
    :goto_1
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 828
    check-cast p1, Lio/rong/imlib/model/Conversation;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$10;->onSuccess(Lio/rong/imlib/model/Conversation;)V

    return-void
.end method
