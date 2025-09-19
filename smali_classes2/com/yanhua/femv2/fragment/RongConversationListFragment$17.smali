.class Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;
.super Ljava/lang/Object;
.source "RongConversationListFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationListFragment;->resetPrivateGroupUnreadCount(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

.field final synthetic val$targetId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)V
    .locals 0

    .line 1627
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->val$targetId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 1630
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1200(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Z

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 1634
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1500(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/util/List;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->val$targetId:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1600(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/util/List;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->val$targetId:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1635
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1402(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    return-void

    .line 1638
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 1639
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->val$targetId:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1700(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->val$targetId:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1800(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, -0x1

    :goto_0
    if-gez v0, :cond_4

    .line 1641
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1402(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    return-void

    .line 1644
    :cond_4
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v4}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v4

    const v5, 0x5f5e100

    if-nez v0, :cond_5

    const v6, 0x5f5e100

    goto :goto_1

    :cond_5
    const v6, 0xbebc200

    .line 1645
    :goto_1
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 1644
    invoke-virtual {v4, v6}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->getItemByTargetId(Ljava/lang/String;)Lio/rong/imkit/model/UIConversation;

    move-result-object v4

    if-nez v4, :cond_6

    .line 1649
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1402(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    return-void

    .line 1652
    :cond_6
    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v6}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1400(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_7

    return-void

    .line 1654
    :cond_7
    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1402(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 1655
    invoke-virtual {v4}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 1656
    iget-object v7, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->val$targetId:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    div-int/2addr v7, v5

    mul-int v7, v7, v5

    if-ne v6, v7, :cond_b

    if-nez v0, :cond_8

    .line 1659
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1500(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/util/List;

    move-result-object v0

    goto :goto_2

    :cond_8
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1600(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Ljava/util/List;

    move-result-object v0

    .line 1660
    :goto_2
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v5, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1902(Lcom/yanhua/femv2/fragment/RongConversationListFragment;I)I

    .line 1661
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 1663
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v1, v6, :cond_9

    .line 1664
    new-instance v6, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v6, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1665
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1666
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v8

    sget-object v9, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    new-instance v10, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;

    invoke-direct {v10, p0, v5, v7, v6}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;Ljava/util/List;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v8, v9, v7, v10}, Lio/rong/imlib/RongIMClient;->getUnreadCount(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 1681
    :try_start_0
    invoke-virtual {v6}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v6

    .line 1683
    invoke-virtual {v6}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 1687
    :cond_9
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_a

    .line 1689
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1402(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    return-void

    .line 1692
    :cond_a
    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$2;

    invoke-direct {v1, p0, v4}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$2;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;Lio/rong/imkit/model/UIConversation;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_b
    return-void

    .line 1631
    :cond_c
    :goto_5
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1402(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    return-void
.end method
