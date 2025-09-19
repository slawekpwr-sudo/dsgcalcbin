.class public Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;
.super Lcom/yanhua/femv2/ui/dlg/BasicDlg;
.source "BussinessStateDlg.java"


# instance fields
.field private mImageView:Landroid/widget/ImageView;

.field private mMsgView:Landroid/widget/TextView;

.field private progressBar:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method private hiddenCircleBar()V
    .locals 2

    .line 97
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->stopAnim()V

    .line 98
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 99
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private hiddenProgressBar()V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 94
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private startAnim()V
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 107
    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_0
    return-void
.end method

.method private stopAnim()V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 103
    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 0

    .line 121
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->stopAnim()V

    .line 122
    invoke-super {p0}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->cancel()V

    return-void
.end method

.method public dismiss()V
    .locals 0

    .line 116
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->stopAnim()V

    .line 117
    invoke-super {p0}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->dismiss()V

    return-void
.end method

.method protected init(Landroid/content/Context;)V
    .locals 2

    .line 45
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->init(Landroid/content/Context;)V

    .line 47
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c0093

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 48
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setContentView(Landroid/view/View;)V

    const v0, 0x7f0901b0

    .line 49
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mImageView:Landroid/widget/ImageView;

    const v0, 0x7f0901b1

    .line 50
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mMsgView:Landroid/widget/TextView;

    const v0, 0x7f0902d9

    .line 51
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->progressBar:Landroid/widget/ProgressBar;

    .line 53
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 54
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ScreenUtil;->isScreenLandscape(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070496

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    goto :goto_0

    .line 57
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0703b8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    :goto_0
    float-to-int v0, v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v0, -0x2

    .line 58
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 59
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public setGravity(I)V
    .locals 3

    .line 64
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 65
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x11

    .line 66
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 67
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 68
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mMsgView:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 73
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-object p0
.end method

.method public setProgressBarPercent(I)V
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    .line 89
    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_0
    return-void
.end method

.method public show()V
    .locals 0

    .line 111
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->startAnim()V

    .line 112
    invoke-super {p0}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->show()V

    return-void
.end method

.method public showCircleBar()V
    .locals 2

    .line 82
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->hiddenProgressBar()V

    .line 83
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->mImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 84
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 85
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->startAnim()V

    return-void
.end method

.method public showProgressBar()V
    .locals 2

    .line 77
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->hiddenCircleBar()V

    .line 78
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 79
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method
