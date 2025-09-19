.class Lcom/yanhua/femv2/activity/HexEditorActivity$1;
.super Ljava/lang/Object;
.source "HexEditorActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/HexEditorActivity;->showHostPotHintDlg(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

.field final synthetic val$dlg:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

.field final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/HexEditorActivity;Lcom/yanhua/femv2/ui/dlg/AlertDlg;Ljava/lang/Runnable;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$1;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$1;->val$dlg:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$1;->val$runnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    .line 207
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$1;->val$dlg:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->dismiss()V

    .line 208
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$1;->val$runnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
