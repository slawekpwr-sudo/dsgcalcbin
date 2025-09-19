.class Lcom/yanhua/femv2/activity/BluetoothListActivity$8;
.super Ljava/lang/Object;
.source "BluetoothListActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/BluetoothListActivity;->showDialogForHelp()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 562
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$8;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$8;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    if-nez p4, :cond_0

    .line 566
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$8;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    .line 567
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$8;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->finish()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    if-ne p4, p1, :cond_1

    .line 570
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$8;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_1
    :goto_0
    return-void
.end method
