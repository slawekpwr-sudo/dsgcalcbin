.class Lcom/yanhua/femv2/fragment/RongConversationFragment$46$1;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->onResult(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$46;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$46;)V
    .locals 0

    .line 2533
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$46;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2535
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$46;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$46$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$46;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3800(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/AbsListView$OnScrollListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->addOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method
