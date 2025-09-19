.class Lcom/yanhua/femv2/fragment/RongConversationFragment$45;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongConversationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V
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

.field final synthetic val$callback:Lio/rong/imkit/fragment/IHistoryDataResultCallback;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V
    .locals 0

    .line 2419
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;->val$callback:Lio/rong/imkit/fragment/IHistoryDataResultCallback;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 2

    .line 2434
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getHistoryMessages "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RongConversationFragment"

    invoke-static {v0, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2435
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;->val$callback:Lio/rong/imkit/fragment/IHistoryDataResultCallback;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 2436
    invoke-interface {p1, v0}, Lio/rong/imkit/fragment/IHistoryDataResultCallback;->onResult(Ljava/lang/Object;)V

    .line 2439
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2502(Lcom/yanhua/femv2/fragment/RongConversationFragment;J)J

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 2419
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;->onSuccess(Ljava/util/List;)V

    return-void
.end method

.method public onSuccess(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;)V"
        }
    .end annotation

    .line 2421
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;->val$callback:Lio/rong/imkit/fragment/IHistoryDataResultCallback;

    if-eqz v0, :cond_0

    .line 2422
    invoke-interface {v0, p1}, Lio/rong/imkit/fragment/IHistoryDataResultCallback;->onResult(Ljava/lang/Object;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 2425
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2426
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/Message;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2502(Lcom/yanhua/femv2/fragment/RongConversationFragment;J)J

    goto :goto_0

    .line 2428
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2502(Lcom/yanhua/femv2/fragment/RongConversationFragment;J)J

    :goto_0
    return-void
.end method
