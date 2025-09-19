.class Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$2;
.super Ljava/lang/Object;
.source "RongConversationListFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;

.field final synthetic val$conversation:Lio/rong/imkit/model/UIConversation;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;Lio/rong/imkit/model/UIConversation;)V
    .locals 0

    .line 1692
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$2;->this$1:Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$2;->val$conversation:Lio/rong/imkit/model/UIConversation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1695
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$2;->val$conversation:Lio/rong/imkit/model/UIConversation;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$2;->this$1:Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1900(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)I

    move-result v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/model/UIConversation;->setUnReadMessageCount(I)V

    .line 1696
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$2;->this$1:Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter;->notifyDataSetChanged()V

    .line 1697
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17$2;->this$1:Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$17;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment;->access$1402(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    return-void
.end method
