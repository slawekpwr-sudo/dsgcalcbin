.class Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$2;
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

    .line 182
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$2;->this$1:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 185
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$2;->this$1:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$800(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 186
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$2;->this$1:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$2;->this$1:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;

    iget-object v1, v1, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$300(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$2;->this$1:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;

    iget-object v1, v1, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    .line 187
    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 186
    invoke-static {p1, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$900(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Ljava/lang/String;)V

    return-void
.end method
