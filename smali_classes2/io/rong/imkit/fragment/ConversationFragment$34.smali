.class Lio/rong/imkit/fragment/ConversationFragment$34;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/fragment/IHistoryDataResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment;->getRemoteHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V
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
        "Lio/rong/imlib/model/Message;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationFragment;

.field final synthetic val$reqCount:I


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment;I)V
    .locals 0

    .line 2418
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iput p2, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->val$reqCount:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError()V
    .locals 3

    .line 2463
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget v1, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->val$reqCount:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 2418
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment$34;->onResult(Ljava/util/List;)V

    return-void
.end method

.method public onResult(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;)V"
        }
    .end annotation

    .line 2421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getRemoteHistoryMessages "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ConversationFragment"

    invoke-static {v2, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    .line 2423
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_8

    .line 2424
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v2

    if-nez v2, :cond_1

    .line 2425
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/model/Message;

    .line 2427
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2428
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imlib/model/Message;

    .line 2429
    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v5

    if-lez v5, :cond_2

    .line 2430
    invoke-static {v4}, Lio/rong/imkit/model/UIMessage;->obtain(Lio/rong/imlib/model/Message;)Lio/rong/imkit/model/UIMessage;

    move-result-object v5

    .line 2431
    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v6

    instance-of v6, v6, Lio/rong/message/CSPullLeaveMessage;

    if-eqz v6, :cond_3

    .line 2432
    iget-object v6, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v6}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object v6

    invoke-virtual {v5, v6}, Lio/rong/imkit/model/UIMessage;->setCsConfig(Lio/rong/imlib/CustomServiceConfig;)V

    .line 2434
    :cond_3
    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v6

    invoke-virtual {v6}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 2435
    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v4

    invoke-virtual {v5, v4}, Lio/rong/imkit/model/UIMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 2437
    :cond_4
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2440
    :cond_5
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v3, v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$3800(Lio/rong/imkit/fragment/ConversationFragment;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 2441
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_7

    .line 2442
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    .line 2443
    sget-object v4, Lio/rong/imlib/model/Message$SentStatus;->READ:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v3, v4}, Lio/rong/imkit/model/UIMessage;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 2444
    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v4}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v4

    invoke-virtual {v4, v3, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->add(Ljava/lang/Object;I)V

    goto :goto_2

    .line 2446
    :cond_6
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    .line 2447
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 2448
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v2, p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$3700(Lio/rong/imkit/fragment/ConversationFragment;Ljava/util/List;)V

    .line 2449
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget v3, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->val$reqCount:I

    invoke-virtual {v2, p1, v3, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    if-eqz v0, :cond_9

    .line 2451
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, v0}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_3

    .line 2454
    :cond_7
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->val$reqCount:I

    invoke-virtual {p1, v1, v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    goto :goto_3

    .line 2457
    :cond_8
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment$34;->val$reqCount:I

    invoke-virtual {p1, v1, v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    :cond_9
    :goto_3
    return-void
.end method
