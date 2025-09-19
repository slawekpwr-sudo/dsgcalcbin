.class Lcom/yanhua/femv2/ui/dlg/PromptDlg$2;
.super Ljava/lang/Object;
.source "PromptDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setRightButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/PromptDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/PromptDlg;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 130
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PromptDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->cancel()V

    return-void
.end method
