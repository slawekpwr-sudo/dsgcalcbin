.class Lio/rong/imkit/fragment/ConversationListFragment$2;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "ConversationListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationListFragment;->getConversationList([Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V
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
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationListFragment;

.field final synthetic val$callback:Lio/rong/imkit/fragment/IHistoryDataResultCallback;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationListFragment;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$2;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationListFragment$2;->val$callback:Lio/rong/imkit/fragment/IHistoryDataResultCallback;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    .line 217
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$2;->val$callback:Lio/rong/imkit/fragment/IHistoryDataResultCallback;

    if-eqz p1, :cond_0

    .line 218
    invoke-interface {p1}, Lio/rong/imkit/fragment/IHistoryDataResultCallback;->onError()V

    :cond_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 198
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationListFragment$2;->onSuccess(Ljava/util/List;)V

    return-void
.end method

.method public onSuccess(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation;",
            ">;)V"
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$2;->val$callback:Lio/rong/imkit/fragment/IHistoryDataResultCallback;

    if-eqz v0, :cond_2

    .line 202
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_1

    .line 204
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/Conversation;

    .line 205
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationListFragment$2;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v3

    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation;->getTargetId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lio/rong/imkit/fragment/ConversationListFragment;->shouldFilterConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 206
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 211
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$2;->val$callback:Lio/rong/imkit/fragment/IHistoryDataResultCallback;

    invoke-interface {p1, v0}, Lio/rong/imkit/fragment/IHistoryDataResultCallback;->onResult(Ljava/lang/Object;)V

    :cond_2
    return-void
.end method
