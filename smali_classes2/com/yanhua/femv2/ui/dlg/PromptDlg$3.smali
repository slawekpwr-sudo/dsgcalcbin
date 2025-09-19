.class Lcom/yanhua/femv2/ui/dlg/PromptDlg$3;
.super Ljava/lang/Object;
.source "PromptDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/PromptDlg;->showPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$promptDlg:Lcom/yanhua/femv2/ui/dlg/PromptDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/PromptDlg;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg$3;->val$promptDlg:Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 164
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg$3;->val$promptDlg:Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->dismiss()V

    return-void
.end method
