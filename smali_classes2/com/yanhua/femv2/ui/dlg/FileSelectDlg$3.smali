.class Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$3;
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

    .line 159
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 162
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$400(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 163
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$400(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;->usrSelectedPath(Ljava/lang/String;)V

    .line 165
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->dismiss()V

    return-void
.end method
