.class public Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;
.super Landroid/view/View;
.source "SegmentControlView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;,
        Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;
    }
.end annotation


# static fields
.field private static final COLOR_PRIMARY_NORMAL:I = -0x1

.field private static final COLOR_PRIMARY_SELECTED:I = -0xd35661

.field private static final DEFAULT_COLOR_BACKGROUND_NORMAL:I = -0x1

.field private static final DEFAULT_COLOR_BACKGROUND_SELECTED:I = -0xd35661

.field private static final DEFAULT_COLOR_FRAME:I = -0xd35661

.field private static final DEFAULT_COLOR_TEXT_NORMAL:I = -0xd35661

.field private static final DEFAULT_COLOR_TEXT_SELECTED:I = -0x1

.field private static final DEFAULT_FRAME_CORNER_RADIUS_PX:I = 0x0

.field private static final DEFAULT_FRAME_WIDTH_PX:I = 0x2

.field private static final DEFAULT_IS_GRADIENT:Z = false

.field private static final DEFAULT_SEGMENT_PADDING_HORIZONTAL:I = 0x10

.field private static final DEFAULT_SEGMENT_PADDING_VERTICAL:I = 0xc

.field private static final DEFAULT_SELECTED_INDEX:I = 0x0

.field private static final DEFAULT_TEXT_SIZE_SP:I = 0x10

.field private static final TOUCHED_BACKGROUND_DARK_COEFFICIENT:F = 0.95f


# instance fields
.field private curTouchedIndex:I

.field private mColorBackgroundNormal:I

.field private mColorBackgroundSelected:I

.field private mColorFrame:I

.field private mColorTextNormal:I

.field private mColorTextSelected:I

.field private mFrameCornerRadius:I

.field private mFrameWidth:I

.field private mIsGradient:Z

.field private mOnSegmentChangedListener:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;

.field private mSegmentPaddingHorizontal:I

.field private mSegmentPaddingVertical:I

.field private mSelectedIndex:I

.field private mTextSize:I

