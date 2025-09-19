.class Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongConversationListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onEventMainThread(Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;)V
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


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)V
    .locals 0

    .line 742
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Conversation;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 745
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Conversation;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object v0

    .line 746
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getTargetId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 748
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->remove(I)V

    .line 751
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1100(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/model/UIConversation;)I

    move-result p1

    .line 752
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    .line 753
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    .line 754
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUnreadCountChanged()V

    :cond_1
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 742
    check-cast p1, Lio/rong/imlib/model/Conversation;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$9;->onSuccess(Lio/rong/imlib/model/Conversation;)V

    return-void
.end method
