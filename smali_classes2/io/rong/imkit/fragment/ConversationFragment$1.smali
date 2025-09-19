.class Lio/rong/imkit/fragment/ConversationFragment$1;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/fragment/ConversationFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    .line 208
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result p1

    sub-int/2addr p1, p2

    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p2}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result p2

    if-lt p1, p2, :cond_0

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 209
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    const/high16 p2, 0x442f0000    # 700.0f

    const/4 p3, 0x0

    invoke-direct {p1, p3, p2, p3, p3}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    const-wide/16 p2, 0x2bc

    .line 210
    invoke-virtual {p1, p2, p3}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 p2, 0x1

    .line 211
    invoke-virtual {p1, p2}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 212
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p2}, Lio/rong/imkit/fragment/ConversationFragment;->access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 213
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 214
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/rong/imkit/widget/AutoRefreshListView;->removeOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    :cond_0
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    return-void
.end method
