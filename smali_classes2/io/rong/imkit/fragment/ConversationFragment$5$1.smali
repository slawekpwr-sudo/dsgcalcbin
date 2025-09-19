.class Lio/rong/imkit/fragment/ConversationFragment$5$1;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "ConversationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment$5;->onWarningViewClick(ILio/rong/imlib/model/Message;Landroid/view/View;)Z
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
.field final synthetic this$1:Lio/rong/imkit/fragment/ConversationFragment$5;

.field final synthetic val$data:Lio/rong/imlib/model/Message;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment$5;ILio/rong/imlib/model/Message;)V
    .locals 0

    .line 334
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$5$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$5;

    iput p2, p0, Lio/rong/imkit/fragment/ConversationFragment$5$1;->val$position:I

    iput-object p3, p0, Lio/rong/imkit/fragment/ConversationFragment$5$1;->val$data:Lio/rong/imlib/model/Message;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/Boolean;)V
    .locals 1

    .line 337
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 338
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$5$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$5;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$5;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object p1

    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment$5$1;->val$position:I

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->remove(I)V

    .line 339
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$5$1;->val$data:Lio/rong/imlib/model/Message;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Message;->setMessageId(I)V

    .line 340
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$5$1;->this$1:Lio/rong/imkit/fragment/ConversationFragment$5;

    iget-object p1, p1, Lio/rong/imkit/fragment/ConversationFragment$5;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$5$1;->val$data:Lio/rong/imlib/model/Message;

    invoke-virtual {p1, v0}, Lio/rong/imkit/fragment/ConversationFragment;->onResendItemClick(Lio/rong/imlib/model/Message;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 334
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment$5$1;->onSuccess(Ljava/lang/Boolean;)V

    return-void
.end method
