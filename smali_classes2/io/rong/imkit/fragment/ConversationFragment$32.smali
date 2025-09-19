.class Lio/rong/imkit/fragment/ConversationFragment$32;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/fragment/IHistoryDataResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V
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

.field final synthetic val$direction:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

.field final synthetic val$last:I

.field final synthetic val$reqCount:I

.field final synthetic val$scrollMode:I


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;III)V
    .locals 0

    .line 2288
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$direction:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    iput p3, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$reqCount:I

    iput p4, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$scrollMode:I

    iput p5, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$last:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError()V
    .locals 3

    .line 2372
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$reqCount:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v1, v2}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 2288
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment$32;->onResult(Ljava/util/List;)V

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

    .line 2291
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    .line 2292
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getHistoryMessage "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ConversationFragment"

    invoke-static {v3, v2}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2293
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$direction:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    sget-object v3, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->DOWN:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_3

    .line 2294
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v2

    if-le v1, v4, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2, v3, v1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    .line 2295
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    if-le v1, v4, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    invoke-static {v2, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$902(Lio/rong/imkit/fragment/ConversationFragment;Z)Z

    goto :goto_4

    .line 2297
    :cond_3
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v2

    iget v3, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$reqCount:I

    invoke-virtual {v2, v1, v3, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    .line 2298
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget v3, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$reqCount:I

    if-ne v1, v3, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    invoke-static {v2, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$402(Lio/rong/imkit/fragment/ConversationFragment;Z)Z

    :goto_4
    if-eqz p1, :cond_16

    .line 2300
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_16

    .line 2302
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$direction:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    sget-object v2, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->DOWN:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    if-ne v1, v2, :cond_5

    .line 2303
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    goto :goto_5

    :cond_5
    const/4 v1, 0x0

    .line 2306
    :goto_5
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_6
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/rong/imlib/model/Message;

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 2308
    :goto_7
    iget-object v8, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v8}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v8

    invoke-virtual {v8}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v8

    if-ge v6, v8, :cond_9

    .line 2309
    iget-object v7, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v7}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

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

    .line 2313
    invoke-static {v5}, Lio/rong/imkit/model/UIMessage;->obtain(Lio/rong/imlib/model/Message;)Lio/rong/imkit/model/UIMessage;

    move-result-object v3

    .line 2314
    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v6

    if-eqz v6, :cond_a

    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v6

    invoke-virtual {v6}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v6

    if-eqz v6, :cond_a

    .line 2315
    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v6

    invoke-virtual {v6}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v6

    invoke-virtual {v3, v6}, Lio/rong/imkit/model/UIMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 2317
    :cond_a
    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v5

    instance-of v5, v5, Lio/rong/message/CSPullLeaveMessage;

    if-eqz v5, :cond_b

    .line 2318
    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v5}, Lio/rong/imkit/fragment/ConversationFragment;->access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;

    move-result-object v5

    invoke-virtual {v3, v5}, Lio/rong/imkit/model/UIMessage;->setCsConfig(Lio/rong/imlib/CustomServiceConfig;)V

    .line 2320
    :cond_b
    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v5}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v5

    invoke-virtual {v5, v3, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->add(Ljava/lang/Object;I)V

    const/4 v3, 0x1

    goto :goto_6

    :cond_c
    if-eqz v3, :cond_16

    .line 2325
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    .line 2326
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$3500(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result v1

    const/4 v2, -0x1

    if-lez v1, :cond_d

    .line 2327
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v3}, Lio/rong/imkit/fragment/ConversationFragment;->access$3500(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v1, v3, v4}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v1

    .line 2328
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v3}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v3

    invoke-virtual {v3, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 2329
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1, v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$3502(Lio/rong/imkit/fragment/ConversationFragment;I)I

    goto/16 :goto_c

    :cond_d
    const/4 v1, 0x2

    .line 2331
    iget v3, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$scrollMode:I

    if-ne v1, v3, :cond_e

    .line 2332
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto/16 :goto_c

    :cond_e
    const/4 v1, 0x3

    if-ne v3, v1, :cond_11

    .line 2334
    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$last:I

    if-ne v0, v2, :cond_10

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1900(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_f

    goto :goto_a

    .line 2337
    :cond_f
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$3600(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/os/Parcelable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    goto/16 :goto_c

    .line 2335
    :cond_10
    :goto_a
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto :goto_c

    .line 2340
    :cond_11
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$direction:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    sget-object v3, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->DOWN:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    if-ne v1, v3, :cond_14

    .line 2341
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getSelectedItemPosition()I

    move-result v1

    if-gtz v1, :cond_13

    .line 2343
    :goto_b
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_15

    .line 2344
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v3

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$1000(Lio/rong/imkit/fragment/ConversationFragment;)J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-nez v1, :cond_12

    .line 2345
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto :goto_c

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 2350
    :cond_13
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto :goto_c

    .line 2353
    :cond_14
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v1, v4

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 2357
    :cond_15
    :goto_c
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$3700(Lio/rong/imkit/fragment/ConversationFragment;Ljava/util/List;)V

    .line 2358
    iget p1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->val$last:I

    if-ne p1, v2, :cond_16

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result p1

    const/16 v0, 0xa

    if-le p1, v0, :cond_16

    .line 2359
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    new-instance v0, Lio/rong/imkit/fragment/ConversationFragment$32$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/fragment/ConversationFragment$32$1;-><init>(Lio/rong/imkit/fragment/ConversationFragment$32;)V

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/widget/AutoRefreshListView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_16
    return-void
.end method
