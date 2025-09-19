.class Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->onSuccess(Lio/rong/imlib/model/Conversation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$27;)V
    .locals 0

    .line 1153
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1155
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1156
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3800(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/AbsListView$OnScrollListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->removeOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 1157
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    const/4 v0, 0x0

    const/high16 v1, 0x43fa0000    # 500.0f

    invoke-direct {p1, v0, v1, v0, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    const-wide/16 v0, 0x1f4

    .line 1158
    invoke-virtual {p1, v0, v1}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    .line 1159
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    const/4 v0, 0x1

    .line 1160
    invoke-virtual {p1, v0}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 1161
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method
