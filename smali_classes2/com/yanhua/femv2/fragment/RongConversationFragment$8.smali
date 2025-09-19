.class Lcom/yanhua/femv2/fragment/RongConversationFragment$8;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V
    .locals 0

    .line 530
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefreshFromEnd()V
    .locals 11

    .line 543
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2500(Lcom/yanhua/femv2/fragment/RongConversationFragment;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 544
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v5}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v6

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x1e

    sget-object v9, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->END:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 v10, 0x1

    invoke-static/range {v5 .. v10}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2200(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    goto :goto_0

    .line 546
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    :goto_0
    return-void
.end method

.method public onRefreshFromStart()V
    .locals 7

    .line 532
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1900(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 533
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    .line 534
    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x1e

    sget-object v5, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 v6, 0x1

    .line 533
    invoke-static/range {v1 .. v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2200(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    goto :goto_0

    .line 536
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    .line 537
    invoke-static {v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xa

    .line 536
    invoke-static {v0, v1, v2, v3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2300(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V

    :goto_0
    return-void
.end method
