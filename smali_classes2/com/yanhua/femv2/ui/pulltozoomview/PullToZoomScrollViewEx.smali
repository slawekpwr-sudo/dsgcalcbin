.class public Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;
.super Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;
.source "PullToZoomScrollViewEx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$OnScrollViewChangedListener;,
        Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$InternalScrollView;,
        Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase<",
        "Landroid/widget/ScrollView;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final sInterpolator:Landroid/view/animation/Interpolator;


# instance fields
.field private isCustomHeaderHeight:Z

.field private mContentView:Landroid/view/View;

.field private mHeaderContainer:Landroid/widget/FrameLayout;

.field private mHeaderHeight:I

.field private mRootContainer:Landroid/widget/LinearLayout;

.field private mScalingRunnable:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->TAG:Ljava/lang/String;

    .line 38
    new-instance v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->sInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 31
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->isCustomHeaderHeight:Z

    .line 51
    new-instance p1, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;-><init>(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mScalingRunnable:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;

    .line 52
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootView:Landroid/view/View;

    check-cast p1, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$InternalScrollView;

    new-instance p2, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$2;-><init>(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)V

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$InternalScrollView;->setOnScrollViewChangedListener(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$OnScrollViewChangedListener;)V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderHeight:I

    return p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)Landroid/widget/FrameLayout;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$300()Landroid/view/animation/Interpolator;
    .locals 1

    .line 29
    sget-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->sInterpolator:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->isCustomHeaderHeight:Z

    return p0
.end method

.method private updateHeaderView()V
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    .line 127
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 129
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 134
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :cond_1
    return-void
.end method


# virtual methods
.method protected bridge synthetic createRootView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->createRootView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/widget/ScrollView;

    move-result-object p1

    return-object p1
.end method

.method protected createRootView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/widget/ScrollView;
    .locals 1

    .line 151
    new-instance v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$InternalScrollView;

    invoke-direct {v0, p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$InternalScrollView;-><init>(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;Landroid/content/Context;Landroid/util/AttributeSet;)V

    const p1, 0x7f0903f2

    .line 152
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setId(I)V

    return-object v0
.end method

.method public handleStyledAttributes(Landroid/content/res/TypedArray;)V
    .locals 3

    .line 169
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootContainer:Landroid/widget/LinearLayout;

    .line 170
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 171
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    .line 173
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 176
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 177
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :cond_1
    const/4 v0, 0x0

    .line 179
    invoke-virtual {p1, v0, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    if-lez p1, :cond_2

    .line 181
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    .line 182
    invoke-virtual {v1, p1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mContentView:Landroid/view/View;

    .line 185
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 186
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mContentView:Landroid/view/View;

    if-eqz p1, :cond_3

    .line 187
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 191
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 193
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootView:Landroid/view/View;

    check-cast p1, Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-void
.end method

.method protected isReadyForPullStart()Z
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootView:Landroid/view/View;

    check-cast v0, Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 231
    invoke-super/range {p0 .. p5}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->onLayout(ZIIII)V

    .line 232
    sget-object p1, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->TAG:Ljava/lang/String;

    const-string p2, "onLayout --> "

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    iget p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderHeight:I

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 234
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderHeight:I

    :cond_0
    return-void
.end method

.method protected pullHeaderToZoom(I)V
    .locals 3

    .line 72
    sget-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pullHeaderToZoom --> newScrollValue = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    sget-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pullHeaderToZoom --> mHeaderHeight = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mScalingRunnable:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mScalingRunnable:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->abortAnimation()V

    .line 78
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 79
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderHeight:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 80
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->isCustomHeaderHeight:Z

    if-eqz v0, :cond_1

    .line 83
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 84
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderHeight:I

    add-int/2addr p1, v1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 85
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method public setHeaderLayoutParams(Landroid/widget/LinearLayout$LayoutParams;)V
    .locals 1

    .line 222
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 223
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    iget p1, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderHeight:I

    const/4 p1, 0x1

    .line 225
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->isCustomHeaderHeight:Z

    :cond_0
    return-void
.end method

.method public setHeaderView(Landroid/view/View;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 109
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderView:Landroid/view/View;

    .line 110
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->updateHeaderView()V

    :cond_0
    return-void
.end method

.method public setHeaderViewSize(II)V
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    .line 204
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    .line 206
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 208
    :cond_0
    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 209
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 210
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    iput p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderHeight:I

    const/4 p1, 0x1

    .line 212
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->isCustomHeaderHeight:Z

    :cond_1
    return-void
.end method

.method public setHideHeader(Z)V
    .locals 1

    .line 96
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->isHideHeader()Z

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    .line 97
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomBase;->setHideHeader(Z)V

    if-eqz p1, :cond_0

    .line 99
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    .line 101
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mHeaderContainer:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setScrollContentView(Landroid/view/View;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 141
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mContentView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 142
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 144
    :cond_0
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mContentView:Landroid/view/View;

    .line 145
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mRootContainer:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mContentView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method public setZoomView(Landroid/view/View;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 117
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    .line 118
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->updateHeaderView()V

    :cond_0
    return-void
.end method

.method protected smoothScrollToTop()V
    .locals 3

    .line 158
    sget-object v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->TAG:Ljava/lang/String;

    const-string v1, "smoothScrollToTop --> "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mScalingRunnable:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->startAnimation(J)V

    return-void
.end method
