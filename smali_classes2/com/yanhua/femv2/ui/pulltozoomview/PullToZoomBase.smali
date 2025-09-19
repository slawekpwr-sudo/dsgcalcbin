.class public abstract Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;
.super Landroid/widget/LinearLayout;
.source "PullToZoomBase.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/pulltozoomview/IPullToZoom;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase$OnPullZoomListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroid/view/View;",
        ">",
        "Landroid/widget/LinearLayout;",
        "Lcom/yanhua/femv2/ui/pulltozoomview/IPullToZoom<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final FRICTION:F = 2.0f


# instance fields
.field private isHideHeader:Z

.field private isParallax:Z

.field private isZoomEnabled:Z

.field private isZooming:Z

.field protected mHeaderView:Landroid/view/View;

.field private mInitialMotionX:F

.field private mInitialMotionY:F

.field private mIsBeingDragged:Z

.field private mLastMotionX:F

.field private mLastMotionY:F

.field protected mRootView:Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field protected mScreenHeight:I

.field protected mScreenWidth:I

.field private mTouchSlop:I

.field protected mZoomView:Landroid/view/View;

.field private onPullZoomListener:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase$OnPullZoomListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 52
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isZoomEnabled:Z

    .line 35
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isParallax:Z

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isZooming:Z

    .line 37
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isHideHeader:Z

    .line 40
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mIsBeingDragged:Z

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    const/16 v0, 0x11

    .line 58
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->setGravity(I)V

    .line 60
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mTouchSlop:I

    .line 63
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 64
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 65
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mScreenHeight:I

    .line 66
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mScreenWidth:I

    .line 70
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->createRootView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mRootView:Landroid/view/View;

    if-eqz p2, :cond_2

    .line 73
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    .line 75
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/yanhua/femv2/R$styleable;->PullToZoomView:[I

    invoke-virtual {v0, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    const/4 v0, 0x3

    const/4 v1, 0x0

    .line 77
    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    const/4 v2, 0x0

    if-lez v0, :cond_0

    .line 79
    invoke-virtual {p1, v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mZoomView:Landroid/view/View;

    :cond_0
    const/4 v0, 0x1

    .line 82
    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-lez v3, :cond_1

    .line 84
    invoke-virtual {p1, v3, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mHeaderView:Landroid/view/View;

    :cond_1
    const/4 p1, 0x2

    .line 87
    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isParallax:Z

    .line 91
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->handleStyledAttributes(Landroid/content/res/TypedArray;)V

    .line 92
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 94
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mRootView:Landroid/view/View;

    const/4 p2, -0x1

    invoke-virtual {p0, p1, p2, p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->addView(Landroid/view/View;II)V

    return-void
.end method

.method private pullEvent()V
    .locals 2

    .line 255
    iget v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mInitialMotionY:F

    .line 256
    iget v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionY:F

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    .line 258
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 260
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->pullHeaderToZoom(I)V

    .line 261
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->onPullZoomListener:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase$OnPullZoomListener;

    if-eqz v1, :cond_0

    .line 262
    invoke-interface {v1, v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase$OnPullZoomListener;->onPullZooming(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected abstract createRootView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/util/AttributeSet;",
            ")TT;"
        }
    .end annotation
.end method

.method public getHeaderView()Landroid/view/View;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mHeaderView:Landroid/view/View;

    return-object v0
.end method

.method public getPullRootView()Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public getZoomView()Landroid/view/View;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mZoomView:Landroid/view/View;

    return-object v0
.end method

.method public isHideHeader()Z
    .locals 1

    .line 133
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isHideHeader:Z

    return v0
.end method

.method public isParallax()Z
    .locals 1

    .line 128
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isParallax:Z

    return v0
.end method

.method public isPullToZoomEnabled()Z
    .locals 1

    .line 118
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isZoomEnabled:Z

    return v0
.end method

.method protected abstract isReadyForPullStart()Z
.end method

.method public isZooming()Z
    .locals 1

    .line 123
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isZooming:Z

    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 150
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isPullToZoomEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isHideHeader()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 154
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_6

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    goto :goto_1

    :cond_1
    if-eqz v0, :cond_2

    .line 161
    iget-boolean v3, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mIsBeingDragged:Z

    if-eqz v3, :cond_2

    return v2

    :cond_2
    if-eqz v0, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    goto :goto_0

    .line 166
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isReadyForPullStart()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 167
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 172
    iget v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionY:F

    sub-float v1, v0, v1

    .line 173
    iget v3, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionX:F

    sub-float v3, p1, v3

    .line 174
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 176
    iget v5, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mTouchSlop:I

    int-to-float v5, v5

    cmpl-float v5, v4, v5

    if-lez v5, :cond_5

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v4, v3

    if-lez v3, :cond_5

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v3

    if-ltz v1, :cond_5

    .line 177
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isReadyForPullStart()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 178
    iput v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionY:F

    .line 179
    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionX:F

    .line 180
    iput-boolean v2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mIsBeingDragged:Z

    goto :goto_0

    .line 187
    :cond_4
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isReadyForPullStart()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 188
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mInitialMotionY:F

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionY:F

    .line 189
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mInitialMotionX:F

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionX:F

    .line 190
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mIsBeingDragged:Z

    .line 196
    :cond_5
    :goto_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mIsBeingDragged:Z

    return p1

    .line 157
    :cond_6
    :goto_1
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mIsBeingDragged:Z

    :cond_7
    :goto_2
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 201
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isPullToZoomEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isHideHeader()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 205
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEdgeFlags()I

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 209
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 p1, 0x3

    if-eq v0, p1, :cond_3

    goto :goto_0

    .line 211
    :cond_2
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mIsBeingDragged:Z

    if-eqz v0, :cond_7

    .line 212
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionY:F

    .line 213
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionX:F

    .line 214
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->pullEvent()V

    .line 215
    iput-boolean v2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isZooming:Z

    return v2

    .line 232
    :cond_3
    iget-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mIsBeingDragged:Z

    if-eqz p1, :cond_7

    .line 233
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mIsBeingDragged:Z

    .line 235
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isZooming()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 236
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->smoothScrollToTop()V

    .line 237
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->onPullZoomListener:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase$OnPullZoomListener;

    if-eqz p1, :cond_4

    .line 238
    invoke-interface {p1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase$OnPullZoomListener;->onPullZoomEnd()V

    .line 240
    :cond_4
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isZooming:Z

    :cond_5
    return v2

    .line 222
    :cond_6
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isReadyForPullStart()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 223
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mInitialMotionY:F

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionY:F

    .line 224
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mInitialMotionX:F

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->mLastMotionX:F

    return v2

    :cond_7
    :goto_0
    return v1
.end method

.method protected abstract pullHeaderToZoom(I)V
.end method

.method public abstract setHeaderView(Landroid/view/View;)V
.end method

.method public setHideHeader(Z)V
    .locals 0

    .line 145
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isHideHeader:Z

    return-void
.end method

.method public setOnPullZoomListener(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase$OnPullZoomListener;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->onPullZoomListener:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase$OnPullZoomListener;

    return-void
.end method

.method public setParallax(Z)V
    .locals 0

    .line 141
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isParallax:Z

    return-void
.end method

.method public setZoomEnabled(Z)V
    .locals 0

    .line 137
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->isZoomEnabled:Z

    return-void
.end method

.method public abstract setZoomView(Landroid/view/View;)V
.end method

.method protected abstract smoothScrollToTop()V
.end method
