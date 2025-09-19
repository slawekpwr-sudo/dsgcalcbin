.class public Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;
.super Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;
.source "PullToZoomListViewEx.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase<",
        "Landroid/widget/ListView;",
        ">;",
        "Landroid/widget/AbsListView$OnScrollListener;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final sInterpolator:Landroid/view/animation/Interpolator;


# instance fields
.field private mHeaderContainer:Landroid/widget/FrameLayout;

.field private mHeaderHeight:I

.field private mScalingRunnable:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->TAG:Ljava/lang/String;

    .line 35
    new-instance v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->sInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 43
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 48
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast p1, Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 49
    new-instance p1, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;-><init>(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mScalingRunnable:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;

    return-void
.end method

.method static synthetic access$000()Landroid/view/animation/Interpolator;
    .locals 1

    .line 29
    sget-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->sInterpolator:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;)Landroid/widget/FrameLayout;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderHeight:I

    return p0
.end method

.method private isFirstItemVisible()Z
    .locals 4

    .line 174
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 176
    invoke-interface {v0}, Landroid/widget/Adapter;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    const/4 v2, 0x0

    if-gt v0, v1, :cond_2

    .line 187
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 189
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iget-object v3, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast v3, Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getTop()I

    move-result v3

    if-lt v0, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_2
    return v2

    :cond_3
    :goto_1
    return v1
.end method

.method private removeHeaderView()V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->removeHeaderView(Landroid/view/View;)Z

    :cond_0
    return-void
.end method

.method private updateHeaderView()V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->removeHeaderView(Landroid/view/View;)Z

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mZoomView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mZoomView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 110
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 113
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderHeight:I

    .line 114
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;)V

    :cond_2
    return-void
.end method


# virtual methods
.method protected bridge synthetic createRootView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->createRootView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/widget/ListView;

    move-result-object p1

    return-object p1
.end method

.method protected createRootView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/widget/ListView;
    .locals 1

    .line 135
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const p1, 0x102000a

    .line 137
    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setId(I)V

    return-object v0
.end method

.method public handleStyledAttributes(Landroid/content/res/TypedArray;)V
    .locals 1

    .line 199
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    .line 200
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mZoomView:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 201
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mZoomView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 203
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderView:Landroid/view/View;

    if-eqz p1, :cond_1

    .line 204
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 207
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast p1, Landroid/widget/ListView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;)V

    return-void
.end method

.method protected isReadyForPullStart()Z
    .locals 1

    .line 170
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->isFirstItemVisible()Z

    move-result v0

    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 238
    invoke-super/range {p0 .. p5}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->onLayout(ZIIII)V

    .line 239
    sget-object p1, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->TAG:Ljava/lang/String;

    const-string p2, "onLayout --> "

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    iget p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderHeight:I

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_0

    .line 241
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderHeight:I

    :cond_0
    return-void
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 2

    .line 252
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mZoomView:Landroid/view/View;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->isHideHeader()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->isPullToZoomEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 253
    iget p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderHeight:I

    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getBottom()I

    move-result p2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    .line 254
    sget-object p2, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "onScroll --> f = "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->isParallax()Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x0

    const/4 p3, 0x0

    cmpl-float p2, p1, p2

    if-lez p2, :cond_0

    .line 256
    iget p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderHeight:I

    int-to-float p2, p2

    cmpg-float p2, p1, p2

    if-gez p2, :cond_0

    const-wide v0, 0x3fe4cccccccccccdL    # 0.65

    float-to-double p1, p1

    mul-double p1, p1, v0

    double-to-int p1, p1

    .line 258
    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    neg-int p1, p1

    invoke-virtual {p2, p3, p1}, Landroid/widget/FrameLayout;->scrollTo(II)V

    goto :goto_0

    .line 259
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getScrollY()I

    move-result p1

    if-eqz p1, :cond_1

    .line 260
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p3, p3}, Landroid/widget/FrameLayout;->scrollTo(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    .line 247
    sget-object p1, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->TAG:Ljava/lang/String;

    const-string p2, "onScrollStateChanged --> "

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected pullHeaderToZoom(I)V
    .locals 3

    .line 157
    sget-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pullHeaderToZoom --> newScrollValue = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    sget-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pullHeaderToZoom --> mHeaderHeight = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mScalingRunnable:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 160
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mScalingRunnable:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->abortAnimation()V

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 164
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderHeight:I

    add-int/2addr p1, v1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 165
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setHeaderLayoutParams(Landroid/widget/AbsListView$LayoutParams;)V
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 231
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    iget p1, p1, Landroid/widget/AbsListView$LayoutParams;->height:I

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderHeight:I

    :cond_0
    return-void
.end method

.method public setHeaderView(Landroid/view/View;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 72
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderView:Landroid/view/View;

    .line 73
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->updateHeaderView()V

    :cond_0
    return-void
.end method

.method public setHeaderViewSize(II)V
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    .line 218
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    .line 220
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    .line 222
    :cond_0
    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 223
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 224
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    iput p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mHeaderHeight:I

    :cond_1
    return-void
.end method

.method public setHideHeader(Z)V
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->isHideHeader()Z

    move-result v0

    if-eq p1, v0, :cond_1

    .line 60
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->setHideHeader(Z)V

    if-eqz p1, :cond_0

    .line 62
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->removeHeaderView()V

    goto :goto_0

    .line 64
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->updateHeaderView()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mRootView:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method public setZoomView(Landroid/view/View;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 80
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mZoomView:Landroid/view/View;

    .line 81
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->updateHeaderView()V

    :cond_0
    return-void
.end method

.method protected smoothScrollToTop()V
    .locals 3

    .line 146
    sget-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->TAG:Ljava/lang/String;

    const-string v1, "smoothScrollToTop --> "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mScalingRunnable:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->startAnimation(J)V

    return-void
.end method
