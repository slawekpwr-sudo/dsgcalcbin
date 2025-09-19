.class public Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;
.super Landroid/support/v7/widget/AppCompatImageView;
.source "HelpDetailImageViewForLocal.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field private gestureDetector:Landroid/view/GestureDetector;

.field private isEnlarge:Z

.field private mAnimator:Landroid/animation/ValueAnimator;

.field private mCurrentX:I

.field private mCurrentY:I

.field private mInitScale:F

.field private mIsOneLoad:Z

.field private mMaxScale:F

.field private mMidScale:F

.field private mScaleGestureDetector:Landroid/view/ScaleGestureDetector;

.field private mScaleMatrix:Landroid/graphics/Matrix;

.field private onClickListener:Landroid/view/View$OnClickListener;

.field private scroller:Landroid/widget/OverScroller;

.field private translationAnimation:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    .line 19
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mIsOneLoad:Z

    const/4 p2, 0x0

    .line 36
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->isEnlarge:Z

    .line 58
    sget-object p2, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 60
    new-instance p2, Landroid/widget/OverScroller;

    invoke-direct {p2, p1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->scroller:Landroid/widget/OverScroller;

    .line 61
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    .line 63
    new-instance p2, Landroid/view/ScaleGestureDetector;

    new-instance p3, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$1;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$1;-><init>(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)V

    invoke-direct {p2, p1, p3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleGestureDetector:Landroid/view/ScaleGestureDetector;

    .line 77
    new-instance p2, Landroid/view/GestureDetector;

    new-instance p3, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;-><init>(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)V

    invoke-direct {p2, p1, p3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p2, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->gestureDetector:Landroid/view/GestureDetector;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;FF)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->onTranslationImage(FF)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;FF)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->onDoubleDrowScale(FF)V

    return-void
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->removeBorderAndTranslationCenter()V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)I
    .locals 0

    .line 17
    iget p0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mCurrentX:I

    return p0
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;I)I
    .locals 0

    .line 17
    iput p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mCurrentX:I

    return p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)I
    .locals 0

    .line 17
    iget p0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mCurrentY:I

    return p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;I)I
    .locals 0

    .line 17
    iput p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mCurrentY:I

    return p1
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/graphics/RectF;
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getMatrixRectF()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/widget/OverScroller;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->scroller:Landroid/widget/OverScroller;

    return-object p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->translationAnimation:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$602(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->translationAnimation:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->onClickListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)F
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getScale()F

    move-result p0

    return p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/graphics/Matrix;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method private getDoubleDrowScale()F
    .locals 3

    .line 390
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getScale()F

    move-result v0

    .line 392
    iget v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mInitScale:F

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3d4ccccd    # 0.05f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    .line 393
    iget v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mInitScale:F

    .line 394
    :cond_0
    iget v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mMidScale:F

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    .line 395
    iget v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mMidScale:F

    .line 396
    :cond_1
    iget v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mMaxScale:F

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_2

    .line 397
    iget v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mMaxScale:F

    .line 399
    :cond_2
    iget v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mMidScale:F

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_4

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    .line 402
    :goto_0
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->isEnlarge:Z

    goto :goto_1

    .line 406
    :cond_4
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->isEnlarge:Z

    if-eqz v0, :cond_5

    .line 408
    iget v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mMaxScale:F

    goto :goto_1

    .line 411
    :cond_5
    iget v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mInitScale:F

    :goto_1
    return v1
.end method

