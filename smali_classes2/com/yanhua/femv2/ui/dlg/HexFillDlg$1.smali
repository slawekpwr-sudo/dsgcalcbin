.class Lcom/yanhua/femv2/ui/dlg/HexFillDlg$1;
.super Ljava/lang/Object;
.source "HexFillDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/HexFillDlg;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 71
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_0

    .line 72
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    const/16 v1, 0x7b

    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 74
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->cancel()V

    return-void
.end method
