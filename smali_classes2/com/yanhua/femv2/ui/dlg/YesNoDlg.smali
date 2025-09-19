.class public Lcom/yanhua/femv2/ui/dlg/YesNoDlg;
.super Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
.source "YesNoDlg.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method


# virtual methods
.method protected init(Landroid/content/Context;)V
    .locals 2

    .line 31
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->init(Landroid/content/Context;)V

    .line 33
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c009f

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0904ac

    .line 34
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mTitleView:Landroid/widget/TextView;

    const v0, 0x7f0904a5

    .line 35
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mMsgView:Landroid/widget/TextView;

    const v0, 0x7f090292

    .line 36
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 37
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/YesNoDlg$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090287

    .line 43
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 44
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/YesNoDlg$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setContentView(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 51
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCancelable(Z)V

    const/16 p1, 0x10

    .line 52
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mType:I

    const-wide/16 v0, 0x0

    .line 53
    iput-wide v0, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mId:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;
    .locals 2

    const v0, 0x7f090292

    .line 72
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f090287

    .line 73
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 75
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    if-eqz v1, :cond_1

    .line 77
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-object p0
.end method

.method public bridge synthetic setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 0

    .line 16
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    move-result-object p1

    return-object p1
.end method

.method public setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;
    .locals 1

    .line 66
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mMessage:Ljava/lang/String;

    .line 67
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mMsgView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 68
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mMsgView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public bridge synthetic setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 0

    .line 16
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    move-result-object p1

    return-object p1
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;
    .locals 1

    .line 60
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mTitle:Ljava/lang/String;

    .line 61
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mTitleView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 62
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mTitleView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method
