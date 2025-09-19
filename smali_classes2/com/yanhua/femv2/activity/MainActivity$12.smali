.class Lcom/yanhua/femv2/activity/MainActivity$12;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/MainActivity;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/AlertDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;Lcom/yanhua/femv2/ui/dlg/AlertDlg;)V
    .locals 0

    .line 1701
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$12;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$12;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    .line 1705
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$12;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->dismiss()V

    return-void
.end method
