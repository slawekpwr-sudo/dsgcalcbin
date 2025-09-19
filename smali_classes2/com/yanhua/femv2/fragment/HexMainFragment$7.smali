.class Lcom/yanhua/femv2/fragment/HexMainFragment$7;
.super Ljava/lang/Object;
.source "HexMainFragment.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexMainFragment;->shareFile(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V
    .locals 0

    .line 1008
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$7;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onCanceled(Lio/rong/imlib/model/Message;)V
    .locals 0

    .line 1017
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$7;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissBussinessStateDlg()V

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 1

    .line 1033
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$7;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissBussinessStateDlg()V

    .line 1034
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$7;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$7;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    const v0, 0x7f10043b

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onProgress(Lio/rong/imlib/model/Message;I)V
    .locals 2

    .line 1011
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "send file progress:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1012
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$7;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/HexEditorActivity;->setProgressPercent(I)V

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 2

    .line 1027
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$7;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissBussinessStateDlg()V

    .line 1028
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$7;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$7;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    const v1, 0x7f10043c

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
