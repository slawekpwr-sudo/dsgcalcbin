.class public abstract Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;
.super Landroid/widget/FrameLayout;
.source "LoadingLayout.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;


# static fields
.field static final ANIMATION_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field static final LOG_TAG:Ljava/lang/String; = "PullToRefresh-LoadingLayout"


# instance fields
.field protected final mHeaderImage:Landroid/widget/ImageView;

.field protected final mHeaderProgress:Landroid/widget/ProgressBar;

.field private final mHeaderText:Landroid/widget/TextView;

.field private mInnerLayout:Landroid/widget/FrameLayout;

.field protected final mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

.field private mPullLabel:Ljava/lang/CharSequence;

.field private mRefreshingLabel:Ljava/lang/CharSequence;

.field private mReleaseLabel:Ljava/lang/CharSequence;

.field protected final mScrollDirection:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

.field private final mSubHeaderText:Landroid/widget/TextView;

.field private mUseIntrinsicAnimation:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->ANIMATION_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;Landroid/content/res/TypedArray;)V
    .locals 5

    .line 68
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 69
    iput-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    .line 70
    iput-object p3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mScrollDirection:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    .line 72
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout$1;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    invoke-virtual {p3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 78
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c00f6

    invoke-virtual {v0, v2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_0

    .line 74
    :cond_0
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c00f5

    invoke-virtual {v0, v2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    :goto_0
    const v0, 0x7f09016c

    .line 82
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mInnerLayout:Landroid/widget/FrameLayout;

    .line 83
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mInnerLayout:Landroid/widget/FrameLayout;

    const v2, 0x7f090481

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mInnerLayout:Landroid/widget/FrameLayout;

    const v2, 0x7f0902d8

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderProgress:Landroid/widget/ProgressBar;

    .line 85
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mInnerLayout:Landroid/widget/FrameLayout;

    const v2, 0x7f0902e4

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    .line 86
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mInnerLayout:Landroid/widget/FrameLayout;

    const v2, 0x7f0902e3

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderImage:Landroid/widget/ImageView;

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mInnerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 90
    sget-object v2, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout$1;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Mode:[I

    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x3

    const/4 v4, 0x5

    if-eq v2, v1, :cond_2

    .line 102
    sget-object v2, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->VERTICAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    if-ne p3, v2, :cond_1

    const/16 p3, 0x50

    goto :goto_1

    :cond_1
    const/4 p3, 0x5

    :goto_1
    iput p3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const p3, 0x7f100292

    .line 105
    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mPullLabel:Ljava/lang/CharSequence;

    const p3, 0x7f100293

    .line 106
    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mRefreshingLabel:Ljava/lang/CharSequence;

    const p3, 0x7f100294

    .line 107
    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mReleaseLabel:Ljava/lang/CharSequence;

    goto :goto_3

    .line 92
    :cond_2
    sget-object v2, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->VERTICAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    if-ne p3, v2, :cond_3

    const/16 p3, 0x30

    goto :goto_2

    :cond_3
    const/4 p3, 0x3

    :goto_2
    iput p3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const p3, 0x7f10028c

    .line 95
    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mPullLabel:Ljava/lang/CharSequence;

    const p3, 0x7f10028d

    .line 96
    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mRefreshingLabel:Ljava/lang/CharSequence;

    const p3, 0x7f10028e

    .line 97
    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mReleaseLabel:Ljava/lang/CharSequence;

    :goto_3
    const/4 p3, 0x7

    .line 111
    invoke-virtual {p4, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 112
    invoke-virtual {p4, p3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    if-eqz p3, :cond_4

    .line 114
    invoke-static {p0, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/ViewCompat;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    :cond_4
    const/16 p3, 0x9

    .line 118
    invoke-virtual {p4, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 119
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 120
    invoke-virtual {p4, p3, v0}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 121
    iget p3, v0, Landroid/util/TypedValue;->data:I

    invoke-direct {p0, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setTextAppearance(I)V

    :cond_5
    const/16 p3, 0x12

    .line 123
    invoke-virtual {p4, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 124
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 125
    invoke-virtual {p4, p3, v0}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 126
    iget p3, v0, Landroid/util/TypedValue;->data:I

    invoke-direct {p0, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setSubTextAppearance(I)V

    :cond_6
    const/16 p3, 0xa

    .line 130
    invoke-virtual {p4, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 131
    invoke-virtual {p4, p3}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    if-eqz p3, :cond_7

    .line 133
    invoke-direct {p0, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_7
    const/16 p3, 0x8

    .line 136
    invoke-virtual {p4, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 137
    invoke-virtual {p4, p3}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    if-eqz p3, :cond_8

    .line 139
    invoke-direct {p0, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setSubTextColor(Landroid/content/res/ColorStateList;)V

    :cond_8
    const/4 p3, 0x0

    const/4 v0, 0x2

    .line 145
    invoke-virtual {p4, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 146
    invoke-virtual {p4, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    .line 151
    :cond_9
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout$1;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Mode:[I

    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->ordinal()I

    move-result p2

    aget p2, v0, p2

    if-eq p2, v1, :cond_b

    .line 154
    invoke-virtual {p4, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 155
    invoke-virtual {p4, v4}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_4

    :cond_a
    const/4 p2, 0x6

    .line 156
    invoke-virtual {p4, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string p3, "ptrDrawableTop"

    const-string v0, "ptrDrawableStart"

    .line 157
    invoke-static {p3, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/Utils;->warnDeprecation(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    invoke-virtual {p4, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_4

    :cond_b
    const/4 p2, 0x4

    .line 163
    invoke-virtual {p4, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 164
    invoke-virtual {p4, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_4

    .line 165
    :cond_c
    invoke-virtual {p4, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_d

    const-string p2, "ptrDrawableBottom"

    const-string p3, "ptrDrawableEnd"

    .line 166
    invoke-static {p2, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/Utils;->warnDeprecation(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    invoke-virtual {p4, v3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    :cond_d
    :goto_4
    if-nez p3, :cond_e

    .line 174
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->getDefaultDrawableResId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    .line 178
    :cond_e
    invoke-virtual {p0, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setLoadingDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 180
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->reset()V

    return-void
.end method

.method private setSubHeaderText(Ljava/lang/CharSequence;)V
    .locals 2

    .line 348
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 349
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 350
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 352
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 356
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-ne v1, p1, :cond_1

    .line 357
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private setSubTextAppearance(I)V
    .locals 2

    .line 364
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 365
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

.method private setSubTextColor(Landroid/content/res/ColorStateList;)V
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 371
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method private setTextAppearance(I)V
    .locals 2

    .line 376
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 377
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 379
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 380
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    :cond_1
    return-void
.end method

.method private setTextColor(Landroid/content/res/ColorStateList;)V
    .locals 1

    .line 385
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 386
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 388
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 389
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public final getContentSize()I
    .locals 2

    .line 196
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout$1;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mScrollDirection:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 201
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mInnerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    return v0

    .line 198
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mInnerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    return v0
.end method

.method protected abstract getDefaultDrawableResId()I
.end method

.method public final hideAllViews()V
    .locals 2

    .line 206
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    const/4 v1, 0x4

    if-nez v0, :cond_0

    .line 207
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 210
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 212
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 213
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderImage:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 215
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 216
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    return-void
.end method

.method protected abstract onLoadingDrawableSet(Landroid/graphics/drawable/Drawable;)V
.end method

.method public final onPull(F)V
    .locals 1

    .line 221
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mUseIntrinsicAnimation:Z

    if-nez v0, :cond_0

    .line 222
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->onPullImpl(F)V

    :cond_0
    return-void
.end method

.method protected abstract onPullImpl(F)V
.end method

.method public final pullToRefresh()V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 228
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mPullLabel:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->pullToRefreshImpl()V

    return-void
.end method

.method protected abstract pullToRefreshImpl()V
.end method

.method public final refreshing()V
    .locals 2

    .line 236
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 237
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mRefreshingLabel:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 240
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mUseIntrinsicAnimation:Z

    if-eqz v0, :cond_1

    .line 241
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    goto :goto_0

    .line 244
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->refreshingImpl()V

    .line 247
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    .line 248
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method protected abstract refreshingImpl()V
.end method

.method public final releaseToRefresh()V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 254
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mReleaseLabel:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 258
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->releaseToRefreshImpl()V

    return-void
.end method

.method protected abstract releaseToRefreshImpl()V
.end method

.method public final reset()V
    .locals 2

    .line 262
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 263
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mPullLabel:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderImage:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 267
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mUseIntrinsicAnimation:Z

    if-eqz v0, :cond_1

    .line 268
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    goto :goto_0

    .line 271
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->resetImpl()V

    .line 274
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 275
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 276
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 278
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    :goto_1
    return-void
.end method

.method protected abstract resetImpl()V
.end method

.method public final setHeight(I)V
    .locals 1

    .line 184
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 185
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 186
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->requestLayout()V

    return-void
.end method

.method public setLastUpdatedLabel(Ljava/lang/CharSequence;)V
    .locals 0

    .line 285
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setSubHeaderText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setLoadingDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderImage:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 291
    instance-of v0, p1, Landroid/graphics/drawable/AnimationDrawable;

    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mUseIntrinsicAnimation:Z

    .line 294
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->onLoadingDrawableSet(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setPullLabel(Ljava/lang/CharSequence;)V
    .locals 0

    .line 298
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mPullLabel:Ljava/lang/CharSequence;

    return-void
.end method

.method public setRefreshingLabel(Ljava/lang/CharSequence;)V
    .locals 0

    .line 302
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mRefreshingLabel:Ljava/lang/CharSequence;

    return-void
.end method

.method public setReleaseLabel(Ljava/lang/CharSequence;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mReleaseLabel:Ljava/lang/CharSequence;

    return-void
.end method

.method public setTextTypeface(Landroid/graphics/Typeface;)V
    .locals 1

    .line 311
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public final setWidth(I)V
    .locals 1

    .line 190
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 191
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 192
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->requestLayout()V

    return-void
.end method

.method public final showInvisibleViews()V
    .locals 3

    .line 315
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-ne v2, v0, :cond_0

    .line 316
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 318
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result v0

    if-ne v2, v0, :cond_1

    .line 319
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 321
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-ne v2, v0, :cond_2

    .line 322
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mHeaderImage:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 324
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-ne v2, v0, :cond_3

    .line 325
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->mSubHeaderText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    return-void
.end method
