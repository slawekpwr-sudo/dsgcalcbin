.class Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;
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
        "Ljava/util/List<",
        "Lio/rong/imlib/model/Conversation;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

.field final synthetic val$targetId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)V
    .locals 0

    .line 721
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->val$targetId:Ljava/lang/String;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 721
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->onSuccess(Ljava/util/List;)V

    return-void
.end method

.method public onSuccess(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 723
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 724
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1000(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/util/List;)Lio/rong/imkit/model/UIConversation;

    move-result-object p1

    .line 725
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->val$targetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->findPosition(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 727
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->remove(I)V

    .line 730
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1100(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/model/UIConversation;)I

    move-result v0

    .line 731
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->add(Ljava/lang/Object;I)V

    .line 732
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    .line 733
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUnreadCountChanged()V

    :cond_1
    return-void
.end method
