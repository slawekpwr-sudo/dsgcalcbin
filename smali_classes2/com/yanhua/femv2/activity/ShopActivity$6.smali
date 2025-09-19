.class Lcom/yanhua/femv2/activity/ShopActivity$6;
.super Ljava/lang/Object;
.source "ShopActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShopActivity;->showDialogForAutoGoShop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ShopActivity;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShopActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 464
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$6;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity$6;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    if-nez p4, :cond_1

    .line 468
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$6;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    .line 469
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$6;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$900(Lcom/yanhua/femv2/activity/ShopActivity;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "1"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 470
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$6;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    const-class p2, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    .line 472
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$6;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ShopActivity;->finish()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    if-ne p4, p1, :cond_2

    .line 475
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$6;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_2
    :goto_0
    return-void
.end method
