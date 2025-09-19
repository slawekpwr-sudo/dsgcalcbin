.class public Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;
.super Lcom/yanhua/femv2/ui/dlg/YesNoDlg;
.source "ThreeBtnDlg.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method


# virtual methods
.method protected init(Landroid/content/Context;)V
    .locals 2

    .line 31
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->init(Landroid/content/Context;)V

    .line 32
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c009d

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0904ac

    .line 33
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->mTitleView:Landroid/widget/TextView;

    const v0, 0x7f0904a5

    .line 34
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->mMsgView:Landroid/widget/TextView;

    const v0, 0x7f09022b

    .line 35
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 36
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0900b8

    .line 42
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 43
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0903d8

    .line 49
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 50
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg$3;-><init>(Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->setContentView(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 57
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->setCancelable(Z)V

    const/16 p1, 0x11

    .line 58
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->mType:I

    const-wide/16 v0, 0x0

    .line 59
    iput-wide v0, p0, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->mId:J

    return-void
.end method

.method public setBtnTitles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;
    .locals 3

    const v0, 0x7f09022b

    .line 63
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0900b8

    .line 64
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0903d8

    .line 65
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/ui/dlg/ThreeBtnDlg;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 67
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    if-eqz v1, :cond_1

    .line 69
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz v2, :cond_2

    .line 71
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-object p0
.end method
