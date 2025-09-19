.class Lio/rong/imkit/fragment/ConversationFragment$5;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;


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

    .line 330
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$5;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReadReceiptStateClick(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 354
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$5;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {v0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->onReadReceiptStateClick(Lio/rong/imlib/model/Message;)V

    return-void
.end method

.method public onWarningViewClick(ILio/rong/imlib/model/Message;Landroid/view/View;)Z
    .locals 4

    .line 334
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p3

    const/4 v0, 0x1

    new-array v1, v0, [I

    invoke-virtual {p2}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    new-instance v2, Lio/rong/imkit/fragment/ConversationFragment$5$1;

    invoke-direct {v2, p0, p1, p2}, Lio/rong/imkit/fragment/ConversationFragment$5$1;-><init>(Lio/rong/imkit/fragment/ConversationFragment$5;ILio/rong/imlib/model/Message;)V

    invoke-virtual {p3, v1, v2}, Lio/rong/imlib/RongIMClient;->deleteMessages([ILio/rong/imlib/RongIMClient$ResultCallback;)V

    return v0
.end method
