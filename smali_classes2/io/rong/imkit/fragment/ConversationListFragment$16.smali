.class Lio/rong/imkit/fragment/ConversationListFragment$16;
.super Ljava/lang/Object;
.source "ConversationListFragment.java"

# interfaces
.implements Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationListFragment;->buildSingleDialog(Lio/rong/imkit/model/UIConversation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationListFragment;

.field final synthetic val$uiConversation:Lio/rong/imkit/model/UIConversation;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationListFragment;Lio/rong/imkit/model/UIConversation;)V
    .locals 0

    .line 1299
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$16;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationListFragment$16;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsItemClicked(I)V
    .locals 4

    .line 1302
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    new-instance v0, Lio/rong/imkit/fragment/ConversationListFragment$16$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/fragment/ConversationListFragment$16$1;-><init>(Lio/rong/imkit/fragment/ConversationListFragment$16;)V

    const/4 v1, 0x1

    new-array v1, v1, [Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationListFragment$16;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    .line 1316
    invoke-virtual {v2}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 1302
    invoke-virtual {p1, v0, v1}, Lio/rong/imkit/RongIM;->getConversationList(Lio/rong/imlib/RongIMClient$ResultCallback;[Lio/rong/imlib/model/Conversation$ConversationType;)V

    .line 1318
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$16;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$16;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->findGatheredItem(Lio/rong/imlib/model/Conversation$ConversationType;)I

    move-result p1

    .line 1319
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationListFragment$16;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->remove(I)V

    .line 1320
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$16;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationListFragment;->access$300(Lio/rong/imkit/fragment/ConversationListFragment;)Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/ConversationListAdapter;->notifyDataSetChanged()V

    return-void
.end method
