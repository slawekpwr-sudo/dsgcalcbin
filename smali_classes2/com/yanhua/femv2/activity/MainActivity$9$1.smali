.class Lcom/yanhua/femv2/activity/MainActivity$9$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity$9;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/MainActivity$9;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

.field final synthetic val$tmpurl:Ljava/lang/String;

.field final synthetic val$typef:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity$9;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 1407
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$9;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->val$typef:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->val$tmpurl:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    if-nez p4, :cond_3

    .line 1413
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->val$typef:Ljava/lang/String;

    const-string p2, "new_article"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1414
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$9;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/MainActivity;->access$1900(Lcom/yanhua/femv2/activity/MainActivity;)Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1415
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->val$tmpurl:Ljava/lang/String;

    const-string p3, "load_url_key"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "ispushmsg"

    const-string p3, "1"

    .line 1416
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1417
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$9;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/MainActivity;->access$1900(Lcom/yanhua/femv2/activity/MainActivity;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1418
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->val$typef:Ljava/lang/String;

    const-string p2, "new_function"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1420
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/activity/MainActivity$9$1$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/MainActivity$9$1$1;-><init>(Lcom/yanhua/femv2/activity/MainActivity$9$1;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 1429
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->val$typef:Ljava/lang/String;

    const-string p2, "new_appVersion"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1431
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$9;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/MainActivity;->access$1900(Lcom/yanhua/femv2/activity/MainActivity;)Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/yanhua/femv2/activity/UpdateActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1432
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$9;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity$9;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/activity/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 1434
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    goto :goto_1

    :cond_3
    const/4 p1, 0x1

    if-ne p4, p1, :cond_4

    .line 1437
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$9$1;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_4
    :goto_1
    return-void
.end method
