.class Lcom/yanhua/femv2/ui/dlg/InputDlg$3;
.super Ljava/lang/Object;
.source "InputDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/InputDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/InputDlg;

.field final synthetic val$onClickListener:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/InputDlg;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/InputDlg;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg$3;->val$onClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 75
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/InputDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->hiddenKeyboard()V

    .line 76
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg$3;->val$onClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_0

    .line 77
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/InputDlg;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method
