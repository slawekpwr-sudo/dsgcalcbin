.class Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->onParticipantChanged(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$23;)V
    .locals 0

    .line 980
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 982
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lio/rong/imlib/RongIMClient;->getRealTimeLocationCurrentState(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    move-result-object p1

    .line 983
    sget-object v0, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_INCOMING:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    if-ne p1, v0, :cond_0

    .line 984
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f100391

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {p1, v1, v0}, Lio/rong/imkit/utilities/PromptPopupDialog;->newInstance(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/utilities/PromptPopupDialog;

    move-result-object p1

    .line 985
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;)V

    invoke-virtual {p1, v0}, Lio/rong/imkit/utilities/PromptPopupDialog;->setPromptButtonClickedListener(Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;)Lio/rong/imkit/utilities/PromptPopupDialog;

    .line 1003
    invoke-virtual {p1}, Lio/rong/imkit/utilities/PromptPopupDialog;->show()V

    goto :goto_0

    .line 1005
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1006
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1007
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    const-string v1, "participants"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 1010
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
