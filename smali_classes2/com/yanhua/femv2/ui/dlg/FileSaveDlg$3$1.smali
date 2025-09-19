.class Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$1;
.super Ljava/lang/Object;
.source "FileSaveDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$1;->this$1:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 179
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$1;->this$1:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$800(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
