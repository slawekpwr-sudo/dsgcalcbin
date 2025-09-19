.class Lcom/yanhua/femv2/fragment/RongConversationFragment$9;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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

    .line 551
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 553
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result p1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result v1

    sub-int/2addr p1, v1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getFooterViewsCount()I

    move-result v1

    sub-int/2addr p1, v1

    if-nez p1, :cond_2

    .line 554
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1900(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 555
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x1e

    sget-object v5, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 v6, 0x1

    invoke-static/range {v1 .. v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2200(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    goto :goto_0

    .line 556
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getRefreshState()Lio/rong/imkit/widget/AutoRefreshListView$State;

    move-result-object p1

    sget-object p2, Lio/rong/imkit/widget/AutoRefreshListView$State;->REFRESHING:Lio/rong/imkit/widget/AutoRefreshListView$State;

    if-eq p1, p2, :cond_1

    .line 557
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p2

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xa

    invoke-static {p1, p2, v1, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2300(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return v0

    .line 562
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongExtension;->isExtensionExpanded()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 563
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongExtension;->collapseExtension()V

    :cond_3
    const/4 p1, 0x0

    return p1
.end method
