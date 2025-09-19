.class Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;
.super Ljava/lang/Object;
.source "RongConversationListFragment.java"

# interfaces
.implements Lio/rong/imkit/fragment/IHistoryDataResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getConversationList([Lio/rong/imlib/model/Conversation$ConversationType;)V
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
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError()V
    .locals 2

    .line 303
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getConversationList Error"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$500(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onFinishLoadConversationList(I)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 287
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->onResult(Ljava/util/List;)V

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

    .line 289
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 290
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/util/List;)V

    .line 291
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/lang/String;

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

    .line 292
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    .line 293
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onUnreadCountChanged()V

    goto :goto_0

    .line 295
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/lang/String;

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

    .line 296
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$402(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Z)Z

    .line 299
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$500(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->onFinishLoadConversationList(I)V

    return-void
.end method
