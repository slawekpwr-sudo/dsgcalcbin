.class Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;
.super Ljava/lang/Object;
.source "RongConversationListFragment.java"

# interfaces
.implements Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationListFragment;->buildMultiDialog(Lio/rong/imkit/model/UIConversation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

.field final synthetic val$uiConversation:Lio/rong/imkit/model/UIConversation;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lio/rong/imkit/model/UIConversation;)V
    .locals 0

    .line 1346
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsItemClicked(I)V
    .locals 4

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 1349
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v2}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->isTop()Z

    move-result v3

    xor-int/2addr v0, v3

    new-instance v3, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15$1;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;)V

    invoke-virtual {p1, v1, v2, v0, v3}, Lio/rong/imkit/RongIM;->setConversationToTop(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ZLio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 1363
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$15;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIConversation;->getConversationTargetId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    check-cast v2, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/RongIM;->removeConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_1
    :goto_0
    return-void
.end method
