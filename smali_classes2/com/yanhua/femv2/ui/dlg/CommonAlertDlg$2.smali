.class Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$2;
.super Ljava/lang/Object;
.source "CommonAlertDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->show(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

.field final synthetic val$commonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$2;->val$commonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 71
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$2;->val$commonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 72
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$2;->val$commonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$2;->val$commonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-interface {p1, v0}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;->cancel(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V

    :cond_0
    return-void
.end method
