.class Lio/rong/imkit/fragment/ConversationListFragment$11;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "ConversationListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationListFragment;->onEventMainThread(Lio/rong/imkit/model/Event$DraftEvent;)V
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

.field final synthetic val$draft:Lio/rong/imkit/model/Event$DraftEvent;

.field final synthetic val$gathered:Z

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationListFragment;ILio/rong/imkit/model/Event$DraftEvent;Z)V
    .locals 0

    .line 809
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    iput p2, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$position:I

    iput-object p3, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$draft:Lio/rong/imkit/model/Event$DraftEvent;

    iput-boolean p4, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$gathered:Z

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

    if-eqz p1, :cond_4

    .line 814
    iget v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$position:I

    if-gez v0, :cond_0

    .line 815
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$draft:Lio/rong/imkit/model/Event$DraftEvent;

    invoke-virtual {v0}, Lio/rong/imkit/model/Event$DraftEvent;->getContent()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 816
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-virtual {v0}, Lio/rong/imkit/fragment/ConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-boolean v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$gathered:Z

    invoke-static {v0, p1, v1}, Lio/rong/imkit/model/UIConversation;->obtain(Landroid/content/Context;Lio/rong/imlib/model/Conversation;Z)Lio/rong/imkit/model/UIConversation;

    move-result-object p1

    .line 817
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v0, p1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$1100(Lio/rong/imkit/fragment/ConversationListFragment;Lio/rong/imkit/model/UIConversation;)I

    move-result v0

    .line 818
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->add(Ljava/lang/Object;I)V

    .line 819
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-virtual {v0, p1}, Lio/rong/imkit/fragment/ConversationListFragment;->onUIConversationCreated(Lio/rong/imkit/model/UIConversation;)V

    .line 820
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->notifyDataSetChanged()V

    goto/16 :goto_0

    .line 823
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object v0

    iget v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$position:I

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIConversation;

    .line 824
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$draft:Lio/rong/imkit/model/Event$DraftEvent;

    invoke-virtual {v1}, Lio/rong/imkit/model/Event$DraftEvent;->getContent()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getDraft()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_1
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$draft:Lio/rong/imkit/model/Event$DraftEvent;

    .line 825
    invoke-virtual {v1}, Lio/rong/imkit/model/Event$DraftEvent;->getContent()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getDraft()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    :cond_2
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$draft:Lio/rong/imkit/model/Event$DraftEvent;

    .line 826
    invoke-virtual {v1}, Lio/rong/imkit/model/Event$DraftEvent;->getContent()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getDraft()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$draft:Lio/rong/imkit/model/Event$DraftEvent;

    .line 827
    invoke-virtual {v1}, Lio/rong/imkit/model/Event$DraftEvent;->getContent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getDraft()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 828
    :cond_3
    iget-boolean v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$gathered:Z

    invoke-virtual {v0, p1, v1}, Lio/rong/imkit/model/UIConversation;->updateConversation(Lio/rong/imlib/model/Conversation;Z)V

    .line 829
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object p1

    iget v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$position:I

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$900(Lio/rong/imkit/fragment/ConversationListFragment;)Landroid/widget/ListView;

    move-result-object v1

    iget v2, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->val$position:I

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v3}, Lio/rong/imkit/fragment/ConversationListFragment;->access$900(Lio/rong/imkit/fragment/ConversationListFragment;)Landroid/widget/ListView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v3}, Lio/rong/imkit/fragment/ConversationListFragment;->access$900(Lio/rong/imkit/fragment/ConversationListFragment;)Landroid/widget/ListView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/ListView;->getHeaderViewsCount()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationListFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationListFragment;->access$900(Lio/rong/imkit/fragment/ConversationListFragment;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_4
    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 809
    check-cast p1, Lio/rong/imlib/model/Conversation;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationListFragment$11;->onSuccess(Lio/rong/imlib/model/Conversation;)V

    return-void
.end method
