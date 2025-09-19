.class Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongConversationListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;

.field final synthetic val$alreadySynTargetIds:Ljava/util/List;

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$temTargetId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;Ljava/util/List;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 1667
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->val$alreadySynTargetIds:Ljava/util/List;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->val$temTargetId:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    .line 1677
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onSuccess(Ljava/lang/Integer;)V
    .locals 2

    .line 1669
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->val$alreadySynTargetIds:Ljava/util/List;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->val$temTargetId:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1670
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1912(Lcom/yanhua/femv2/fragment/RongConversationListFragment;I)I

    .line 1671
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->val$alreadySynTargetIds:Ljava/util/List;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->val$temTargetId:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1673
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1667
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$1;->onSuccess(Ljava/lang/Integer;)V

    return-void
.end method
