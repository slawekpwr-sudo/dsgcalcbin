.class Lcom/yanhua/femv2/fragment/RongConversationFragment$42;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->onEventMainThread(Lio/rong/imlib/model/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

.field final synthetic val$msg:Lio/rong/imlib/model/Message;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Message;)V
    .locals 0

    .line 2105
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;->val$msg:Lio/rong/imlib/model/Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2107
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;->val$msg:Lio/rong/imlib/model/Message;

    .line 2108
    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v0

    .line 2109
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_0

    .line 2110
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setTranscriptMode(I)V

    .line 2111
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    .line 2112
    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    .line 2111
    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 2113
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setTranscriptMode(I)V

    :cond_0
    return-void
.end method
