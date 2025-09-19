.class public Lcom/yanhua/femv2/ui/dlg/InputDlg;
.super Landroid/app/Dialog;
.source "InputDlg.java"


# static fields
.field public static final CANCEL_POSITION:I = 0x0

.field public static final OK_POSITION:I = 0x1


# instance fields
.field protected inputStr:Ljava/lang/String;

.field protected inputText:Landroid/widget/EditText;

.field protected mContext:Landroid/content/Context;

.field protected okBtn:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const-string p1, ""

    .line 25
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputStr:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const-string p1, ""

    .line 25
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputStr:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 1

    const v0, 0x7f1100cb

    .line 41
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const-string v0, ""

    .line 25
    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputStr:Ljava/lang/String;

    const/4 v0, 0x0

    .line 42
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->setCancelable(Z)V

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->mContext:Landroid/content/Context;

    .line 44
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputStr:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputStr:Ljava/lang/String;

    .line 45
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const p3, 0x7f0c00bf

    const/4 v0, 0x0

    invoke-virtual {p1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const p3, 0x7f0904ae

    .line 46
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x7f090137

    .line 47
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputText:Landroid/widget/EditText;

    .line 48
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputText:Landroid/widget/EditText;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputStr:Ljava/lang/String;

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 50
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputText:Landroid/widget/EditText;

    new-instance p3, Lcom/yanhua/femv2/ui/dlg/InputDlg$1;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/ui/dlg/InputDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/InputDlg;)V

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    const p2, 0x7f090293

    .line 62
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->okBtn:Landroid/widget/TextView;

    .line 63
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->okBtn:Landroid/widget/TextView;

    new-instance p3, Lcom/yanhua/femv2/ui/dlg/InputDlg$2;

    invoke-direct {p3, p0, p4}, Lcom/yanhua/femv2/ui/dlg/InputDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/InputDlg;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0900ad

    .line 72
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/ui/dlg/InputDlg$3;

    invoke-direct {p3, p0, p4}, Lcom/yanhua/femv2/ui/dlg/InputDlg$3;-><init>(Lcom/yanhua/femv2/ui/dlg/InputDlg;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const-string p1, ""

    .line 25
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputStr:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getInputStr()Ljava/lang/String;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputStr:Ljava/lang/String;

    return-object v0
.end method

.method protected hiddenKeyboard()V
    .locals 3

    .line 106
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->mContext:Landroid/content/Context;

    const-string v1, "input_method"

    .line 107
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 108
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 109
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 111
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setAckBtnText(Ljava/lang/String;)V
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->okBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setHint(Ljava/lang/String;)V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputText:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    const-string v1, ""

    .line 85
    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputStr:Ljava/lang/String;

    .line 86
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 87
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputText:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setMaxLines(I)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/InputDlg;->inputText:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 92
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setMaxLines(I)V

    :cond_0
    return-void
.end method
