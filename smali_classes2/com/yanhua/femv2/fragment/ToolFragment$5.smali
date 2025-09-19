.class Lcom/yanhua/femv2/fragment/ToolFragment$5;
.super Ljava/lang/Object;
.source "ToolFragment.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/ToolFragment;->showDialogForAutoGoShop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

.field final synthetic val$result:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 611
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$5;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$5;->val$result:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/ToolFragment$5;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x1

    if-nez p4, :cond_0

    .line 616
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/ToolFragment$5;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {p3}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$1000(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/content/Context;

    move-result-object p3

    const-class p4, Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 617
    iget-object p3, p0, Lcom/yanhua/femv2/fragment/ToolFragment$5;->val$result:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    const-string p4, "load_url_key"

    invoke-virtual {p2, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 618
    iget-object p3, p0, Lcom/yanhua/femv2/fragment/ToolFragment$5;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {p3, p2}, Lcom/yanhua/femv2/fragment/ToolFragment;->startActivity(Landroid/content/Intent;)V

    .line 619
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$5;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    .line 620
    sput-boolean p1, Lcom/yanhua/femv2/fragment/ToolFragment;->isLoadShopweb:Z

    goto :goto_0

    :cond_0
    if-ne p4, p1, :cond_1

    .line 623
    sput-boolean p1, Lcom/yanhua/femv2/fragment/ToolFragment;->isLoadShopweb:Z

    .line 624
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$5;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_1
    :goto_0
    return-void
.end method