.method private getMatrixRectF()Landroid/graphics/RectF;
    .locals 4

    .line 421
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 425
    :cond_0
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v3, 0x0

    invoke-direct {v1, v3, v3, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 426
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    .line 427
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    return-object v1
.end method

.method private getScale()F
    .locals 2

    const/16 v0, 0x9

    new-array v0, v0, [F

    .line 440
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v1, 0x0

    .line 441
    aget v0, v0, v1

    return v0
.end method

.method private onDoubleDrowScale(FF)V
    .locals 1

    .line 351
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 354
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getDoubleDrowScale()F

    move-result v0

    .line 356
    invoke-direct {p0, v0, p1, p2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->scaleAnimation(FFF)V

    return-void
.end method

.method private onTranslationImage(FF)V
    .locals 4

    .line 261
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 264
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getMatrixRectF()Landroid/graphics/RectF;

    move-result-object v0

    .line 267
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1

    const/4 p1, 0x0

    .line 270
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    const/4 p2, 0x0

    :cond_2
    cmpl-float v0, p1, v3

    if-nez v0, :cond_3

    cmpl-float v0, p2, v3

    if-nez v0, :cond_3

    return-void

    .line 277
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 278
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 280
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->removeBorderAndTranslationCenter()V

    return-void
.end method

.method private removeBorderAndTranslationCenter()V
    .locals 12

    .line 285
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getMatrixRectF()Landroid/graphics/RectF;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 289
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getWidth()I

    move-result v1

    .line 290
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getHeight()I

    move-result v2

    .line 291
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    .line 292
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v4

    .line 293
    iget v5, v0, Landroid/graphics/RectF;->left:F

    .line 294
    iget v6, v0, Landroid/graphics/RectF;->right:F

    .line 295
    iget v7, v0, Landroid/graphics/RectF;->top:F

    .line 296
    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    const/4 v8, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v11, v5, v8

    if-lez v11, :cond_2

    int-to-float v1, v1

    cmpl-float v6, v3, v1

    if-lez v6, :cond_1

    neg-float v1, v5

    goto :goto_0

    :cond_1
    mul-float v1, v1, v10

    div-float/2addr v1, v9

    mul-float v3, v3, v10

    div-float/2addr v3, v9

    add-float/2addr v3, v5

    sub-float/2addr v1, v3

    goto :goto_0

    :cond_2
    int-to-float v1, v1

    cmpg-float v11, v6, v1

    if-gez v11, :cond_3

    cmpl-float v11, v3, v1

    if-lez v11, :cond_1

    sub-float/2addr v1, v6

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    cmpl-float v3, v7, v8

    if-lez v3, :cond_5

    int-to-float v0, v2

    cmpl-float v2, v4, v0

    if-lez v2, :cond_4

    neg-float v8, v7

    goto :goto_1

    :cond_4
    mul-float v0, v0, v10

    div-float/2addr v0, v9

    mul-float v4, v4, v10

    div-float/2addr v4, v9

    add-float/2addr v7, v4

    sub-float v8, v0, v7

    goto :goto_1

    :cond_5
    int-to-float v2, v2

    cmpg-float v3, v0, v2

    if-gez v3, :cond_7

    cmpl-float v3, v4, v2

    if-lez v3, :cond_6

    sub-float v8, v2, v0

    goto :goto_1

    :cond_6
    mul-float v2, v2, v10

    div-float/2addr v2, v9

    mul-float v4, v4, v10

    div-float/2addr v4, v9

    add-float/2addr v7, v4

    sub-float v8, v2, v7

    .line 339
    :cond_7
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 340
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->setImageMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method

.method private scaleAnimation(FFF)V
    .locals 3

    .line 367
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    .line 369
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getScale()F

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x1

    aput p1, v0, v1

    invoke-static {v0}, Landroid/animation/ObjectAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mAnimator:Landroid/animation/ValueAnimator;

    .line 370
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 371
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 372
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;

    invoke-direct {v0, p0, p2, p3}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$3;-><init>(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;FF)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 382
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method public canScrollHorizontally(I)Z
    .locals 3

    .line 453
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getMatrixRectF()Landroid/graphics/RectF;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 454
    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    if-lez p1, :cond_2

    .line 458
    iget p1, v0, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getWidth()I

    move-result v0

    add-int/2addr v0, v2

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 460
    :cond_2
    iget p1, v0, Landroid/graphics/RectF;->left:F

    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    :goto_0
    return v1
.end method

.method public canScrollVertically(I)Z
    .locals 3

    .line 473
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getMatrixRectF()Landroid/graphics/RectF;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 474
    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    if-lez p1, :cond_2

    .line 478
    iget p1, v0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getHeight()I

    move-result v0

    add-int/2addr v0, v2

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 480
    :cond_2
    iget p1, v0, Landroid/graphics/RectF;->top:F

    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    :goto_0
    return v1
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 166
    invoke-super {p0}, Landroid/support/v7/widget/AppCompatImageView;->onAttachedToWindow()V

    .line 167
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 172
    invoke-super {p0}, Landroid/support/v7/widget/AppCompatImageView;->onDetachedFromWindow()V

    .line 173
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public onGlobalLayout()V
    .locals 8

    .line 181
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mIsOneLoad:Z

    if-eqz v0, :cond_6

    .line 184
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getWidth()I

    move-result v0

    .line 185
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getHeight()I

    move-result v1

    .line 188
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 192
    :cond_0
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    .line 193
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    if-le v3, v0, :cond_1

    if-gt v2, v1, :cond_1

    int-to-float v5, v0

    mul-float v5, v5, v4

    int-to-float v6, v3

    div-float/2addr v5, v6

    goto :goto_0

    :cond_1
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_0
    if-gt v3, v0, :cond_2

    if-le v2, v1, :cond_2

    int-to-float v5, v1

    mul-float v5, v5, v4

    int-to-float v6, v2

    div-float/2addr v5, v6

    :cond_2
    if-gt v3, v0, :cond_3

    if-le v2, v1, :cond_4

    :cond_3
    if-lt v3, v0, :cond_5

    if-lt v2, v1, :cond_5

    :cond_4
    int-to-float v5, v0

    mul-float v5, v5, v4

    int-to-float v6, v3

    div-float/2addr v5, v6

    int-to-float v6, v1

    mul-float v6, v6, v4

    int-to-float v7, v2

    div-float/2addr v6, v7

    .line 203
    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 207
    :cond_5
    iput v5, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mInitScale:F

    .line 209
    iget v5, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mInitScale:F

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v7, v5, v6

    iput v7, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mMidScale:F

    const/high16 v7, 0x40800000    # 4.0f

    mul-float v5, v5, v7

    .line 211
    iput v5, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mMaxScale:F

    int-to-float v0, v0

    mul-float v0, v0, v4

    div-float/2addr v0, v6

    .line 214
    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    sub-float v3, v0, v3

    int-to-float v1, v1

    mul-float v1, v1, v4

    div-float/2addr v1, v6

    .line 215
    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float v2, v1, v2

    .line 217
    iget-object v4, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 218
    iget-object v2, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    iget v3, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mInitScale:F

    invoke-virtual {v2, v3, v3, v0, v1}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 219
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->setImageMatrix(Landroid/graphics/Matrix;)V

    const/4 v0, 0x0

    .line 220
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mIsOneLoad:Z

    :cond_6
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 226
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleGestureDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->gestureDetector:Landroid/view/GestureDetector;

    .line 227
    invoke-virtual {v1, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    or-int/2addr p1, v0

    return p1
.end method

.method public scale(Landroid/view/ScaleGestureDetector;)V
    .locals 3

    .line 233
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 237
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getScale()F

    .line 239
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v0

    .line 241
    iget-object v1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    invoke-virtual {v1, v0, v0, v2, p1}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 242
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mScaleMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 243
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->removeBorderAndTranslationCenter()V

    return-void
.end method

.method public scaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 2

    .line 249
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getScale()F

    move-result v0

    .line 250
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float p1, p1, v0

    .line 251
    iget v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mInitScale:F

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    .line 252
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-direct {p0, v0, p1, v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->scaleAnimation(FFF)V

    goto :goto_0

    .line 253
    :cond_0
    iget v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->mMaxScale:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    .line 254
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-direct {p0, v0, p1, v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->scaleAnimation(FFF)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->onClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method
