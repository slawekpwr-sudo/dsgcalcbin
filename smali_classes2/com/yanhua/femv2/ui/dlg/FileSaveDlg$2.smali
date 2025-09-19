.class Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$2;
.super Ljava/lang/Object;
.source "FileSaveDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 137
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 140
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$300(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$302(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Ljava/io/File;)Ljava/io/File;

    .line 141
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$400(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V

    return-void
.end method
