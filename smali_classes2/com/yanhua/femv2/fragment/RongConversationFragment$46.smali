.class Lcom/yanhua/femv2/fragment/RongConversationFragment$46;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/fragment/IHistoryDataResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V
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
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

.field final synthetic val$direction:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

.field final synthetic val$last:I

.field final synthetic val$reqCount:I

.field final synthetic val$scrollMode:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;III)V
    .locals 0

    .line 2454
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$direction:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    iput p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$reqCount:I

    iput p4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$scrollMode:I

    iput p5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$last:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError()V
    .locals 3

    .line 2545
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$reqCount:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v1, v2}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 2454
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->onResult(Ljava/util/List;)V

    return-void
.end method

.method public onResult(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 2456
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    .line 2457
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getHistoryMessage "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RongConversationFragment"

    invoke-static {v3, v2}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2458
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$direction:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    sget-object v3, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->DOWN:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_3

    .line 2459
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v2

    if-le v1, v4, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2, v3, v1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    .line 2460
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    if-le v1, v4, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    invoke-static {v2, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2402(Lcom/yanhua/femv2/fragment/RongConversationFragment;Z)Z

    goto :goto_4

    .line 2462
    :cond_3
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v2

    iget v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$reqCount:I

    invoke-virtual {v2, v1, v3, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    .line 2463
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iget v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$reqCount:I

    if-ne v1, v3, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    invoke-static {v2, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1902(Lcom/yanhua/femv2/fragment/RongConversationFragment;Z)Z

    :goto_4
    if-eqz p1, :cond_15

    .line 2466
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_15

    .line 2468
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$direction:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    sget-object v2, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->DOWN:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    if-ne v1, v2, :cond_5

    .line 2469
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    goto :goto_5

    :cond_5
    const/4 v1, 0x0

    .line 2473
    :goto_5
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    .line 2475
    :cond_6
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    .line 2476
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/rong/imlib/model/Message;

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 2479
    :goto_7
    iget-object v8, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v8}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v8

    invoke-virtual {v8}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v8

    if-ge v6, v8, :cond_9

    .line 2480
    iget-object v7, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v7}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v7

    invoke-virtual {v7, v6}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v7}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v7

    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v8

    if-ne v7, v8, :cond_7

    const/4 v7, 0x1

    goto :goto_8

    :cond_7
    const/4 v7, 0x0

    :goto_8
    if-eqz v7, :cond_8

    goto :goto_9

    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_9
    :goto_9
    if-nez v7, :cond_6

    .line 2487
    invoke-static {v5}, Lio/rong/imkit/model/UIMessage;->obtain(Lio/rong/imlib/model/Message;)Lio/rong/imkit/model/UIMessage;

    move-result-object v3

    .line 2488
    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v6

    if-eqz v6, :cond_a

    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v6

    invoke-virtual {v6}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v6

    if-eqz v6, :cond_a

    .line 2489
    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v6

    invoke-virtual {v6}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v6

    invoke-virtual {v3, v6}, Lio/rong/imkit/model/UIMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 2492
    :cond_a
    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v5

    instance-of v5, v5, Lio/rong/message/CSPullLeaveMessage;

    if-eqz v5, :cond_b

    .line 2493
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v5}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object v5

    invoke-virtual {v3, v5}, Lio/rong/imkit/model/UIMessage;->setCsConfig(Lio/rong/imlib/CustomServiceConfig;)V

    .line 2496
    :cond_b
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v5}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v5

    invoke-virtual {v5, v3, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->add(Ljava/lang/Object;I)V

    const/4 v3, 0x1

    goto :goto_6

    :cond_c
    if-eqz v3, :cond_15

    .line 2502
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    .line 2503
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v1

    const/4 v2, -0x1

    if-lez v1, :cond_d

    .line 2504
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v1, v3, v4}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v1

    .line 2505
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v3

    invoke-virtual {v3, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 2506
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4102(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I

    goto/16 :goto_b

    :cond_d
    const/4 v1, 0x2

    .line 2507
    iget v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$scrollMode:I

    if-ne v1, v3, :cond_e

    .line 2508
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto/16 :goto_b

    :cond_e
    const/4 v1, 0x3

    if-ne v3, v1, :cond_10

    .line 2510
    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$last:I

    if-ne v0, v2, :cond_f

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 2511
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/os/Parcelable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    goto/16 :goto_b

    .line 2513
    :cond_f
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto :goto_b

    .line 2515
    :cond_10
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$direction:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    sget-object v3, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->DOWN:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    if-ne v1, v3, :cond_13

    .line 2516
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getSelectedItemPosition()I

    move-result v1

    if-gtz v1, :cond_12

    .line 2518
    :goto_a
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_14

    .line 2519
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v3

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2500(Lcom/yanhua/femv2/fragment/RongConversationFragment;)J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-nez v1, :cond_11

    .line 2520
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto :goto_b

    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 2525
    :cond_12
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto :goto_b

    .line 2528
    :cond_13
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v1, v4

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 2531
    :cond_14
    :goto_b
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$4300(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/util/List;)V

    .line 2532
    iget p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->val$last:I

    if-ne p1, v2, :cond_15

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result p1

    const/16 v0, 0xa

    if-le p1, v0, :cond_15

    .line 2533
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$46$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$46;)V

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/widget/AutoRefreshListView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_15
    return-void
.end method
