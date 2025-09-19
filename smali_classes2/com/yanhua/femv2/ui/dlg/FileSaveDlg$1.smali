.class Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$1;
.super Ljava/lang/Object;
.source "FileSaveDlg.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 119
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 120
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->hiddenKeyboard()V

    return-void

    .line 123
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$102(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Z)Z

    .line 126
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 127
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$302(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Ljava/io/File;)Ljava/io/File;

    .line 128
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$400(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V

    :cond_1
    return-void
.end method
