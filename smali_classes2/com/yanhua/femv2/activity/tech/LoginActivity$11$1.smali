.class Lcom/yanhua/femv2/activity/tech/LoginActivity$11$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity$11;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$11;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity$11;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 805
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$11$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$11;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$11$1;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    if-nez p4, :cond_0

    .line 809
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 810
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "yhstore://yhstore.net?action=web_open_action_auth_sucess&showConfirm="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$11$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$11;

    iget-object p3, p3, Lcom/yanhua/femv2/activity/tech/LoginActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object p3, p3, Lcom/yanhua/femv2/activity/tech/LoginActivity;->showConfirm:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$11$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$11;

    iget-object p3, p3, Lcom/yanhua/femv2/activity/tech/LoginActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object p3, p3, Lcom/yanhua/femv2/activity/tech/LoginActivity;->redirect_url:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "&mode="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$11$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$11;

    iget-object p3, p3, Lcom/yanhua/femv2/activity/tech/LoginActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object p3, p3, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mode:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 811
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p2, 0x10000000

    .line 812
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 813
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$11$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$11;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/tech/LoginActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$900(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 814
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$11$1;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    if-ne p4, p1, :cond_1

    .line 817
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$11$1;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_1
    :goto_0
    return-void
.end method
