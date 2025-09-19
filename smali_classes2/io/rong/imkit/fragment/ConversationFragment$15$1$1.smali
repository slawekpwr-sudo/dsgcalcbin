.class Lio/rong/imkit/fragment/ConversationFragment$15$1$1;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment$15$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment$15$1;)V
    .locals 0

    .line 805
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 7

    .line 813
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 814
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result p1

    const/16 v0, 0x1e

    if-gt p1, v0, :cond_1

    .line 815
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result p1

    if-ge p1, v0, :cond_0

    .line 816
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object v0, v0, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object v0, v0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object v1, v1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object v1, v1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto :goto_0

    .line 818
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object v1, v1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object v1, v1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto :goto_0

    .line 820
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result p1

    if-le p1, v0, :cond_2

    .line 821
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object v1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$600(Lio/rong/imkit/fragment/ConversationFragment;)Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15$1$1;->this$2:Lio/rong/imkit/fragment/ConversationFragment$15$1;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result p1

    add-int/lit8 v4, p1, -0x1e

    sget-object v5, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 v6, 0x2

    invoke-static/range {v1 .. v6}, Lio/rong/imkit/fragment/ConversationFragment;->access$700(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
