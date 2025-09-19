.class Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;)V
    .locals 0

    .line 1161
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 7

    .line 1166
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1167
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result p1

    const/16 v0, 0x1e

    if-gt p1, v0, :cond_1

    .line 1168
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result p1

    if-ge p1, v0, :cond_0

    .line 1169
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto :goto_0

    .line 1171
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    goto :goto_0

    .line 1173
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result p1

    if-le p1, v0, :cond_2

    .line 1174
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object v1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result p1

    add-int/lit8 v4, p1, -0x1e

    sget-object v5, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 v6, 0x2

    invoke-static/range {v1 .. v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2200(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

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
