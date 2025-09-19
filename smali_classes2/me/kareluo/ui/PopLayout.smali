.class public Lme/kareluo/ui/PopLayout;
.super Landroid/widget/FrameLayout;
.source "PopLayout.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/kareluo/ui/PopLayout$OnBulgeChangeCallback;
    }
.end annotation


# static fields
.field private static final DEFAULT_BULGE_SIZE:I = 0x10

.field private static final DEFAULT_RADIUS:I = 0x10

.field private static final MODE:Landroid/graphics/Xfermode;

.field public static final SITE_BOTTOM:I = 0x3

.field public static final SITE_LEFT:I = 0x1

.field public static final SITE_RIGHT:I = 0x2

.field public static final SITE_TOP:I = 0x0

.field private static final TAG:Ljava/lang/String; = "PopLayout"


# instance fields
.field private mBulgePath:Landroid/graphics/Path;

.field private mBulgeSize:I

.field private mCornuteMatrix:Landroid/graphics/Matrix;

.field private mDestBulgePath:Landroid/graphics/Path;

.field private mOffset:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPopMaskPath:Landroid/graphics/Path;

.field private mRadiusSize:I

.field private mSiteMode:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 57
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lme/kareluo/ui/PopLayout;->MODE:Landroid/graphics/Xfermode;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 60
    invoke-direct {p0, p1, v0, v1}, Lme/kareluo/ui/PopLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 64
    invoke-direct {p0, p1, p2, v0}, Lme/kareluo/ui/PopLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 68
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lme/kareluo/ui/PopLayout;->mOffset:I

    const/16 v0, 0x10

    .line 29
    iput v0, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    .line 31
    iput v0, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    const/4 v0, 0x3

    .line 43
    iput v0, p0, Lme/kareluo/ui/PopLayout;->mSiteMode:I

    .line 69
    invoke-direct {p0, p1, p2, p3}, Lme/kareluo/ui/PopLayout;->initialize(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p4, 0x0

    .line 27
    iput p4, p0, Lme/kareluo/ui/PopLayout;->mOffset:I

    const/16 p4, 0x10

    .line 29
    iput p4, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    .line 31
    iput p4, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    const/4 p4, 0x3

    .line 43
    iput p4, p0, Lme/kareluo/ui/PopLayout;->mSiteMode:I

    .line 75
    invoke-direct {p0, p1, p2, p3}, Lme/kareluo/ui/PopLayout;->initialize(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private initialize(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 79
    sget-object p3, Lme/kareluo/ui/R$styleable;->PopLayout:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 80
    sget p2, Lme/kareluo/ui/R$styleable;->PopLayout_siteMode:I

    const/4 p3, 0x3

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lme/kareluo/ui/PopLayout;->mSiteMode:I

    .line 81
    sget p2, Lme/kareluo/ui/R$styleable;->PopLayout_radiusSize:I

    .line 82
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lme/kareluo/ui/R$dimen;->pop_radius:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    .line 81
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    .line 83
    sget p2, Lme/kareluo/ui/R$styleable;->PopLayout_bulgeSize:I

    .line 84
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lme/kareluo/ui/R$dimen;->bulge_size:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    .line 83
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    .line 85
    sget p2, Lme/kareluo/ui/R$styleable;->PopLayout_offsetSize:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lme/kareluo/ui/PopLayout;->mOffset:I

    .line 86
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 88
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_0

    .line 90
    invoke-virtual {p0, p3}, Lme/kareluo/ui/PopLayout;->setBackgroundColor(I)V

    .line 93
    :cond_0
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lme/kareluo/ui/PopLayout;->mPaint:Landroid/graphics/Paint;

    .line 94
    iget-object p1, p0, Lme/kareluo/ui/PopLayout;->mPaint:Landroid/graphics/Paint;

    sget-object p2, Lme/kareluo/ui/PopLayout;->MODE:Landroid/graphics/Xfermode;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 96
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lme/kareluo/ui/PopLayout;->mBulgePath:Landroid/graphics/Path;

    .line 97
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lme/kareluo/ui/PopLayout;->mPopMaskPath:Landroid/graphics/Path;

    .line 98
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lme/kareluo/ui/PopLayout;->mDestBulgePath:Landroid/graphics/Path;

    .line 99
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    .line 101
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->resetBulge()V

    .line 102
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->resetMask()V

    .line 103
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->onBulgeChange()V

    .line 104
    invoke-virtual {p0, p0}, Lme/kareluo/ui/PopLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

.method private onBulgeChange()V
    .locals 3

    .line 121
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 122
    invoke-virtual {p0, v0}, Lme/kareluo/ui/PopLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 123
    instance-of v1, v0, Lme/kareluo/ui/PopLayout$OnBulgeChangeCallback;

    if-eqz v1, :cond_0

    .line 124
    check-cast v0, Lme/kareluo/ui/PopLayout$OnBulgeChangeCallback;

    iget v1, p0, Lme/kareluo/ui/PopLayout;->mSiteMode:I

    iget v2, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    invoke-interface {v0, v1, v2}, Lme/kareluo/ui/PopLayout$OnBulgeChangeCallback;->onBulgeChanged(II)V

    :cond_0
    return-void
.end method

.method private resetBulge()V
    .locals 3

    .line 108
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mBulgePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 109
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mBulgePath:Landroid/graphics/Path;

    iget v1, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    shl-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 110
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mBulgePath:Landroid/graphics/Path;

    iget v1, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    int-to-float v2, v1

    int-to-float v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 111
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mBulgePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    return-void
.end method

.method private resetMask()V
    .locals 10

    .line 130
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mPopMaskPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 131
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->getMeasuredHeight()I

    move-result v1

    .line 132
    iget v2, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    if-le v0, v2, :cond_5

    if-gt v1, v2, :cond_0

    goto/16 :goto_0

    .line 133
    :cond_0
    iget v2, p0, Lme/kareluo/ui/PopLayout;->mOffset:I

    invoke-direct {p0, v2}, Lme/kareluo/ui/PopLayout;->reviseOffset(I)I

    move-result v2

    .line 134
    iget-object v3, p0, Lme/kareluo/ui/PopLayout;->mPopMaskPath:Landroid/graphics/Path;

    new-instance v4, Landroid/graphics/RectF;

    int-to-float v5, v0

    int-to-float v6, v1

    const/4 v7, 0x0

    invoke-direct {v4, v7, v7, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 135
    iget-object v3, p0, Lme/kareluo/ui/PopLayout;->mPopMaskPath:Landroid/graphics/Path;

    new-instance v4, Landroid/graphics/RectF;

    iget v5, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    int-to-float v6, v5

    int-to-float v8, v5

    sub-int v9, v0, v5

    int-to-float v9, v9

    sub-int v5, v1, v5

    int-to-float v5, v5

    invoke-direct {v4, v6, v8, v9, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v5, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    int-to-float v6, v5

    int-to-float v5, v5

    sget-object v8, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v4, v6, v5, v8}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 136
    iget-object v3, p0, Lme/kareluo/ui/PopLayout;->mPopMaskPath:Landroid/graphics/Path;

    sget-object v4, Landroid/graphics/Path$FillType;->INVERSE_EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v3, v4}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 138
    iget v3, p0, Lme/kareluo/ui/PopLayout;->mSiteMode:I

    if-eqz v3, :cond_4

    const/4 v4, 0x1

    if-eq v3, v4, :cond_3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2

    const/4 v0, 0x3

    if-eq v3, v0, :cond_1

    goto/16 :goto_0

    .line 157
    :cond_1
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    iget v3, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v0, v3, v7}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 158
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mBulgePath:Landroid/graphics/Path;

    iget-object v3, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    iget-object v4, p0, Lme/kareluo/ui/PopLayout;->mDestBulgePath:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 159
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mPopMaskPath:Landroid/graphics/Path;

    iget-object v3, p0, Lme/kareluo/ui/PopLayout;->mDestBulgePath:Landroid/graphics/Path;

    int-to-float v2, v2

    iget v4, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    sub-int/2addr v1, v4

    int-to-float v1, v1

    invoke-virtual {v0, v3, v2, v1}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;FF)V

    goto :goto_0

    .line 151
    :cond_2
    iget-object v1, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    const/high16 v3, -0x3d4c0000    # -90.0f

    iget v4, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4, v7}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 152
    iget-object v1, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    iget v3, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v1, v3, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 153
    iget-object v1, p0, Lme/kareluo/ui/PopLayout;->mBulgePath:Landroid/graphics/Path;

    iget-object v3, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    iget-object v4, p0, Lme/kareluo/ui/PopLayout;->mDestBulgePath:Landroid/graphics/Path;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 154
    iget-object v1, p0, Lme/kareluo/ui/PopLayout;->mPopMaskPath:Landroid/graphics/Path;

    iget-object v3, p0, Lme/kareluo/ui/PopLayout;->mDestBulgePath:Landroid/graphics/Path;

    iget v4, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    sub-int/2addr v0, v4

    int-to-float v0, v0

    int-to-float v2, v2

    invoke-virtual {v1, v3, v0, v2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;FF)V

    goto :goto_0

    .line 146
    :cond_3
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    const/high16 v1, 0x42b40000    # 90.0f

    iget v3, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    int-to-float v3, v3

    invoke-virtual {v0, v1, v3, v7}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 147
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mBulgePath:Landroid/graphics/Path;

    iget-object v1, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lme/kareluo/ui/PopLayout;->mDestBulgePath:Landroid/graphics/Path;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 148
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mPopMaskPath:Landroid/graphics/Path;

    iget-object v1, p0, Lme/kareluo/ui/PopLayout;->mDestBulgePath:Landroid/graphics/Path;

    int-to-float v2, v2

    invoke-virtual {v0, v1, v7, v2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;FF)V

    goto :goto_0

    .line 140
    :cond_4
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    const/high16 v1, 0x43340000    # 180.0f

    iget v3, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    int-to-float v3, v3

    invoke-virtual {v0, v1, v3, v7}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 141
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    iget v1, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v7, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 142
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mBulgePath:Landroid/graphics/Path;

    iget-object v1, p0, Lme/kareluo/ui/PopLayout;->mCornuteMatrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lme/kareluo/ui/PopLayout;->mDestBulgePath:Landroid/graphics/Path;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 143
    iget-object v0, p0, Lme/kareluo/ui/PopLayout;->mPopMaskPath:Landroid/graphics/Path;

    iget-object v1, p0, Lme/kareluo/ui/PopLayout;->mDestBulgePath:Landroid/graphics/Path;

    iget v3, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2, v7}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;FF)V

    :cond_5
    :goto_0
    return-void
