.class public Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;
.super Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
.source "MoreBtnDlg.java"


# instance fields
.field private btnTitles:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private clickListener:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;I)V

    .line 27
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->clickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/util/SparseArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->clickListener:Landroid/view/View$OnClickListener;

    .line 35
    iput-object p3, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->btnTitles:Landroid/util/SparseArray;

    .line 36
    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mMessage:Ljava/lang/String;

    .line 37
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->initView()V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    .line 27
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->clickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method private addBtn(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-lez p3, :cond_0

    .line 79
    new-instance v2, Landroid/view/View;

    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 80
    invoke-virtual {v2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 81
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x5

    invoke-static {v4}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v4

    invoke-direct {v3, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    :cond_0
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 85
    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f06010d

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 86
    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f08008b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0x11

    .line 87
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 88
    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070ae9

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 89
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 91
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 94
    invoke-virtual {p1, v2, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private initView()V
    .locals 3

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c009f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904ac

    .line 56
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mTitleView:Landroid/widget/TextView;

    const v1, 0x7f0904a5

    .line 57
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mMsgView:Landroid/widget/TextView;

    .line 58
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->setContentView(Landroid/view/View;)V

    .line 59
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->setBtns()V

    const/4 v0, 0x0

    .line 60
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->setCancelable(Z)V

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mMsgView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setBtns()V
    .locals 4

    .line 64
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->btnTitles:Landroid/util/SparseArray;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const v0, 0x7f09009a

    .line 66
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 67
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v1, 0x0

    .line 71
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->btnTitles:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 72
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->btnTitles:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 73
    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->btnTitles:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {p0, v0, v3, v2}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->addBtn(Landroid/view/ViewGroup;Ljava/lang/String;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method protected init(Landroid/content/Context;)V
    .locals 0

    .line 50
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->init(Landroid/content/Context;)V

    const/16 p1, 0x12

    .line 51
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mType:I

    return-void
.end method

.method public setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;
    .locals 0

    return-object p0
.end method

.method public setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;
    .locals 1

    .line 104
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mMessage:Ljava/lang/String;

    .line 105
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mMsgView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 106
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mMsgView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public bridge synthetic setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    move-result-object p1

    return-object p1
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;
    .locals 1

    .line 98
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mTitle:Ljava/lang/String;

    .line 99
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mTitleView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 100
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mTitleView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public bridge synthetic setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    move-result-object p1

    return-object p1
.end method
