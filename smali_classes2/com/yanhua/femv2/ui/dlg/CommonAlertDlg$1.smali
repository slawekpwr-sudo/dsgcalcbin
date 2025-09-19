.class Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$1;
.super Ljava/lang/Object;
.source "CommonAlertDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 32
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->cancel()V

    return-void
.end method