.end method

.method private reviseOffset(I)I
    .locals 4

    .line 165
    iget v0, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    const/4 v1, 0x1

    shl-int/2addr v0, v1

    .line 166
    iget v2, p0, Lme/kareluo/ui/PopLayout;->mSiteMode:I

    if-eqz v2, :cond_1

    if-eq v2, v1, :cond_0

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    .line 173
    :cond_0
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->getHeight()I

    move-result v2

    goto :goto_0

    .line 169
    :cond_1
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->getWidth()I

    move-result v2

    .line 176
    :goto_0
    iget v3, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    add-int/2addr v3, v0

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-lez v2, :cond_2

    .line 178
    iget v3, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    sub-int v3, v2, v3

    sub-int/2addr v3, v0

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 179
    iget v3, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    add-int/2addr v3, v0

    if-le v3, p1, :cond_2

    shr-int/lit8 p1, v2, 0x1

    :cond_2
    return p1
.end method


# virtual methods
.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 116
    invoke-super {p0, p1, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 117
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->onBulgeChange()V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 238
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    int-to-float v4, v0

    .line 239
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v0

    int-to-float v5, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1f

    move-object v1, p1

    .line 238
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;I)I

    move-result v0

    .line 240
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    .line 241
    iget-object v1, p0, Lme/kareluo/ui/PopLayout;->mPopMaskPath:Landroid/graphics/Path;

    iget-object v2, p0, Lme/kareluo/ui/PopLayout;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 242
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public getBugleSize()I
    .locals 1

    .line 229
    iget v0, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    return v0
