.class Lio/rong/imkit/fragment/ConversationListFragment$1;
.super Ljava/lang/Object;
.source "ConversationListFragment.java"

# interfaces
.implements Lio/rong/imkit/fragment/IHistoryDataResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationListFragment;->getConversationList([Lio/rong/imlib/model/Conversation$ConversationType;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/rong/imkit/fragment/IHistoryDataResultCallback<",
        "Ljava/util/List<",
        "Lio/rong/imlib/model/Conversation;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationListFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationListFragment;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError()V
    .locals 2

    .line 183
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationListFragment;->access$200(Lio/rong/imkit/fragment/ConversationListFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getConversationList Error"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationListFragment;->access$500(Lio/rong/imkit/fragment/ConversationListFragment;)I

    move-result v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/fragment/ConversationListFragment;->onFinishLoadConversationList(I)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 166
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationListFragment$1;->onResult(Ljava/util/List;)V

    return-void
.end method

.method public onResult(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 169
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 170
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v0, p1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$100(Lio/rong/imkit/fragment/ConversationListFragment;Ljava/util/List;)V

    .line 171
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationListFragment;->access$200(Lio/rong/imkit/fragment/ConversationListFragment;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getConversationList : listSize = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->notifyDataSetChanged()V

    .line 173
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-virtual {p1}, Lio/rong/imkit/fragment/ConversationListFragment;->onUnreadCountChanged()V

    goto :goto_0

    .line 175
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$200(Lio/rong/imkit/fragment/ConversationListFragment;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getConversationList return null "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/RongIMClient;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lio/rong/imkit/fragment/ConversationListFragment;->access$402(Lio/rong/imkit/fragment/ConversationListFragment;Z)Z

    .line 178
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$500(Lio/rong/imkit/fragment/ConversationListFragment;)I

    move-result v0

    invoke-virtual {p1, v0}, Lio/rong/imkit/fragment/ConversationListFragment;->onFinishLoadConversationList(I)V

    return-void
.end method
