.class Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$2;
.super Ljava/lang/Object;
.source "FileSelectDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 155
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$202(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;Ljava/io/File;)Ljava/io/File;

    .line 156
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$300(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V

    return-void
.end method