.end method

.method public getOffset()I
    .locals 1

    .line 221
    iget v0, p0, Lme/kareluo/ui/PopLayout;->mOffset:I

    return v0
.end method

.method public getRadiusSize()I
    .locals 1

    .line 225
    iget v0, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    return v0
.end method

.method public getSiteMode()I
    .locals 1

    .line 233
    iget v0, p0, Lme/kareluo/ui/PopLayout;->mSiteMode:I

    return v0
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 248
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->resetMask()V

    .line 249
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->postInvalidate()V

    return-void
.end method

.method public setBulgeSize(I)V
    .locals 1

    .line 203
    iget v0, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    if-eq v0, p1, :cond_0

    .line 204
    iput p1, p0, Lme/kareluo/ui/PopLayout;->mBulgeSize:I

    .line 205
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->resetBulge()V

    .line 206
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->resetMask()V

    .line 207
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public setOffset(I)V
    .locals 1

    .line 187
    iget v0, p0, Lme/kareluo/ui/PopLayout;->mOffset:I

    if-eq v0, p1, :cond_0

    .line 188
    iput p1, p0, Lme/kareluo/ui/PopLayout;->mOffset:I

    .line 189
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->resetMask()V

    .line 190
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public setRadiusSize(I)V
    .locals 1

    .line 195
    iget v0, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    if-eq v0, p1, :cond_0

    .line 196
    iput p1, p0, Lme/kareluo/ui/PopLayout;->mRadiusSize:I

    .line 197
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->resetMask()V

    .line 198
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public setSiteMode(I)V
    .locals 1

    .line 212
    iget v0, p0, Lme/kareluo/ui/PopLayout;->mSiteMode:I

    if-eq v0, p1, :cond_0

    .line 213
    iput p1, p0, Lme/kareluo/ui/PopLayout;->mSiteMode:I

    .line 214
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->onBulgeChange()V

    .line 215
    invoke-direct {p0}, Lme/kareluo/ui/PopLayout;->resetMask()V

    .line 216
    invoke-virtual {p0}, Lme/kareluo/ui/PopLayout;->postInvalidate()V

    :cond_0
    return-void
.end method
