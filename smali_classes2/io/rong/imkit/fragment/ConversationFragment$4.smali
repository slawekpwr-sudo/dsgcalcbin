.class Lio/rong/imkit/fragment/ConversationFragment$4;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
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

    .line 313
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$4;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 316
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$4;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$4;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 317
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$4;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$1200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/ImageButton;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 318
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$4;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$1300(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 319
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$4;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1402(Lio/rong/imkit/fragment/ConversationFragment;I)I

    return-void
.end method
