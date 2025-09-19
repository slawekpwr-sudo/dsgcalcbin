.class Lio/rong/imkit/fragment/ConversationListFragment$9;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "ConversationListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationListFragment;->onEventMainThread(Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;)V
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
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationListFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationListFragment;)V
    .locals 0

    .line 680
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$9;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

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

    .line 684
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$9;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-virtual {v0}, Lio/rong/imkit/fragment/ConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Conversation;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object v0

    .line 685
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$9;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getTargetId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 687
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$9;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->remove(I)V

    .line 689
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$9;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {p1, v0}, Lio/rong/imkit/fragment/ConversationListFragment;->access$1100(Lio/rong/imkit/fragment/ConversationListFragment;Lio/rong/imkit/model/UIConversation;)I

    move-result p1

    .line 690
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$9;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->add(Ljava/lang/Object;I)V

    .line 691
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$9;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->notifyDataSetChanged()V

    .line 692
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$9;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-virtual {p1}, Lio/rong/imkit/fragment/ConversationListFragment;->onUnreadCountChanged()V

    :cond_1
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 680
    check-cast p1, Lio/rong/imlib/model/Conversation;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationListFragment$9;->onSuccess(Lio/rong/imlib/model/Conversation;)V

    return-void
.end method
