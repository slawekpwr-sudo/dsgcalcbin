.class public Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;
.super Landroid/app/Dialog;
.source "CommonAlertDlg.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;,
        Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;,
        Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;
    }
.end annotation


# instance fields
.field private mClickListener:Landroid/view/View$OnClickListener;

.field private mNegativeListener:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;

.field private mPositiveListener:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;

.field private mTitle:Ljava/lang/String;

.field private mTvContent:Landroid/widget/TextView;

.field private mTvNegative:Landroid/widget/TextView;

.field private mTvPositive:Landroid/widget/TextView;

.field private mTvTitleName:Landroid/widget/TextView;

.field private negativeButtonName:Ljava/lang/String;

.field private positiveButtonName:Ljava/lang/String;

.field private tvContentText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f1100c9

    .line 37
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 29
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mNegativeListener:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mNegativeListener:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;

    return-object p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mPositiveListener:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mPositiveListener:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;

    return-object p1
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->positiveButtonName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->negativeButtonName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->tvContentText:Ljava/lang/String;

    return-object p1
.end method

.method private show(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V
    .locals 2

    .line 62
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTitle:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 63
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvTitleName:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    :cond_0
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvNegative:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->negativeButtonName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvPositive:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->positiveButtonName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvNegative:Landroid/widget/TextView;

    new-instance v1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$2;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvPositive:Landroid/widget/TextView;

    new-instance v1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$3;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$3;-><init>(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->tvContentText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 87
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvContent:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->tvContentText:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvContent:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 91
    :cond_1
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->setCanceledOnTouchOutside(Z)V

    return-void
.end method


# virtual methods
.method public isShowing()Z
    .locals 1

    .line 58
    invoke-super {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 42
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0082

    .line 43
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->setContentView(I)V

    const p1, 0x7f0904d0

    .line 44
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvTitleName:Landroid/widget/TextView;

    const p1, 0x7f0904c7

    .line 45
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvContent:Landroid/widget/TextView;

    const p1, 0x7f0904c4

    .line 46
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvNegative:Landroid/widget/TextView;

    const p1, 0x7f0904ce

    .line 47
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->mTvPositive:Landroid/widget/TextView;

    return-void
.end method

.method public show()V
    .locals 0

    .line 52
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 53
    invoke-direct {p0, p0}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->show(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V

    return-void
.end method
