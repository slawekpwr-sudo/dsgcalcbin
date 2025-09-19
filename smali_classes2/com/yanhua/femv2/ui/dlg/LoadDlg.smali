.class public Lcom/yanhua/femv2/ui/dlg/LoadDlg;
.super Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
.source "LoadDlg.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field protected mCurrentFilePath:Ljava/lang/String;

.field protected mCurrentFileView:Landroid/widget/TextView;

.field protected mCurrentIndex:I

.field protected mFileCountView:Landroid/widget/TextView;

.field protected mHeight:I

.field protected mPercentage:I

.field protected mPercentageView:Landroid/widget/TextView;

.field protected mProgressBar:Landroid/widget/ProgressBar;

.field protected mSubPercentage:I

.field protected mSubProgressBar:Landroid/widget/ProgressBar;

.field protected mTotalCount:I

.field protected mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    const-class v0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 25
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentage:I

    .line 26
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubPercentage:I

    .line 27
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentIndex:I

    .line 28
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mTotalCount:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;I)V

    const/4 p1, -0x1

    .line 25
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentage:I

    .line 26
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubPercentage:I

    .line 27
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentIndex:I

    .line 28
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mTotalCount:I

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const/4 p1, -0x1

    .line 25
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentage:I

    .line 26
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubPercentage:I

    .line 27
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentIndex:I

    .line 28
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mTotalCount:I

    return-void
.end method


# virtual methods
.method public getCurrentIndex()I
    .locals 1

    .line 113
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentIndex:I

    return v0
.end method

.method public getPercentage()I
    .locals 1

    .line 109
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentage:I

    return v0
.end method

.method public getTotalCount()I
    .locals 1

    .line 124
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mTotalCount:I

    return v0
.end method

.method protected init(Landroid/content/Context;)V
    .locals 6

    .line 53
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->init(Landroid/content/Context;)V

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0095

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09026d

    .line 55
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mMsgView:Landroid/widget/TextView;

    const v1, 0x7f0902d9

    .line 56
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mProgressBar:Landroid/widget/ProgressBar;

    const v1, 0x7f0902a9

    .line 57
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentageView:Landroid/widget/TextView;

    const v1, 0x7f0901ce

    .line 58
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mFileCountView:Landroid/widget/TextView;

    const/4 v1, 0x0

    .line 59
    invoke-virtual {p0, v1, v1, v1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setData(III)V

    const v2, 0x7f0900eb

    .line 60
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentFileView:Landroid/widget/TextView;

    const v2, 0x7f09046b

    .line 61
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    iput-object v2, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubProgressBar:Landroid/widget/ProgressBar;

    .line 72
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setContentView(Landroid/view/View;)V

    .line 73
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setCancelable(Z)V

    const/16 v0, 0x20

    .line 74
    iput v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mType:I

    .line 76
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "window"

    .line 79
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 81
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    if-nez p1, :cond_1

    return-void

    .line 84
    :cond_1
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 86
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 87
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v2, v2

    const-wide v4, 0x3fe999999999999aL    # 0.8

    mul-double v2, v2, v4

    double-to-int v2, v2

    iput v2, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 88
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v1, v1

    const-wide v3, 0x3fc70a3d70a3d70aL    # 0.18

    mul-double v1, v1, v3

    double-to-int v1, v1

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 89
    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 90
    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mWidth:I

    .line 91
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mHeight:I

    return-void
.end method

.method public setCurrentFile(Ljava/lang/String;)V
    .locals 1

    .line 147
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentFilePath:Ljava/lang/String;

    .line 148
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentFilePath:Ljava/lang/String;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentFileView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 149
    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 150
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentFileView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentFilePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setCurrentFileViewVisibility(I)V
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentFileView:Landroid/widget/TextView;

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setProgressBarVisibility(Landroid/view/View;I)V

    return-void
.end method

.method public setCurrentIndex(I)V
    .locals 1

    .line 117
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentIndex:I

    if-ne v0, p1, :cond_0

    return-void

    .line 119
    :cond_0
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentIndex:I

    .line 120
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setFileCount()V

    return-void
.end method

.method public setData(III)V
    .locals 0

    .line 135
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setPercentage(I)V

    .line 136
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setCurrentIndex(I)V

    .line 137
    invoke-virtual {p0, p3}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setTotalCount(I)V

    return-void
.end method

.method protected setFileCount()V
    .locals 6

    .line 141
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mFileCountView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 142
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f10020b

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget v5, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentIndex:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget v5, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mTotalCount:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 0

    .line 23
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;

    move-result-object p1

    return-object p1
.end method

.method public setPercentage(I)V
    .locals 5

    .line 94
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentage:I

    if-ne v0, p1, :cond_0

    return-void

    .line 96
    :cond_0
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentage:I

    .line 97
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mProgressBar:Landroid/widget/ProgressBar;

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    .line 98
    sget-object p1, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPercentage:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentage:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt p1, v1, :cond_1

    .line 100
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mProgressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentage:I

    invoke-virtual {p1, v1, v0}, Landroid/widget/ProgressBar;->setProgress(IZ)V

    goto :goto_0

    .line 102
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mProgressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentage:I

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 104
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentageView:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    .line 105
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f10020f

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mPercentage:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v3

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method

.method protected setProgressBarVisibility(Landroid/view/View;I)V
    .locals 2

    if-eqz p1, :cond_3

    .line 187
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, p2, :cond_3

    const/4 v0, 0x4

    .line 188
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eq v0, v1, :cond_0

    const/16 v0, 0x8

    .line 189
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-ne v0, v1, :cond_1

    :cond_0
    if-eqz p2, :cond_1

    goto :goto_1

    .line 192
    :cond_1
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 193
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 194
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mWidth:I

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 195
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mHeight:I

    if-nez p2, :cond_2

    const/16 p2, 0x64

    goto :goto_0

    :cond_2
    const/16 p2, -0x64

    :goto_0
    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 196
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    nop

    :cond_3
    :goto_1
    return-void
.end method

.method public setSubPercentage(I)V
    .locals 2

    .line 174
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubPercentage:I

    if-ne v0, p1, :cond_0

    return-void

    .line 176
    :cond_0
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubPercentage:I

    .line 177
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubProgressBar:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    .line 178
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x18

    if-lt p1, v0, :cond_1

    .line 179
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubProgressBar:Landroid/widget/ProgressBar;

    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubPercentage:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/ProgressBar;->setProgress(IZ)V

    goto :goto_0

    .line 181
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubProgressBar:Landroid/widget/ProgressBar;

    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubPercentage:I

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setSubProgressBarVisibility(I)V
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mCurrentFileView:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 170
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mSubProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setProgressBarVisibility(Landroid/view/View;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 0

    .line 23
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;

    move-result-object p1

    return-object p1
.end method

.method public setTotalCount(I)V
    .locals 1

    .line 128
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mTotalCount:I

    if-ne v0, p1, :cond_0

    return-void

    .line 130
    :cond_0
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->mTotalCount:I

    .line 131
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/LoadDlg;->setFileCount()V

    return-void
.end method
