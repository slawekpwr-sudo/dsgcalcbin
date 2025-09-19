.class Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1$1;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;)V
    .locals 0

    .line 985
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPositiveButtonClicked()V
    .locals 3

    .line 987
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager;->joinLocationSharing()I

    move-result v0

    if-nez v0, :cond_1

    .line 989
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 990
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 991
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    const-string v2, "participants"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 994
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 996
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f100359

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 998
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1$1;->this$2:Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f100348

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_0
    return-void
.end method
