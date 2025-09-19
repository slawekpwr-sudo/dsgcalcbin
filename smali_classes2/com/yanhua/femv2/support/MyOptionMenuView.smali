.class public Lcom/yanhua/femv2/support/MyOptionMenuView;
.super Landroid/widget/LinearLayout;
.source "MyOptionMenuView.java"

# interfaces
.implements Lme/kareluo/ui/PopLayout$OnBulgeChangeCallback;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/support/MyOptionMenuView$OnOptionMenuClickListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "OptionMenuView"


# instance fields
.field private mBottomPadding:I

.field private mBulgeSize:I

.field private mItemRes:I

.field private mLeftPadding:I

.field private mMenuClickListener:Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;

.field private mNeedLayout:Z

.field private mOptionMenus:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lme/kareluo/ui/OptionMenu;",
            ">;"
        }
    .end annotation
.end field

.field private mRightPadding:I

.field private mTextSize:F

.field private mTopPadding:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 42
    invoke-direct {p0, p1, v0, v1}, Lcom/yanhua/femv2/support/MyOptionMenuView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/MyOptionMenuView;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_0

    .line 47
    iput p2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mItemRes:I

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IF)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/MyOptionMenuView;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_0

    .line 51
    iput p2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mItemRes:I

    .line 52
    :cond_0
    iput p3, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTextSize:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/support/MyOptionMenuView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 59
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    .line 31
    iput-boolean v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mNeedLayout:Z

    const v0, 0x7f0c00d4

    .line 35
    iput v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mItemRes:I

    const/4 v0, 0x0

    .line 40
    iput v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTextSize:F

    .line 60
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/support/MyOptionMenuView;->initialize(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p4, 0x0

    .line 29
    iput p4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    .line 31
    iput-boolean p4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mNeedLayout:Z

    const p4, 0x7f0c00d4

    .line 35
    iput p4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mItemRes:I

    const/4 p4, 0x0

    .line 40
    iput p4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTextSize:F

    .line 74
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/support/MyOptionMenuView;->initialize(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private adjustChildCount(I)V
    .locals 8

    .line 161
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, p1, :cond_2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, p1, :cond_5

    if-ge v3, v0, :cond_0

    .line 165
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 166
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-eqz v6, :cond_1

    .line 167
    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 171
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->newMenuItemView()Lme/kareluo/ui/OptionItemView;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/support/MyOptionMenuView;->addView(Landroid/view/View;)V

    :goto_1
    const/4 v4, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2
    if-ge v3, v0, :cond_5

    .line 177
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-ge v3, p1, :cond_3

    .line 179
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-eqz v6, :cond_4

    .line 180
    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 184
    :cond_3
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    const/16 v7, 0x8

    if-eq v6, v7, :cond_4

    .line 185
    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    const/4 v4, 0x1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    if-eqz v4, :cond_6

    .line 192
    invoke-direct {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->resetPadding()V

    :cond_6
    return-void
.end method

.method private initialize(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 78
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    return-void
.end method

.method private newMenuItemView()Lme/kareluo/ui/OptionItemView;
    .locals 5

    .line 197
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mItemRes:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/support/MyOptionMenuView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lme/kareluo/ui/OptionItemView;

    .line 198
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 199
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getOrientation()I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-nez v2, :cond_1

    .line 200
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildCount()I

    move-result v2

    if-lez v2, :cond_0

    .line 201
    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    .line 203
    :cond_0
    invoke-virtual {v0}, Lme/kareluo/ui/OptionItemView;->getPaddingLeft()I

    move-result v2

    iput v2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mLeftPadding:I

    .line 204
    invoke-virtual {v0}, Lme/kareluo/ui/OptionItemView;->getPaddingTop()I

    move-result v2

    iput v2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTopPadding:I

    .line 205
    invoke-virtual {v0}, Lme/kareluo/ui/OptionItemView;->getPaddingRight()I

    move-result v2

    iput v2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mRightPadding:I

    .line 206
    invoke-virtual {v0}, Lme/kareluo/ui/OptionItemView;->getPaddingBottom()I

    move-result v2

    iput v2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBottomPadding:I

    .line 208
    :goto_0
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    goto :goto_2

    .line 210
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildCount()I

    move-result v2

    if-lez v2, :cond_2

    .line 211
    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    goto :goto_1

    .line 213
    :cond_2
    invoke-virtual {v0}, Lme/kareluo/ui/OptionItemView;->getPaddingLeft()I

    move-result v2

    iput v2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mLeftPadding:I

    .line 214
    invoke-virtual {v0}, Lme/kareluo/ui/OptionItemView;->getPaddingTop()I

    move-result v2

    iput v2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTopPadding:I

    .line 215
    invoke-virtual {v0}, Lme/kareluo/ui/OptionItemView;->getPaddingRight()I

    move-result v2

    iput v2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mRightPadding:I

    .line 216
    invoke-virtual {v0}, Lme/kareluo/ui/OptionItemView;->getPaddingBottom()I

    move-result v2

    iput v2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBottomPadding:I

    .line 218
    :goto_1
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 220
    :goto_2
    invoke-virtual {v0, v1}, Lme/kareluo/ui/OptionItemView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    invoke-virtual {v0, p0}, Lme/kareluo/ui/OptionItemView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private resetPadding()V
    .locals 9

    .line 226
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildCount()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-lez v0, :cond_2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 230
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mLeftPadding:I

    iget v2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    add-int/2addr v1, v2

    iget v3, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTopPadding:I

    add-int/2addr v3, v2

    iget v4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mRightPadding:I

    add-int/2addr v4, v2

    iget v5, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBottomPadding:I

    add-int/2addr v5, v2

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    goto/16 :goto_2

    .line 233
    :cond_0
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    sub-int/2addr v0, v2

    .line 234
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 235
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getOrientation()I

    move-result v4

    if-nez v4, :cond_1

    .line 236
    iget v4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mLeftPadding:I

    iget v5, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    add-int/2addr v4, v5

    iget v6, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTopPadding:I

    add-int/2addr v6, v5

    iget v7, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mRightPadding:I

    iget v8, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBottomPadding:I

    add-int/2addr v8, v5

    invoke-virtual {v1, v4, v6, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 239
    iget v1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mLeftPadding:I

    iget v4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTopPadding:I

    iget v5, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    add-int/2addr v4, v5

    iget v6, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mRightPadding:I

    add-int/2addr v6, v5

    iget v7, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBottomPadding:I

    add-int/2addr v7, v5

    invoke-virtual {v3, v1, v4, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    :goto_0
    if-ge v2, v0, :cond_2

    .line 243
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget v3, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mLeftPadding:I

    iget v4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTopPadding:I

    iget v5, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    add-int/2addr v4, v5

    iget v6, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mRightPadding:I

    iget v7, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBottomPadding:I

    add-int/2addr v7, v5

    invoke-virtual {v1, v3, v4, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 247
    :cond_1
    iget v4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mLeftPadding:I

    iget v5, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    add-int/2addr v4, v5

    iget v6, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTopPadding:I

    add-int/2addr v6, v5

    iget v7, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mRightPadding:I

    add-int/2addr v7, v5

    iget v5, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBottomPadding:I

    invoke-virtual {v1, v4, v6, v7, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 249
    iget v1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mLeftPadding:I

    iget v4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    add-int/2addr v1, v4

    iget v5, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTopPadding:I

    iget v6, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mRightPadding:I

    add-int/2addr v6, v4

    iget v7, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBottomPadding:I

    add-int/2addr v7, v4

    invoke-virtual {v3, v1, v5, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    :goto_1
    if-ge v2, v0, :cond_2

    .line 252
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget v3, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mLeftPadding:I

    iget v4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    add-int/2addr v3, v4

    iget v5, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTopPadding:I

    iget v6, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mRightPadding:I

    add-int/2addr v6, v4

    iget v4, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBottomPadding:I

    invoke-virtual {v1, v3, v5, v6, v4}, Landroid/view/View;->setPadding(IIII)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    return-void
.end method


# virtual methods
.method public getOptionMenus()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lme/kareluo/ui/OptionMenu;",
            ">;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    return-object v0
.end method

.method public getTextSize()F
    .locals 1

    .line 64
    iget v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTextSize:F

    return v0
.end method

.method public inflate(ILandroid/view/Menu;)V
    .locals 4

    .line 137
    new-instance v0, Landroid/view/MenuInflater;

    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/MenuInflater;-><init>(Landroid/content/Context;)V

    .line 138
    invoke-virtual {v0, p1, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 139
    iget-object p1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 140
    invoke-interface {p2}, Landroid/view/Menu;->size()I

    move-result p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 142
    iget-object v1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    new-instance v2, Lme/kareluo/ui/OptionMenu;

    invoke-interface {p2, v0}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-direct {v2, v3}, Lme/kareluo/ui/OptionMenu;-><init>(Landroid/view/MenuItem;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 144
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->notifyMenusChange()V

    return-void
.end method

.method public notifyMenusChange()V
    .locals 5

    .line 148
    iget-object v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->adjustChildCount(I)V

    .line 149
    iget-object v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildCount()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 151
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckedTextView;

    .line 152
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/CheckedTextView;->setTag(Ljava/lang/Object;)V

    .line 153
    iget v3, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTextSize:F

    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-lez v4, :cond_0

    .line 154
    invoke-virtual {v2, v3}, Landroid/widget/CheckedTextView;->setTextSize(F)V

    .line 155
    :cond_0
    iget-object v3, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lme/kareluo/ui/OptionMenu;

    invoke-virtual {v3, v2}, Lme/kareluo/ui/OptionMenu;->validate(Landroid/widget/CheckedTextView;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onBulgeChanged(II)V
    .locals 0

    .line 267
    iget p1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    if-eq p2, p1, :cond_0

    .line 268
    iput p2, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mBulgeSize:I

    .line 269
    invoke-direct {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->resetPadding()V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 279
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 281
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 282
    iget-object v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mMenuClickListener:Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 283
    iget-object v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mMenuClickListener:Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;

    iget-object v1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/kareluo/ui/OptionMenu;

    invoke-interface {v0, p1, v1}, Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;->onOptionMenuClick(ILme/kareluo/ui/OptionMenu;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 286
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OptionMenuView"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    const/4 p1, 0x0

    .line 262
    invoke-super {p0, p1, p1}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public requestLayout()V
    .locals 8

    .line 101
    iget-boolean v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mNeedLayout:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 102
    iput-boolean v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mNeedLayout:Z

    .line 103
    invoke-direct {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->resetPadding()V

    .line 107
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getOrientation()I

    move-result v1

    const/4 v2, -0x2

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, -0x2

    .line 114
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildCount()I

    move-result v5

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_2

    .line 116
    invoke-virtual {p0, v6}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 117
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v7, :cond_1

    .line 119
    iput v2, v7, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 120
    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 121
    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 122
    iput v1, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    if-lez v5, :cond_3

    .line 126
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 127
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_3

    .line 129
    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 133
    :cond_3
    invoke-super {p0}, Landroid/widget/LinearLayout;->requestLayout()V

    return-void
.end method

.method public setOnOptionMenuClickListener(Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;)V
    .locals 0

    .line 274
    iput-object p1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mMenuClickListener:Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;

    return-void
.end method

.method public setOptionMenus(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lme/kareluo/ui/OptionMenu;",
            ">;)V"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_0

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mOptionMenus:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 86
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->notifyMenusChange()V

    return-void
.end method

.method public setOrientation(I)V
    .locals 1

    .line 95
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/MyOptionMenuView;->getOrientation()I

    move-result v0

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mNeedLayout:Z

    .line 96
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-void
.end method

.method public setTextSize(F)V
    .locals 0

    .line 68
    iput p1, p0, Lcom/yanhua/femv2/support/MyOptionMenuView;->mTextSize:F

    return-void
.end method
