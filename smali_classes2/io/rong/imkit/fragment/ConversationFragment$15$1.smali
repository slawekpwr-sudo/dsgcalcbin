.class Lio/rong/imkit/fragment/ConversationFragment$15$1;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment$15;->onSuccess(Lio/rong/imlib/model/Conversation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/fragment/ConversationFragment$15;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment$15;)V
    .locals 0

    .line 796
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 799
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 800
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object v0, v0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2400(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/AbsListView$OnScrollListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->removeOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 801
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    const/4 v0, 0x0

    const/high16 v1, 0x43fa0000    # 500.0f

    invoke-direct {p1, v0, v1, v0, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    const-wide/16 v0, 0x1f4

    .line 802
    invoke-virtual {p1, v0, v1}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    .line 803
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object v0, v0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    const/4 v0, 0x1

    .line 804
    invoke-virtual {p1, v0}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 805
    new-instance v0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;-><init>(Lio/rong/imkit/fragment/ConversationFragment$15$1;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method
