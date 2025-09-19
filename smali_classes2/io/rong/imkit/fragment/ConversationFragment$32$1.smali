.class Lio/rong/imkit/fragment/ConversationFragment$32$1;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment$32;->onResult(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/fragment/ConversationFragment$32;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment$32;)V
    .locals 0

    .line 2359
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$32$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2362
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$32$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$32;

    iget-object v0, v0, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$32$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$32;

    iget-object v1, v1, Lio/rong/imkit/fragment/ConversationFragment$32;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2400(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/AbsListView$OnScrollListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->addOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method
