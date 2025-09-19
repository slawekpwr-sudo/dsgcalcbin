.class Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$2;
.super Ljava/lang/Object;
.source "CheckBoxDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->show(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

.field final synthetic val$checkboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$2;->this$0:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$2;->val$checkboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 104
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$2;->val$checkboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$000(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$2;->val$checkboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-interface {p1, v0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;->cancel(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V

    return-void
.end method
