.class public Lcom/umeng/union/internal/b1;
.super Ljava/lang/Object;
.source "UMAdSwipeDismissTouchListener.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private final a:I

.field private final b:I

.field private final c:I

.field private final d:J

.field private final e:Landroid/view/View;

.field private final f:Landroid/view/View$OnClickListener;

.field private g:I

.field private h:F

.field private i:F

.field private j:Z

.field private k:I

.field private l:Landroid/view/VelocityTracker;

.field private m:F


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lcom/umeng/union/internal/b1;->g:I

    .line 22
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 23
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/umeng/union/internal/b1;->a:I

    .line 24
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v1

    mul-int/lit8 v1, v1, 0x10

    iput v1, p0, Lcom/umeng/union/internal/b1;->b:I

    .line 25
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    iput v0, p0, Lcom/umeng/union/internal/b1;->c:I

    .line 26
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x10e0000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/umeng/union/internal/b1;->d:J

    .line 27
    iput-object p1, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    .line 28
    iput-object p2, p0, Lcom/umeng/union/internal/b1;->f:Landroid/view/View$OnClickListener;

    return-void
.end method

.method private a(FFLandroid/animation/AnimatorListenerAdapter;)V
    .locals 6

    .line 4
    invoke-virtual {p0}, Lcom/umeng/union/internal/b1;->a()F

    move-result v2

    sub-float v3, p1, v2

    .line 7
    iget-object p1, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v4

    sub-float v5, p2, v4

    const/4 p1, 0x2

    new-array p1, p1, [F

    .line 10
    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 11
    iget-wide v0, p0, Lcom/umeng/union/internal/b1;->d:J

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 13
    new-instance p2, Lcom/umeng/union/internal/b1$b;

    move-object v0, p2

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/umeng/union/internal/b1$b;-><init>(Lcom/umeng/union/internal/b1;FFFF)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    if-eqz p3, :cond_0

    .line 24
    invoke-virtual {p1, p3}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 27
    :cond_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static synthetic a(Lcom/umeng/union/internal/b1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/internal/b1;->b()V

    return-void
.end method

.method public static synthetic b(Lcom/umeng/union/internal/b1;)Landroid/view/View;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    return-object p0
.end method

.method private b()V
    .locals 5

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 4
    iget-object v1, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput v1, v2, v3

    const/4 v3, 0x1

    aput v3, v2, v3

    .line 5
    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    iget-wide v3, p0, Lcom/umeng/union/internal/b1;->d:J

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v2

    .line 6
    new-instance v3, Lcom/umeng/union/internal/b1$c;

    invoke-direct {v3, p0, v0, v1}, Lcom/umeng/union/internal/b1$c;-><init>(Lcom/umeng/union/internal/b1;Landroid/view/ViewGroup$LayoutParams;I)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 17
    new-instance v1, Lcom/umeng/union/internal/b1$d;

    invoke-direct {v1, p0, v0}, Lcom/umeng/union/internal/b1$d;-><init>(Lcom/umeng/union/internal/b1;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 24
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public static synthetic c(Lcom/umeng/union/internal/b1;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/b1;->f:Landroid/view/View$OnClickListener;

    return-object p0
.end method


# virtual methods
.method public a()F
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    return v0
.end method

.method public a(F)V
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public b(F)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public c()V
    .locals 3

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 2
    invoke-direct {p0, v0, v1, v2}, Lcom/umeng/union/internal/b1;->a(FFLandroid/animation/AnimatorListenerAdapter;)V

    return-void
.end method

.method public d()V
    .locals 3

    .line 1
    iget v0, p0, Lcom/umeng/union/internal/b1;->g:I

    neg-int v0, v0

    int-to-float v0, v0

    .line 4
    new-instance v1, Lcom/umeng/union/internal/b1$a;

    invoke-direct {v1, p0}, Lcom/umeng/union/internal/b1$a;-><init>(Lcom/umeng/union/internal/b1;)V

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v1}, Lcom/umeng/union/internal/b1;->a(FFLandroid/animation/AnimatorListenerAdapter;)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 13

    .line 1
    iget p1, p0, Lcom/umeng/union/internal/b1;->m:F

    const/4 v0, 0x0

    invoke-virtual {p2, v0, p1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 2
    iget p1, p0, Lcom/umeng/union/internal/b1;->g:I

    const/4 v1, 0x2

    if-ge p1, v1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/umeng/union/internal/b1;->g:I

    .line 5
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_10

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq p1, v4, :cond_8

    const/4 v5, 0x3

    if-eq p1, v1, :cond_3

    if-eq p1, v5, :cond_1

    goto/16 :goto_3

    .line 54
    :cond_1
    iget-object p1, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    if-nez p1, :cond_2

    goto/16 :goto_3

    .line 57
    :cond_2
    invoke-virtual {p0}, Lcom/umeng/union/internal/b1;->c()V

    .line 58
    iget-object p1, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    .line 59
    iput-object v3, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    .line 60
    iput v0, p0, Lcom/umeng/union/internal/b1;->m:F

    .line 61
    iput v0, p0, Lcom/umeng/union/internal/b1;->h:F

    .line 62
    iput v0, p0, Lcom/umeng/union/internal/b1;->i:F

    .line 63
    iput-boolean v2, p0, Lcom/umeng/union/internal/b1;->j:Z

    goto/16 :goto_3

    .line 68
    :cond_3
    iget-object p1, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    if-nez p1, :cond_4

    goto/16 :goto_3

    .line 71
    :cond_4
    invoke-virtual {p1, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 72
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v1, p0, Lcom/umeng/union/internal/b1;->h:F

    sub-float/2addr p1, v1

    .line 73
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget v3, p0, Lcom/umeng/union/internal/b1;->i:F

    sub-float/2addr v1, v3

    .line 74
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v6, p0, Lcom/umeng/union/internal/b1;->a:I

    int-to-float v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    cmpl-float v3, v3, v6

    if-lez v3, :cond_6

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v6

    div-float/2addr v6, v7

    cmpg-float v3, v3, v6

    if-gez v3, :cond_6

    .line 75
    iput-boolean v4, p0, Lcom/umeng/union/internal/b1;->j:Z

    cmpl-float v3, p1, v0

    if-lez v3, :cond_5

    .line 76
    iget v3, p0, Lcom/umeng/union/internal/b1;->a:I

    goto :goto_0

    :cond_5
    iget v3, p0, Lcom/umeng/union/internal/b1;->a:I

    neg-int v3, v3

    :goto_0
    iput v3, p0, Lcom/umeng/union/internal/b1;->k:I

    .line 77
    iget-object v3, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    invoke-interface {v3, v4}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 78
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v3

    .line 81
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result p2

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p2, v5

    .line 82
    invoke-virtual {v3, p2}, Landroid/view/MotionEvent;->setAction(I)V

    .line 85
    iget-object p2, p0, Lcom/umeng/union/internal/b1;->e:Landroid/view/View;

    invoke-virtual {p2, v3}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 86
    invoke-virtual {v3}, Landroid/view/MotionEvent;->recycle()V

    .line 89
    :cond_6
    iget-boolean p2, p0, Lcom/umeng/union/internal/b1;->j:Z

    if-eqz p2, :cond_f

    .line 90
    iget p2, p0, Lcom/umeng/union/internal/b1;->k:I

    int-to-float p2, p2

    sub-float p2, v1, p2

    cmpl-float v2, p2, v0

    if-lez v2, :cond_7

    const/4 p2, 0x0

    const/4 v1, 0x0

    .line 95
    :cond_7
    iput v1, p0, Lcom/umeng/union/internal/b1;->m:F

    .line 96
    invoke-virtual {p0, p2}, Lcom/umeng/union/internal/b1;->b(F)V

    .line 97
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    mul-float p1, p1, v7

    iget p2, p0, Lcom/umeng/union/internal/b1;->g:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float p1, p2, p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/umeng/union/internal/b1;->a(F)V

    return v4

    .line 98
    :cond_8
    iget-object p1, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    if-nez p1, :cond_9

    goto/16 :goto_3

    .line 101
    :cond_9
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Lcom/umeng/union/internal/b1;->i:F

    sub-float/2addr p1, v1

    .line 102
    iget-object v1, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 103
    iget-object p2, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    invoke-virtual {p2, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 104
    iget-object p2, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result p2

    .line 105
    iget-object v1, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v1

    .line 106
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    .line 107
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v6, p1, v0

    if-gez v6, :cond_a

    .line 109
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-double v7, p1

    iget p1, p0, Lcom/umeng/union/internal/b1;->g:I

    int-to-double v9, p1

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    div-double/2addr v9, v11

    cmpl-double p1, v7, v9

    if-lez p1, :cond_a

    iget-boolean p1, p0, Lcom/umeng/union/internal/b1;->j:Z

    if-eqz p1, :cond_a

    goto :goto_1

    .line 111
    :cond_a
    iget p1, p0, Lcom/umeng/union/internal/b1;->b:I

    int-to-float p1, p1

    cmpg-float p1, p1, v5

    if-gtz p1, :cond_b

    iget p1, p0, Lcom/umeng/union/internal/b1;->c:I

    int-to-float p1, p1

    cmpg-float p1, v5, p1

    if-gtz p1, :cond_b

    cmpg-float p1, p2, v5

    if-gez p1, :cond_b

    if-gez p1, :cond_b

    iget-boolean p1, p0, Lcom/umeng/union/internal/b1;->j:Z

    if-eqz p1, :cond_b

    cmpg-float p1, v1, v0

    if-gez p1, :cond_b

    if-gez v6, :cond_b

    goto :goto_1

    :cond_b
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_c

    .line 121
    invoke-virtual {p0}, Lcom/umeng/union/internal/b1;->d()V

    goto :goto_2

    .line 122
    :cond_c
    iget-boolean p1, p0, Lcom/umeng/union/internal/b1;->j:Z

    if-eqz p1, :cond_d

    .line 124
    invoke-virtual {p0}, Lcom/umeng/union/internal/b1;->c()V

    .line 126
    :cond_d
    :goto_2
    iget-object p1, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_e

    .line 127
    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    .line 129
    :cond_e
    iput-object v3, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    .line 130
    iput v0, p0, Lcom/umeng/union/internal/b1;->m:F

    .line 131
    iput v0, p0, Lcom/umeng/union/internal/b1;->h:F

    .line 132
    iput v0, p0, Lcom/umeng/union/internal/b1;->i:F

    .line 133
    iput-boolean v2, p0, Lcom/umeng/union/internal/b1;->j:Z

    :cond_f
    :goto_3
    return v2

    .line 134
    :cond_10
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/umeng/union/internal/b1;->h:F

    .line 135
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/umeng/union/internal/b1;->i:F

    .line 136
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/union/internal/b1;->l:Landroid/view/VelocityTracker;

    .line 137
    invoke-virtual {p1, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    return v2
.end method