.field private mTexts:[Ljava/lang/String;

.field private paintBackground:Landroid/graphics/Paint;

.field private paintFrame:Landroid/graphics/Paint;

.field private paintText:Landroid/graphics/Paint;

.field private pathFrame:Landroid/graphics/Path;

.field private preTouchedIndex:I

.field private rectF:Landroid/graphics/RectF;

.field private rectFArc:Landroid/graphics/RectF;

.field private textCenterYOffset:F

.field private unitWidth:F

.field private viewPager:Landroid/support/v4/view/ViewPager;

.field private viewPagerPosition:I

.field private viewPagerPositionOffset:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 93
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 57
    iput-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    const p1, -0xd35661

    .line 59
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundSelected:I

    const/4 v0, -0x1

    .line 60
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundNormal:I

    .line 61
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextSelected:I

    .line 62
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextNormal:I

    .line 63
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorFrame:I

    const/4 p1, 0x2

    .line 64
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameWidth:I

    const/4 p1, 0x0

    .line 65
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    .line 67
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTextSize:I

    .line 68
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    const/16 v1, 0x10

    .line 71
    iput v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSegmentPaddingHorizontal:I

    const/16 v1, 0xc

    .line 72
    iput v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSegmentPaddingVertical:I

    .line 74
    iput-boolean p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    const/4 p1, 0x0

    .line 77
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    .line 87
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->preTouchedIndex:I

    .line 88
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    .line 587
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPosition:I

    .line 588
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPositionOffset:F

    .line 94
    invoke-direct {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 97
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    const v0, -0xd35661

    .line 59
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundSelected:I

    const/4 v1, -0x1

    .line 60
    iput v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundNormal:I

    .line 61
    iput v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextSelected:I

    .line 62
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextNormal:I

    .line 63
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorFrame:I

    const/4 v0, 0x2

    .line 64
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameWidth:I

    const/4 v0, 0x0

    .line 65
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    .line 67
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTextSize:I

    .line 68
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    const/16 v2, 0x10

    .line 71
    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSegmentPaddingHorizontal:I

    const/16 v2, 0xc

    .line 72
    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSegmentPaddingVertical:I

    .line 74
    iput-boolean v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    const/4 v0, 0x0

    .line 77
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    .line 87
    iput v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->preTouchedIndex:I

    .line 88
    iput v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    .line 587
    iput v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPosition:I

    .line 588
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPositionOffset:F

    .line 98
    invoke-direct {p0, p1, p2}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->initAttr(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 99
    invoke-direct {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 102
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 57
    iput-object p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    const p3, -0xd35661

    .line 59
    iput p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundSelected:I

    const/4 v0, -0x1

    .line 60
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundNormal:I

    .line 61
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextSelected:I

    .line 62
    iput p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextNormal:I

    .line 63
    iput p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorFrame:I

    const/4 p3, 0x2

    .line 64
    iput p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameWidth:I

    const/4 p3, 0x0

    .line 65
    iput p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    .line 67
    iput p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTextSize:I

    .line 68
    iput p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    const/16 v1, 0x10

    .line 71
    iput v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSegmentPaddingHorizontal:I

    const/16 v1, 0xc

    .line 72
    iput v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSegmentPaddingVertical:I

    .line 74
    iput-boolean p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    const/4 p3, 0x0

    .line 77
    iput p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    .line 87
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->preTouchedIndex:I

    .line 88
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    .line 587
    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPosition:I

    .line 588
    iput p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPositionOffset:F

    .line 103
    invoke-direct {p0, p1, p2}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->initAttr(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 104
    invoke-direct {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->init()V

    return-void
.end method

.method static synthetic access$100(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    return p0
.end method

.method static synthetic access$202(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    return p1
.end method

.method static synthetic access$302(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPosition:I

    return p1
.end method

.method static synthetic access$402(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;F)F
    .locals 0

    .line 30
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPositionOffset:F

    return p1
.end method

.method private assertTextsValid([Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 373
    array-length p1, p1

    const/4 v0, 0x2

    if-lt p1, v0, :cond_0

    return-void

    .line 374
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "SegmentControlView\'s content text array\'length should larger than 1"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private checkIfEqual([Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x1

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_6

    if-nez p2, :cond_1

    return v1

    .line 416
    :cond_1
    array-length v2, p1

    array-length v3, p2

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    const/4 v2, 0x0

    .line 419
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_5

    .line 420
    aget-object v3, p1, v2

    if-nez v3, :cond_3

    aget-object v3, p2, v2

    if-nez v3, :cond_3

    goto :goto_1

    .line 423
    :cond_3
    aget-object v3, p1, v2

    if-eqz v3, :cond_4

    aget-object v3, p1, v2

    aget-object v4, p2, v2

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return v1

    :cond_5
    return v0

    :cond_6
    return v1
.end method

.method private checkViewPagerOnPageChangeListener(Landroid/support/v4/view/ViewPager;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 382
    :cond_0
    :try_start_0
    const-class v1, Landroid/support/v4/view/ViewPager;

    const-string v2, "mOnPageChangeListener"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v2, 0x1

    .line 384
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 385
    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 386
    instance-of p1, p1, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_2

    return v2

    :catch_0
    :cond_2
    return v0
.end method

.method private convertCharSequenceToString([Ljava/lang/CharSequence;)[Ljava/lang/String;
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 365
    :cond_0
    array-length v0, p1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 366
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 367
    aget-object v2, p1, v1

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private drawBackgroundAndFrameAndText(Landroid/graphics/Canvas;)V
    .locals 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 514
    :goto_0
    iget-object v3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_a

    .line 515
    iget-object v3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    int-to-float v5, v0

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    .line 516
    iget-object v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    const/4 v4, 0x0

    const/high16 v6, 0x42b40000    # 90.0f

    if-nez v0, :cond_0

    .line 518
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    iget v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    invoke-virtual {v5, v7, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 519
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectFArc:Landroid/graphics/RectF;

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    invoke-virtual {v5, v7, v8}, Landroid/graphics/RectF;->offsetTo(FF)V

    .line 520
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectFArc:Landroid/graphics/RectF;

    const/high16 v8, 0x43340000    # 180.0f

    invoke-virtual {v5, v7, v8, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V

    .line 521
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    add-float/2addr v7, v8

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    invoke-virtual {v5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 522
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    add-float/2addr v7, v8

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 523
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    int-to-float v8, v8

    add-float/2addr v7, v8

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 524
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectFArc:Landroid/graphics/RectF;

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    iget v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    mul-int/lit8 v9, v9, 0x2

    int-to-float v9, v9

    sub-float/2addr v8, v9

    invoke-virtual {v5, v7, v8}, Landroid/graphics/RectF;->offsetTo(FF)V

    .line 525
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectFArc:Landroid/graphics/RectF;

    invoke-virtual {v5, v7, v6, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V

    goto/16 :goto_1

    .line 526
    :cond_0
    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    array-length v7, v7

    add-int/lit8 v7, v7, -0x1

    if-ne v0, v7, :cond_1

    .line 527
    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    iget v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    mul-float v9, v9, v5

    add-float/2addr v8, v9

    iget-object v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->top:F

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 528
    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    iget v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    int-to-float v9, v9

    sub-float/2addr v8, v9

    iget-object v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->top:F

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 529
    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectFArc:Landroid/graphics/RectF;

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    iget v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    mul-int/lit8 v9, v9, 0x2

    int-to-float v9, v9

    sub-float/2addr v8, v9

    iget-object v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->top:F

    invoke-virtual {v7, v8, v9}, Landroid/graphics/RectF;->offsetTo(FF)V

    .line 530
    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectFArc:Landroid/graphics/RectF;

    const/high16 v9, 0x43870000    # 270.0f

    invoke-virtual {v7, v8, v9, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V

    .line 531
    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    iget-object v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    iget v10, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    int-to-float v10, v10

    sub-float/2addr v9, v10

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 532
    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectFArc:Landroid/graphics/RectF;

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    iget v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    mul-int/lit8 v9, v9, 0x2

    int-to-float v9, v9

    sub-float/2addr v8, v9

    iget-object v9, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    iget v10, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    mul-int/lit8 v10, v10, 0x2

    int-to-float v10, v10

    sub-float/2addr v9, v10

    invoke-virtual {v7, v8, v9}, Landroid/graphics/RectF;->offsetTo(FF)V

    .line 533
    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectFArc:Landroid/graphics/RectF;

    invoke-virtual {v7, v8, v4, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V

    .line 534
    iget-object v6, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget v8, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    mul-float v5, v5, v8

    add-float/2addr v7, v5

    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v6, v7, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_1

    .line 536
    :cond_1
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v6, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    invoke-virtual {v5, v3, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 537
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget v6, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    add-float/2addr v6, v3

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 538
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget v6, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    add-float/2addr v6, v3

    iget-object v7, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 539
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v6, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v5, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 541
    :goto_1
    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 543
    iget-boolean v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    if-nez v5, :cond_3

    .line 544
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    if-ne v0, v1, :cond_2

    .line 545
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundSelected:I

    .line 546
    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextSelected:I

    goto :goto_2

    .line 548
    :cond_2
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundNormal:I

    .line 549
    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextNormal:I

    .line 552
    :cond_3
    :goto_2
    iget-boolean v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    if-eqz v5, :cond_8

    .line 553
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPositionOffset:F

    cmpl-float v2, v1, v4

    if-eqz v2, :cond_6

    .line 554
    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPosition:I

    if-ne v0, v2, :cond_4

    .line 555
    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundSelected:I

    iget v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundNormal:I

    invoke-direct {p0, v1, v2, v4}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getEvaluateColor(FII)I

    move-result v1

    .line 556
    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPositionOffset:F

    iget v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextSelected:I

    iget v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextNormal:I

    invoke-direct {p0, v2, v4, v5}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getEvaluateColor(FII)I

    move-result v2

    goto :goto_3

    :cond_4
    add-int/lit8 v2, v2, 0x1

    if-ne v0, v2, :cond_5

    .line 558
    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundNormal:I

    iget v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundSelected:I

    invoke-direct {p0, v1, v2, v4}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getEvaluateColor(FII)I

    move-result v1

    .line 559
    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPagerPositionOffset:F

    iget v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextNormal:I

    iget v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextSelected:I

    invoke-direct {p0, v2, v4, v5}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getEvaluateColor(FII)I

    move-result v2

    goto :goto_3

    .line 561
    :cond_5
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundNormal:I

    .line 562
    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextNormal:I

    goto :goto_3

    .line 565
    :cond_6
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    if-ne v0, v1, :cond_7

    .line 566
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundSelected:I

    .line 567
    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextSelected:I

    goto :goto_3

    .line 569
    :cond_7
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundNormal:I

    .line 570
    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextNormal:I

    .line 574
    :cond_8
    :goto_3
    iget-object v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintBackground:Landroid/graphics/Paint;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 576
    iget v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    if-ne v4, v0, :cond_9

    .line 577
    iget-object v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintBackground:Landroid/graphics/Paint;

    const v5, 0x3f733333    # 0.95f

    invoke-direct {p0, v1, v5}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getDarkColor(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 579
    :cond_9
    iget-object v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintBackground:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 580
    iget-object v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintFrame:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 582
    iget-object v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 583
    iget-object v4, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    aget-object v4, v4, v0

    iget v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v3, v5

    iget-object v5, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    iget v6, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->textCenterYOffset:F

    add-float/2addr v5, v6

    iget-object v6, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v3, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_a
    return-void
.end method

.method private getDarkColor(IF)I
    .locals 3

    const/high16 v0, -0x1000000

    and-int/2addr v0, p1

    ushr-int/lit8 v0, v0, 0x18

    const/high16 v1, 0xff0000

    and-int/2addr v1, p1

    ushr-int/lit8 v1, v1, 0x10

    const v2, 0xff00

    and-int/2addr v2, p1

    ushr-int/lit8 v2, v2, 0x8

    and-int/lit16 p1, p1, 0xff

    ushr-int/lit8 p1, p1, 0x0

    int-to-float v1, v1

    mul-float v1, v1, p2

    float-to-int v1, v1

    int-to-float v2, v2

    mul-float v2, v2, p2

    float-to-int v2, v2

    int-to-float p1, p1

    mul-float p1, p1, p2

    float-to-int p1, p1

    shl-int/lit8 p2, v0, 0x18

    shl-int/lit8 v0, v1, 0x10

    or-int/2addr p2, v0

    shl-int/lit8 v0, v2, 0x8

    or-int/2addr p2, v0

    or-int/2addr p1, p2

    return p1
.end method

.method private getEvaluateColor(FII)I
    .locals 7

    const/high16 v0, -0x1000000

    and-int v1, p2, v0

    ushr-int/lit8 v1, v1, 0x18

    const/high16 v2, 0xff0000

    and-int v3, p2, v2

    ushr-int/lit8 v3, v3, 0x10

    const v4, 0xff00

    and-int v5, p2, v4

    ushr-int/lit8 v5, v5, 0x8

    and-int/lit16 p2, p2, 0xff

    ushr-int/lit8 p2, p2, 0x0

    and-int/2addr v0, p3

    ushr-int/lit8 v0, v0, 0x18

    and-int/2addr v2, p3

    ushr-int/lit8 v2, v2, 0x10

    and-int/2addr v4, p3

    ushr-int/lit8 v4, v4, 0x8

    and-int/lit16 p3, p3, 0xff

    ushr-int/lit8 p3, p3, 0x0

    int-to-float v6, v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float v0, v0, p1

    add-float/2addr v6, v0

    float-to-int v0, v6

    int-to-float v1, v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    float-to-int v1, v1

    int-to-float v2, v5

    sub-int/2addr v4, v5

    int-to-float v3, v4

    mul-float v3, v3, p1

    add-float/2addr v2, v3

    float-to-int v2, v2

    int-to-float v3, p2

    sub-int/2addr p3, p2

    int-to-float p2, p3

    mul-float p2, p2, p1

    add-float/2addr v3, p2

    float-to-int p1, v3

    shl-int/lit8 p2, v0, 0x18

    shl-int/lit8 p3, v1, 0x10

    or-int/2addr p2, p3

    shl-int/lit8 p3, v2, 0x8

    or-int/2addr p2, p3

    or-int/2addr p1, p2

    return p1
.end method

.method private getMaxHeightOfTextArray([Ljava/lang/String;Landroid/graphics/Paint;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 502
    :cond_0
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v0, v1, :cond_2

    aget-object v3, p1, v0

    if-eqz v3, :cond_1

    .line 504
    invoke-direct {p0, v3, p2}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getTextHeight(Ljava/lang/String;Landroid/graphics/Paint;)I

    move-result v3

    .line 505
    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private getMaxWidthOfTextArray([Ljava/lang/String;Landroid/graphics/Paint;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 488
    :cond_0
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v0, v1, :cond_2

    aget-object v3, p1, v0

    if-eqz v3, :cond_1

    .line 490
    invoke-direct {p0, v3, p2}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getTextWidth(Ljava/lang/String;Landroid/graphics/Paint;)I

    move-result v3

    .line 491
    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private getTextCenterYOffset(Landroid/graphics/Paint$FontMetrics;)F
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 360
    :cond_0
    iget v0, p1, Landroid/graphics/Paint$FontMetrics;->top:F

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->bottom:F

    add-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    return p1
.end method

.method private getTextHeight(Ljava/lang/String;Landroid/graphics/Paint;)I
    .locals 3

    .line 667
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 668
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    const/4 v1, 0x0

    .line 669
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2, p1, v1, v2, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 670
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method private getTextWidth(Ljava/lang/String;Landroid/graphics/Paint;)I
    .locals 1

    .line 660
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 661
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method private getTouchedIndex(FF)I
    .locals 4

    .line 397
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p2

    const/4 v0, -0x1

    if-nez p2, :cond_0

    return v0

    :cond_0
    const/4 p2, 0x0

    .line 400
    :goto_0
    iget-object v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    array-length v1, v1

    if-ge p2, v1, :cond_2

    .line 401
    iget-object v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    int-to-float v2, p2

    iget v3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    mul-float v2, v2, v3

    add-float/2addr v1, v2

    cmpg-float v1, v1, p1

    if-gtz v1, :cond_1

    iget-object v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    add-int/lit8 v2, p2, 0x1

    int-to-float v2, v2

    iget v3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    mul-float v2, v2, v3

    add-float/2addr v1, v2

    cmpg-float v1, p1, v1

    if-gez v1, :cond_1

    return p2

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private init()V
    .locals 3

    .line 149
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    .line 150
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectFArc:Landroid/graphics/RectF;

    .line 151
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->pathFrame:Landroid/graphics/Path;

    .line 153
    iget v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTextSize:I

    if-nez v0, :cond_0

    .line 154
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v0, v1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->sp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTextSize:I

    .line 156
    :cond_0
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    .line 157
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 158
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 159
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTextSize:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 161
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintBackground:Landroid/graphics/Paint;

    .line 162
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintBackground:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 163
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintBackground:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 165
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintFrame:Landroid/graphics/Paint;

    .line 166
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintFrame:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 167
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintFrame:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 168
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintFrame:Landroid/graphics/Paint;

    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameWidth:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 169
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintFrame:Landroid/graphics/Paint;

    iget v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorFrame:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 171
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getTextCenterYOffset(Landroid/graphics/Paint$FontMetrics;)F

    move-result v0

    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->textCenterYOffset:F

    .line 172
    invoke-virtual {p0, v1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setClickable(Z)V

    return-void
.end method

.method private initAttr(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    if-nez p2, :cond_0

    return-void

    .line 112
    :cond_0
    sget-object v0, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 114
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_e

    .line 116
    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v2

    .line 117
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_BackgroundSelectedColor:I

    const v4, -0xd35661

    if-ne v2, v3, :cond_1

    .line 118
    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundSelected:I

    goto/16 :goto_1

    .line 119
    :cond_1
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_BackgroundNormalColor:I

    const/4 v5, -0x1

    if-ne v2, v3, :cond_2

    .line 120
    invoke-virtual {p1, v2, v5}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundNormal:I

    goto/16 :goto_1

    .line 121
    :cond_2
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_TextSelectedColor:I

    if-ne v2, v3, :cond_3

    .line 122
    invoke-virtual {p1, v2, v5}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextSelected:I

    goto/16 :goto_1

    .line 123
    :cond_3
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_TextNormalColor:I

    if-ne v2, v3, :cond_4

    .line 124
    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextNormal:I

    goto/16 :goto_1

    .line 125
    :cond_4
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_FrameColor:I

    if-ne v2, v3, :cond_5

    .line 126
    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorFrame:I

    goto/16 :goto_1

    .line 127
    :cond_5
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_TextSize:I

    if-ne v2, v3, :cond_6

    .line 128
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v3, v4}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->sp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTextSize:I

    goto :goto_1

    .line 129
    :cond_6
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_TextArray:I

    if-ne v2, v3, :cond_7

    .line 130
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object v2

    invoke-direct {p0, v2}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->convertCharSequenceToString([Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    goto :goto_1

    .line 131
    :cond_7
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_FrameWidth:I

    if-ne v2, v3, :cond_8

    const/4 v3, 0x2

    .line 132
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameWidth:I

    goto :goto_1

    .line 133
    :cond_8
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_FrameCornerRadius:I

    if-ne v2, v3, :cond_9

    .line 134
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    goto :goto_1

    .line 135
    :cond_9
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_SelectedIndex:I

    if-ne v2, v3, :cond_a

    .line 136
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    goto :goto_1

    .line 137
    :cond_a
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_SegmentPaddingHorizontal:I

    if-ne v2, v3, :cond_b

    const/16 v3, 0x10

    .line 138
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSegmentPaddingHorizontal:I

    goto :goto_1

    .line 139
    :cond_b
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_SegmentPaddingVertical:I

    if-ne v2, v3, :cond_c

    const/16 v3, 0xc

    .line 140
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSegmentPaddingVertical:I

    goto :goto_1

    .line 141
    :cond_c
    sget v3, Lcn/carbs/android/segmentcontrolview/library/R$styleable;->SegmentControlView_scv_Gradient:I

    if-ne v2, v3, :cond_d

    .line 142
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    iput-boolean v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    :cond_d
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 145
    :cond_e
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private isStringArrayEmpty([Ljava/lang/String;)Z
    .locals 0

    if-eqz p1, :cond_1

    .line 651
    array-length p1, p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private measureHeight(ILandroid/graphics/Paint;)I
    .locals 3

    .line 460
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 461
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 467
    :cond_0
    iget-object v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    invoke-direct {p0, v1, p2}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getMaxHeightOfTextArray([Ljava/lang/String;Landroid/graphics/Paint;)I

    move-result p2

    .line 469
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSegmentPaddingVertical:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr p2, v1

    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameWidth:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr p2, v1

    .line 471
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    mul-int/lit8 v2, v1, 0x2

    if-ge p2, v2, :cond_1

    mul-int/lit8 p2, v1, 0x2

    .line 475
    :cond_1
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getPaddingBottom()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr p2, v1

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_2

    .line 477
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_2
    move p1, p2

    :goto_0
    return p1
.end method

.method private measureWidth(ILandroid/graphics/Paint;)I
    .locals 3

    .line 436
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 437
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 443
    :cond_0
    iget-object v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    invoke-direct {p0, v1, p2}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getMaxWidthOfTextArray([Ljava/lang/String;Landroid/graphics/Paint;)I

    move-result p2

    .line 444
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSegmentPaddingHorizontal:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr p2, v1

    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameWidth:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr p2, v1

    iget-object v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    array-length v1, v1

    mul-int p2, p2, v1

    .line 446
    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    mul-int/lit8 v2, v1, 0x2

    if-ge p2, v2, :cond_1

    mul-int/lit8 p2, v1, 0x2

    .line 450
    :cond_1
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getPaddingRight()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr p2, v1

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_2

    .line 452
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_2
    move p1, p2

    :goto_0
    return p1
.end method

.method private static sp2px(Landroid/content/Context;F)I
    .locals 0

    .line 655
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 316
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 317
    :cond_0
    array-length v0, v0

    return v0
.end method

.method public getGradient()Z
    .locals 1

    .line 342
    iget-boolean v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    return v0
.end method

.method public getSelectedIndex()I
    .locals 1

    .line 261
    iget v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 205
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 206
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    invoke-direct {p0, v0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->isStringArrayEmpty([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 207
    invoke-direct {p0, p1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->drawBackgroundAndFrameAndText(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 177
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 178
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->measureWidth(ILandroid/graphics/Paint;)I

    move-result p1

    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    .line 179
    invoke-direct {p0, p2, v0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->measureHeight(ILandroid/graphics/Paint;)I

    move-result p2

    .line 178
    invoke-virtual {p0, p1, p2}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 184
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 186
    iget-object p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getPaddingLeft()I

    move-result p4

    int-to-float p4, p4

    iput p4, p3, Landroid/graphics/RectF;->left:F

    .line 187
    iget-object p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getPaddingTop()I

    move-result p4

    int-to-float p4, p4

    iput p4, p3, Landroid/graphics/RectF;->top:F

    .line 188
    iget-object p3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getPaddingRight()I

    move-result p4

    sub-int/2addr p1, p4

    int-to-float p1, p1

    iput p1, p3, Landroid/graphics/RectF;->right:F

    .line 189
    iget-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getPaddingBottom()I

    move-result p3

    sub-int/2addr p2, p3

    int-to-float p2, p2

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    .line 190
    iget p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameWidth:I

    div-int/lit8 p1, p1, 0x2

    int-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-float p1, p1

    .line 191
    iget-object p2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    invoke-virtual {p2, p1, p1}, Landroid/graphics/RectF;->inset(FF)V

    .line 193
    iget-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    if-eqz p1, :cond_0

    array-length p1, p1

    if-lez p1, :cond_0

    .line 194
    iget-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iget-object p2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    array-length p2, p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    .line 197
    :cond_0
    iget-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectFArc:Landroid/graphics/RectF;

    const/4 p2, 0x0

    iput p2, p1, Landroid/graphics/RectF;->left:F

    .line 198
    iput p2, p1, Landroid/graphics/RectF;->top:F

    .line 199
    iget p2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameCornerRadius:I

    mul-int/lit8 p3, p2, 0x2

    int-to-float p3, p3

    iput p3, p1, Landroid/graphics/RectF;->right:F

    mul-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    .line 200
    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 213
    iget v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->preTouchedIndex:I

    .line 214
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_6

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    .line 244
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    goto :goto_0

    .line 222
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getTouchedIndex(FF)I

    move-result v0

    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    .line 223
    iget v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->preTouchedIndex:I

    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    if-eq v0, v1, :cond_7

    .line 224
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    goto :goto_0

    .line 228
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getTouchedIndex(FF)I

    move-result v0

    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    .line 229
    iget v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    if-eq v0, v2, :cond_4

    .line 230
    iget-object v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mOnSegmentChangedListener:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;

    if-eqz v1, :cond_3

    iget v3, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    if-eq v3, v0, :cond_3

    .line 231
    invoke-interface {v1, v0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;->onSegmentChanged(I)V

    .line 233
    :cond_3
    iget v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    .line 235
    :cond_4
    iput v2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    .line 236
    iget-boolean v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPager:Landroid/support/v4/view/ViewPager;

    invoke-direct {p0, v0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->checkViewPagerOnPageChangeListener(Landroid/support/v4/view/ViewPager;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 239
    :cond_5
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    goto :goto_0

    .line 216
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getTouchedIndex(FF)I

    move-result v0

    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    .line 217
    iget v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->preTouchedIndex:I

    iget v1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->curTouchedIndex:I

    if-eq v0, v1, :cond_7

    .line 218
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    .line 247
    :cond_7
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setBackgroundColor(II)V
    .locals 0

    .line 285
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundNormal:I

    .line 286
    iput p2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorBackgroundSelected:I

    .line 287
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    return-void
.end method

.method public setFrameColor(I)V
    .locals 0

    .line 291
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorFrame:I

    .line 292
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    return-void
.end method

.method public setFrameWidth(I)V
    .locals 0

    .line 296
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mFrameWidth:I

    .line 297
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->requestLayout()V

    .line 298
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    return-void
.end method

.method public setGradient(Z)V
    .locals 1

    .line 336
    iget-boolean v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    if-eq v0, p1, :cond_0

    .line 337
    iput-boolean p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    :cond_0
    return-void
.end method

.method public setOnSegmentChangedListener(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;)V
    .locals 0

    .line 351
    iput-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mOnSegmentChangedListener:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;

    return-void
.end method

.method public setSelectedIndex(I)V
    .locals 1

    .line 265
    iget v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    if-eq v0, p1, :cond_2

    .line 266
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    .line 267
    iget-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mOnSegmentChangedListener:Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;

    if-eqz p1, :cond_0

    .line 268
    iget v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mSelectedIndex:I

    invoke-interface {p1, v0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;->onSegmentChanged(I)V

    .line 271
    :cond_0
    iget-boolean p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mIsGradient:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPager:Landroid/support/v4/view/ViewPager;

    invoke-direct {p0, p1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->checkViewPagerOnPageChangeListener(Landroid/support/v4/view/ViewPager;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 273
    :cond_1
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    :cond_2
    :goto_0
    return-void
.end method

.method public setTextColor(II)V
    .locals 0

    .line 279
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextNormal:I

    .line 280
    iput p2, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mColorTextSelected:I

    .line 281
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    return-void
.end method

.method public setTextSize(I)V
    .locals 1

    .line 251
    iget v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTextSize:I

    if-eq v0, p1, :cond_0

    .line 252
    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTextSize:I

    .line 253
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 254
    iget-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->paintText:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->getTextCenterYOffset(Landroid/graphics/Paint$FontMetrics;)F

    move-result p1

    iput p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->textCenterYOffset:F

    .line 255
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->requestLayout()V

    .line 256
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setTexts([Ljava/lang/String;)V
    .locals 2

    .line 302
    invoke-direct {p0, p1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->assertTextsValid([Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 303
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    .line 306
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->checkIfEqual([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 309
    :cond_0
    iput-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->mTexts:[Ljava/lang/String;

    .line 310
    iget-object v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->rectF:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    array-length p1, p1

    int-to-float p1, p1

    div-float/2addr v0, p1

    iput v0, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->unitWidth:F

    .line 311
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->requestLayout()V

    .line 312
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    return-void

    .line 304
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "SegmentControlView\'s content text array\'length should larger than 1"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setViewPager(Landroid/support/v4/view/ViewPager;)V
    .locals 2

    .line 325
    iput-object p1, p0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->viewPager:Landroid/support/v4/view/ViewPager;

    if-eqz p1, :cond_0

    .line 327
    new-instance v0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$InternalViewPagerListener;-><init>(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$1;)V

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    :cond_0
    return-void
.end method

.method public update()V
    .locals 0

    .line 355
    invoke-virtual {p0}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->invalidate()V

    return-void
.end method
