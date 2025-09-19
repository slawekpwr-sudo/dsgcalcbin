.class Lcom/yanhua/femv2/fragment/RongConversationFragment$49;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongConversationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->getLastMentionedMessageId(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/util/List<",
        "Lio/rong/imlib/model/Message;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V
    .locals 0

    .line 2661
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 3

    .line 2677
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    check-cast v2, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/RongIM;->clearMessagesUnreadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 2661
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->onSuccess(Ljava/util/List;)V

    return-void
.end method

.method public onSuccess(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2663
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 2664
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/Message;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result p1

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4102(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I

    .line 2665
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {p1, v2, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result p1

    .line 2666
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLastMentionedMessageId "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "RongConversationFragment"

    invoke-static {v2, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2667
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v0

    if-lez v0, :cond_0

    if-ltz p1, :cond_0

    .line 2668
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 2669
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4102(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I

    .line 2673
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    check-cast v2, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/RongIM;->clearMessagesUnreadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method
