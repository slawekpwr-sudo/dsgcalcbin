.class Lio/rong/imkit/fragment/ConversationListFragment$15$1;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "ConversationListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationListFragment$15;->onOptionsItemClicked(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/fragment/ConversationListFragment$15;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationListFragment$15;)V
    .locals 0

    .line 1272
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationListFragment$15;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/Boolean;)V
    .locals 3

    .line 1275
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationListFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationListFragment$15;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationListFragment$15;->val$uiConversation:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {p1}, Lio/rong/imkit/model/UIConversation;->isTop()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1276
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationListFragment$15;

    iget-object v1, v1, Lio/rong/imkit/fragment/ConversationListFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    sget v2, Lio/rong/imkit/R$string;->rc_conversation_list_popup_cancel_top:I

    invoke-virtual {v1, v2}, Lio/rong/imkit/fragment/ConversationListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1278
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationListFragment$15$1;->this$1:Lio/rong/imkit/fragment/ConversationListFragment$15;

    iget-object v1, v1, Lio/rong/imkit/fragment/ConversationListFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationListFragment;

    sget v2, Lio/rong/imkit/R$string;->rc_conversation_list_dialog_set_top:I

    invoke-virtual {v1, v2}, Lio/rong/imkit/fragment/ConversationListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1272
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationListFragment$15$1;->onSuccess(Ljava/lang/Boolean;)V

    return-void
.end method
