.class Lcom/yanhua/femv2/fragment/RongConversationFragment$10;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 573
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 575
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 576
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2600(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/ImageButton;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 577
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 578
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$10;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2802(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I

    return-void
.end method
