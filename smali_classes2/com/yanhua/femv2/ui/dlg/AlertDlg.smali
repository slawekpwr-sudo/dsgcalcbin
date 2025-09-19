.class public Lcom/yanhua/femv2/ui/dlg/AlertDlg;
.super Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
.source "AlertDlg.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method


# virtual methods
.method protected init(Landroid/content/Context;)V
    .locals 3

    .line 33
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->init(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 34
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mType:I

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0081

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904ac

    .line 36
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mTitleView:Landroid/widget/TextView;

    const v1, 0x7f0904a5

    .line 37
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mMsgView:Landroid/widget/TextView;

    const v1, 0x7f09001b

    .line 38
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 39
    new-instance v2, Lcom/yanhua/femv2/ui/dlg/AlertDlg$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/AlertDlg;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 48
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setContentView(Landroid/view/View;)V

    .line 49
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCancelable(Z)V

    .line 50
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mType:I

    return-void
.end method

.method public setContentCopyable(Z)Lcom/yanhua/femv2/ui/dlg/AlertDlg;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mMsgView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mMsgView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    :cond_0
    return-object p0
.end method

.method public setGravity(I)Lcom/yanhua/femv2/ui/dlg/AlertDlg;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mMsgView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mMsgView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    :cond_0
    return-object p0
.end method

.method public setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;
    .locals 1

    .line 68
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mMessage:Ljava/lang/String;

    .line 69
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mMsgView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 70
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mMsgView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public bridge synthetic setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 0

    .line 18
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object p1

    return-object p1
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;
    .locals 1

    .line 61
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mTitle:Ljava/lang/String;

    .line 62
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mTitleView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 63
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mTitleView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public bridge synthetic setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 0

    .line 18
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object p1

    return-object p1
.end method
