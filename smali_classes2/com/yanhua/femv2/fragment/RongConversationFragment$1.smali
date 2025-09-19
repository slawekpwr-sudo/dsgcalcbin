.class Lcom/yanhua/femv2/fragment/RongConversationFragment$1;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;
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

    .line 210
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    .line 215
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result p1

    sub-int/2addr p1, p2

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    .line 216
    invoke-static {p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result p2

    if-lt p1, p2, :cond_0

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    .line 217
    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 218
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    const/high16 p2, 0x442f0000    # 700.0f

    const/4 p3, 0x0

    invoke-direct {p1, p3, p2, p3, p3}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    const-wide/16 p2, 0x2bc

    .line 219
    invoke-virtual {p1, p2, p3}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 p2, 0x1

    .line 220
    invoke-virtual {p1, p2}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 221
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 222
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 223
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$1;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/rong/imkit/widget/AutoRefreshListView;->removeOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    :cond_0
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    return-void
.end method
