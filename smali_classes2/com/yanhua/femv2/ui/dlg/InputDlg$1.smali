.class Lcom/yanhua/femv2/ui/dlg/InputDlg$1;
.super Ljava/lang/Object;
.source "InputDlg.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/InputDlg;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/InputDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 56
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/InputDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->hiddenKeyboard()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
