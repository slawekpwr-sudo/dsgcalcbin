.class public abstract Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;
.super Landroid/widget/LinearLayout;
.source "PullToRefreshBase.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/pulltorefresh/IPullToRefresh;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;,
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$SmoothScrollRunnable;,
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;,
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;,
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;,
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;,
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnPullEventListener;,
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnLastItemVisibleListener;,
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;,
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroid/view/View;",
        ">",
        "Landroid/widget/LinearLayout;",
        "Lcom/yanhua/femv2/ui/pulltorefresh/IPullToRefresh<",
        "TT;>;"
    }
.end annotation


# static fields
.field static final DEBUG:Z = false

.field static final DEMO_SCROLL_INTERVAL:I = 0xe1

.field static final FRICTION:F = 2.0f

.field static final LOG_TAG:Ljava/lang/String; = "PullToRefresh"

.field public static final SMOOTH_SCROLL_DURATION_MS:I = 0xc8

.field public static final SMOOTH_SCROLL_LONG_DURATION_MS:I = 0x145

.field static final STATE_CURRENT_MODE:Ljava/lang/String; = "ptr_current_mode"

.field static final STATE_MODE:Ljava/lang/String; = "ptr_mode"

.field static final STATE_SCROLLING_REFRESHING_ENABLED:Ljava/lang/String; = "ptr_disable_scrolling"

.field static final STATE_SHOW_REFRESHING_VIEW:Ljava/lang/String; = "ptr_show_refreshing_view"

.field static final STATE_STATE:Ljava/lang/String; = "ptr_state"

.field static final STATE_SUPER:Ljava/lang/String; = "ptr_super"

.field static final USE_HW_LAYERS:Z = false


# instance fields
.field private mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

.field private mCurrentSmoothScrollRunnable:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$SmoothScrollRunnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase<",
            "TT;>.SmoothScrollRunnable;"
        }
    .end annotation
.end field

.field private mFilterTouchEvents:Z

.field private mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

.field private mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

.field private mInitialMotionX:F

.field private mInitialMotionY:F

.field private mIsBeingDragged:Z

.field private mLastMotionX:F

.field private mLastMotionY:F

.field private mLayoutVisibilityChangesEnabled:Z

.field private mLoadingAnimationStyle:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

.field private mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

.field private mOnPullEventListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnPullEventListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnPullEventListener<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mOnRefreshListener2:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mOverScrollEnabled:Z

.field mRefreshableView:Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private mRefreshableViewWrapper:Landroid/widget/FrameLayout;

.field private mScrollAnimationInterpolator:Landroid/view/animation/Interpolator;

.field private mScrollingWhileRefreshingEnabled:Z

.field private mShowViewWhileRefreshing:Z

.field private mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

.field private mTouchSlop:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 108
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    .line 78
    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->RESET:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    .line 79
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->getDefault()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    const/4 v1, 0x1

    .line 85
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mShowViewWhileRefreshing:Z

    .line 86
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    .line 87
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFilterTouchEvents:Z

    .line 88
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOverScrollEnabled:Z

    .line 89
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLayoutVisibilityChangesEnabled:Z

    .line 92
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;->getDefault()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLoadingAnimationStyle:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    const/4 v0, 0x0

    .line 109
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 113
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    .line 78
    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->RESET:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    .line 79
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->getDefault()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    const/4 v1, 0x1

    .line 85
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mShowViewWhileRefreshing:Z

    .line 86
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    .line 87
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFilterTouchEvents:Z

    .line 88
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOverScrollEnabled:Z

    .line 89
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLayoutVisibilityChangesEnabled:Z

    .line 92
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;->getDefault()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLoadingAnimationStyle:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    .line 114
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V
    .locals 2

    .line 118
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    .line 78
    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->RESET:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    .line 79
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->getDefault()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    const/4 v1, 0x1

    .line 85
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mShowViewWhileRefreshing:Z

    .line 86
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    .line 87
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFilterTouchEvents:Z

    .line 88
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOverScrollEnabled:Z

    .line 89
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLayoutVisibilityChangesEnabled:Z

    .line 92
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;->getDefault()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLoadingAnimationStyle:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    .line 119
    iput-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    const/4 p2, 0x0

    .line 120
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;)V
    .locals 2

    .line 124
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    .line 78
    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->RESET:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    .line 79
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->getDefault()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    const/4 v1, 0x1

    .line 85
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mShowViewWhileRefreshing:Z

    .line 86
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    .line 87
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFilterTouchEvents:Z

    .line 88
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOverScrollEnabled:Z

    .line 89
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLayoutVisibilityChangesEnabled:Z

    .line 92
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;->getDefault()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLoadingAnimationStyle:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    .line 125
    iput-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    .line 126
    iput-object p3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLoadingAnimationStyle:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    const/4 p2, 0x0

    .line 127
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->callRefreshListener()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;IJJLcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;)V
    .locals 0

    .line 44
    invoke-direct/range {p0 .. p6}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(IJJLcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;)Landroid/view/animation/Interpolator;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollAnimationInterpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method private addRefreshableView(Landroid/content/Context;Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "TT;)V"
        }
    .end annotation

    .line 1047
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableViewWrapper:Landroid/widget/FrameLayout;

    .line 1048
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableViewWrapper:Landroid/widget/FrameLayout;

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    .line 1051
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableViewWrapper:Landroid/widget/FrameLayout;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->addViewInternal(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private callRefreshListener()V
    .locals 2

    .line 1056
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;

    if-eqz v0, :cond_0

    .line 1057
    invoke-interface {v0, p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;->onRefresh(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;)V

    goto :goto_0

    .line 1058
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnRefreshListener2:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;

    if-eqz v0, :cond_2

    .line 1059
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->PULL_FROM_START:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    if-ne v0, v1, :cond_1

    .line 1060
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnRefreshListener2:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;

    invoke-interface {v0, p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;->onPullDownToRefresh(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;)V

    goto :goto_0

    .line 1061
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->PULL_FROM_END:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    if-ne v0, v1, :cond_2

    .line 1062
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnRefreshListener2:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;

    invoke-interface {v0, p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;->onPullUpToRefresh(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private getLoadingLayoutLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    .line 1210
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, -0x2

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eq v0, v3, :cond_0

    .line 1216
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0

    .line 1212
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private getMaximumPullScroll()I
    .locals 3

    .line 1222
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    .line 1227
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0

    .line 1224
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    .line 1069
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 1075
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setOrientation(I)V

    goto :goto_0

    .line 1071
    :cond_0
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setOrientation(I)V

    :goto_0
    const/16 v0, 0x11

    .line 1079
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setGravity(I)V

    .line 1081
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 1082
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mTouchSlop:I

    .line 1085
    sget-object v0, Lcom/yanhua/femv2/R$styleable;->PullToRefresh:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/16 v3, 0xc

    .line 1087
    invoke-virtual {v0, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1088
    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v3

    invoke-static {v3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->mapIntToValue(I)Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    move-result-object v3

    iput-object v3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    .line 1091
    :cond_1
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1092
    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v3

    invoke-static {v3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;->mapIntToValue(I)Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    move-result-object v3

    iput-object v3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLoadingAnimationStyle:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    .line 1098
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->createRefreshableView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableView:Landroid/view/View;

    .line 1099
    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableView:Landroid/view/View;

    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->addRefreshableView(Landroid/content/Context;Landroid/view/View;)V

    .line 1102
    sget-object p2, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->PULL_FROM_START:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {p0, p1, p2, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->createLoadingLayout(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;Landroid/content/res/TypedArray;)Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    .line 1103
    sget-object p2, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->PULL_FROM_END:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {p0, p1, p2, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->createLoadingLayout(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;Landroid/content/res/TypedArray;)Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    const/16 p1, 0xe

    .line 1108
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1109
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 1111
    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableView:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 1113
    :cond_3
    invoke-virtual {v0, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "ptrAdapterViewBackground"

    const-string p2, "ptrRefreshableViewBackground"

    .line 1114
    invoke-static {p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/Utils;->warnDeprecation(Ljava/lang/String;Ljava/lang/String;)V

    .line 1115
    invoke-virtual {v0, v2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 1117
    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableView:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    :goto_1
    const/16 p1, 0xd

    .line 1121
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 1122
    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOverScrollEnabled:Z

    :cond_5
    const/16 p1, 0x10

    .line 1125
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 1126
    invoke-virtual {v0, p1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    .line 1132
    :cond_6
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->handleStyledAttributes(Landroid/content/res/TypedArray;)V

    .line 1133
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1136
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->updateUIForMode()V

    return-void
.end method

.method private isReadyForPull()Z
    .locals 4

    .line 1140
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Mode:[I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-eq v0, v2, :cond_0

    return v3

    .line 1146
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPullEnd()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPullStart()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1

    .line 1142
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPullStart()Z

    move-result v0

    return v0

    .line 1144
    :cond_4
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPullEnd()Z

    move-result v0

    return v0
.end method

.method private pullEvent()V
    .locals 6

    .line 1163
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 1170
    iget v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mInitialMotionY:F

    .line 1171
    iget v2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionY:F

    goto :goto_0

    .line 1165
    :cond_0
    iget v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mInitialMotionX:F

    .line 1166
    iget v2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionX:F

    .line 1175
    :goto_0
    sget-object v3, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Mode:[I

    iget-object v4, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v4}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v5, 0x0

    if-eq v3, v1, :cond_1

    sub-float/2addr v0, v2

    .line 1182
    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1183
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getHeaderSize()I

    move-result v2

    goto :goto_1

    :cond_1
    sub-float/2addr v0, v2

    .line 1177
    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1178
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getFooterSize()I

    move-result v2

    .line 1187
    :goto_1
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setHeaderScroll(I)V

    if-eqz v0, :cond_4

    .line 1189
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isRefreshing()Z

    move-result v3

    if-nez v3, :cond_4

    .line 1190
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v3

    int-to-float v3, v3

    int-to-float v4, v2

    div-float/2addr v3, v4

    .line 1191
    sget-object v4, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Mode:[I

    iget-object v5, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v5}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->ordinal()I

    move-result v5

    aget v4, v4, v5

    if-eq v4, v1, :cond_2

    .line 1197
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->onPull(F)V

    goto :goto_2

    .line 1193
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->onPull(F)V

    .line 1201
    :goto_2
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    sget-object v3, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->PULL_TO_REFRESH:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    const/4 v4, 0x0

    if-eq v1, v3, :cond_3

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-lt v2, v1, :cond_3

    .line 1202
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->PULL_TO_REFRESH:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    new-array v1, v4, [Z

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setState(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;[Z)V

    goto :goto_3

    .line 1203
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    sget-object v3, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->PULL_TO_REFRESH:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    if-ne v1, v3, :cond_4

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-ge v2, v0, :cond_4

    .line 1204
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->RELEASE_TO_REFRESH:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    new-array v1, v4, [Z

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setState(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;[Z)V

    :cond_4
    :goto_3
    return-void
.end method

.method private final smoothScrollTo(IJ)V
    .locals 7

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    .line 1238
    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(IJJLcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;)V

    return-void
.end method

.method private final smoothScrollTo(IJJLcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;)V
    .locals 8

    .line 1243
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentSmoothScrollRunnable:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$SmoothScrollRunnable;

    if-eqz v0, :cond_0

    .line 1244
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$SmoothScrollRunnable;->stop()V

    .line 1248
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 1254
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getScrollY()I

    move-result v0

    :goto_0
    move v3, v0

    goto :goto_1

    .line 1250
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getScrollX()I

    move-result v0

    goto :goto_0

    :goto_1
    if-eq v3, p1, :cond_4

    .line 1259
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollAnimationInterpolator:Landroid/view/animation/Interpolator;

    if-nez v0, :cond_2

    .line 1261
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollAnimationInterpolator:Landroid/view/animation/Interpolator;

    .line 1263
    :cond_2
    new-instance v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$SmoothScrollRunnable;

    move-object v1, v0

    move-object v2, p0

    move v4, p1

    move-wide v5, p2

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$SmoothScrollRunnable;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;IIJLcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentSmoothScrollRunnable:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$SmoothScrollRunnable;

    const-wide/16 p1, 0x0

    cmp-long p3, p4, p1

    if-lez p3, :cond_3

    .line 1266
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentSmoothScrollRunnable:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$SmoothScrollRunnable;

    invoke-virtual {p0, p1, p4, p5}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 1268
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentSmoothScrollRunnable:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$SmoothScrollRunnable;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_2
    return-void
.end method

.method private final smoothScrollToAndBack(I)V
    .locals 7

    .line 1274
    new-instance v6, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$3;

    invoke-direct {v6, p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$3;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;)V

    const-wide/16 v2, 0xc8

    const-wide/16 v4, 0x0

    move-object v0, p0

    move v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(IJJLcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;)V

    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 2

    .line 136
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getRefreshableView()Landroid/view/View;

    move-result-object v0

    .line 138
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    .line 139
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 141
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Refreshable View is not a ViewGroup so can\'t addView"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected final addViewInternal(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 573
    invoke-super {p0, p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method protected final addViewInternal(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    const/4 v0, -0x1

    .line 581
    invoke-super {p0, p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method protected createLoadingLayout(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;Landroid/content/res/TypedArray;)Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;
    .locals 2

    .line 585
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLoadingAnimationStyle:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;

    .line 586
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v1

    .line 585
    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;->createLoadingLayout(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;Landroid/content/res/TypedArray;)Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    move-result-object p1

    const/4 p2, 0x4

    .line 587
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setVisibility(I)V

    return-object p1
.end method

.method protected createLoadingLayoutProxy(ZZ)Lcom/yanhua/femv2/ui/pulltorefresh/LoadingLayoutProxy;
    .locals 1

    .line 596
    new-instance v0, Lcom/yanhua/femv2/ui/pulltorefresh/LoadingLayoutProxy;

    invoke-direct {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/LoadingLayoutProxy;-><init>()V

    if-eqz p1, :cond_0

    .line 598
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 599
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/LoadingLayoutProxy;->addLayout(Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;)V

    :cond_0
    if-eqz p2, :cond_1

    .line 601
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 602
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/LoadingLayoutProxy;->addLayout(Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;)V

    :cond_1
    return-object v0
.end method

.method protected abstract createRefreshableView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/util/AttributeSet;",
            ")TT;"
        }
    .end annotation
.end method

.method public final demo()Z
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPullStart()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 148
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getHeaderSize()I

    move-result v0

    neg-int v0, v0

    mul-int/lit8 v0, v0, 0x2

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollToAndBack(I)V

    return v1

    .line 150
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPullEnd()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 151
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getFooterSize()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollToAndBack(I)V

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method protected final disableLoadingLayoutVisibilityChanges()V
    .locals 1

    const/4 v0, 0x0

    .line 625
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLayoutVisibilityChangesEnabled:Z

    return-void
.end method

.method public final getCurrentMode()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    return-object v0
.end method

.method public final getFilterTouchEvents()Z
    .locals 1

    .line 165
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFilterTouchEvents:Z

    return v0
.end method

.method protected final getFooterLayout()Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;
    .locals 1

    .line 629
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    return-object v0
.end method

.method protected final getFooterSize()I
    .locals 1

    .line 633
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->getContentSize()I

    move-result v0

    return v0
.end method

.method protected final getHeaderLayout()Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;
    .locals 1

    .line 637
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    return-object v0
.end method

.method protected final getHeaderSize()I
    .locals 1

    .line 641
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->getContentSize()I

    move-result v0

    return v0
.end method

.method public final getLoadingLayoutProxy()Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;
    .locals 1

    const/4 v0, 0x1

    .line 170
    invoke-virtual {p0, v0, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getLoadingLayoutProxy(ZZ)Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;

    move-result-object v0

    return-object v0
.end method

.method public final getLoadingLayoutProxy(ZZ)Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;
    .locals 0

    .line 175
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->createLoadingLayoutProxy(ZZ)Lcom/yanhua/femv2/ui/pulltorefresh/LoadingLayoutProxy;

    move-result-object p1

    return-object p1
.end method

.method public final getMode()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    return-object v0
.end method

.method public abstract getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;
.end method

.method protected getPullToRefreshScrollDuration()I
    .locals 1

    const/16 v0, 0xc8

    return v0
.end method

.method protected getPullToRefreshScrollDurationLonger()I
    .locals 1

    const/16 v0, 0x145

    return v0
.end method

.method public final getRefreshableView()Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 185
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableView:Landroid/view/View;

    return-object v0
.end method

.method protected getRefreshableViewWrapper()Landroid/widget/FrameLayout;
    .locals 1

    .line 653
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableViewWrapper:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public final getShowViewWhileRefreshing()Z
    .locals 1

    .line 190
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mShowViewWhileRefreshing:Z

    return v0
.end method

.method public final getState()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    return-object v0
.end method

.method protected handleStyledAttributes(Landroid/content/res/TypedArray;)V
    .locals 0

    return-void
.end method

.method public final isDisableScrollingWhileRefreshing()Z
    .locals 1

    .line 202
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isScrollingWhileRefreshingEnabled()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final isPullToRefreshEnabled()Z
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->permitsPullToRefresh()Z

    move-result v0

    return v0
.end method

.method public final isPullToRefreshOverScrollEnabled()Z
    .locals 2

    .line 212
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x9

    if-lt v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOverScrollEnabled:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableView:Landroid/view/View;

    .line 213
    invoke-static {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/OverscrollHelper;->isAndroidOverScrollEnabled(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected abstract isReadyForPullEnd()Z
.end method

.method protected abstract isReadyForPullStart()Z
.end method

.method public final isRefreshing()Z
    .locals 2

    .line 218
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->REFRESHING:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->MANUAL_REFRESHING:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public final isScrollingWhileRefreshingEnabled()Z
    .locals 1

    .line 223
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    return v0
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 229
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isPullToRefreshEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 233
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_a

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    goto/16 :goto_2

    :cond_1
    if-eqz v0, :cond_2

    .line 240
    iget-boolean v3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    if-eqz v3, :cond_2

    return v2

    :cond_2
    if-eqz v0, :cond_8

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    goto/16 :goto_1

    .line 247
    :cond_3
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isRefreshing()Z

    move-result v0

    if-eqz v0, :cond_4

    return v2

    .line 251
    :cond_4
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPull()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 252
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 257
    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v3

    invoke-virtual {v3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v3

    aget v1, v1, v3

    if-eq v1, v2, :cond_5

    .line 264
    iget v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionY:F

    sub-float v1, v0, v1

    .line 265
    iget v3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionX:F

    sub-float v3, p1, v3

    goto :goto_0

    .line 259
    :cond_5
    iget v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionX:F

    sub-float v1, p1, v1

    .line 260
    iget v3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionY:F

    sub-float v3, v0, v3

    .line 268
    :goto_0
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 270
    iget v5, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mTouchSlop:I

    int-to-float v5, v5

    cmpl-float v5, v4, v5

    if-lez v5, :cond_9

    iget-boolean v5, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFilterTouchEvents:Z

    if-eqz v5, :cond_6

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v4, v3

    if-lez v3, :cond_9

    .line 271
    :cond_6
    iget-object v3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result v3

    if-eqz v3, :cond_7

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v1, v3

    if-ltz v3, :cond_7

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPullStart()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 272
    iput v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionY:F

    .line 273
    iput p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionX:F

    .line 274
    iput-boolean v2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    .line 275
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->BOTH:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    if-ne p1, v0, :cond_9

    .line 276
    sget-object p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->PULL_FROM_START:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    goto :goto_1

    .line 278
    :cond_7
    iget-object v3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result v3

    if-eqz v3, :cond_9

    const/high16 v3, -0x40800000    # -1.0f

    cmpg-float v1, v1, v3

    if-gtz v1, :cond_9

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPullEnd()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 279
    iput v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionY:F

    .line 280
    iput p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionX:F

    .line 281
    iput-boolean v2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    .line 282
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->BOTH:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    if-ne p1, v0, :cond_9

    .line 283
    sget-object p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->PULL_FROM_END:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    goto :goto_1

    .line 291
    :cond_8
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPull()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 292
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mInitialMotionY:F

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionY:F

    .line 293
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mInitialMotionX:F

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionX:F

    .line 294
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    .line 300
    :cond_9
    :goto_1
    iget-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    return p1

    .line 236
    :cond_a
    :goto_2
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    return v1
.end method

.method protected onPtrRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method protected onPtrSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method protected onPullToRefresh()V
    .locals 2

    .line 705
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Mode:[I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 710
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->pullToRefresh()V

    goto :goto_0

    .line 707
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->pullToRefresh()V

    :goto_0
    return-void
.end method

.method public final onRefreshComplete()V
    .locals 2

    .line 305
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isRefreshing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 306
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->RESET:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    const/4 v1, 0x0

    new-array v1, v1, [Z

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setState(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;[Z)V

    :cond_0
    return-void
.end method

.method protected onRefreshing(Z)V
    .locals 2

    .line 724
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 725
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->refreshing()V

    .line 727
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 728
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->refreshing()V

    :cond_1
    if-eqz p1, :cond_4

    .line 732
    iget-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mShowViewWhileRefreshing:Z

    if-eqz p1, :cond_3

    .line 735
    new-instance p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$1;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;)V

    .line 742
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Mode:[I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    .line 749
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getHeaderSize()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(ILcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;)V

    goto :goto_0

    .line 745
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getFooterSize()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(ILcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;)V

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    .line 753
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(I)V

    goto :goto_0

    .line 757
    :cond_4
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->callRefreshListener()V

    :goto_0
    return-void
.end method

.method protected onReleaseToRefresh()V
    .locals 2

    .line 765
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Mode:[I

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 770
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->releaseToRefresh()V

    goto :goto_0

    .line 767
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->releaseToRefresh()V

    :goto_0
    return-void
.end method

.method protected onReset()V
    .locals 2

    const/4 v0, 0x0

    .line 782
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    const/4 v1, 0x1

    .line 783
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLayoutVisibilityChangesEnabled:Z

    .line 786
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->reset()V

    .line 787
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->reset()V

    .line 789
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(I)V

    return-void
.end method

.method protected final onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 4

    .line 794
    instance-of v0, p1, Landroid/os/Bundle;

    if-eqz v0, :cond_2

    .line 795
    check-cast p1, Landroid/os/Bundle;

    const/4 v0, 0x0

    const-string v1, "ptr_mode"

    .line 797
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->mapIntToValue(I)Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setMode(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V

    const-string v1, "ptr_current_mode"

    .line 798
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->mapIntToValue(I)Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    const-string v1, "ptr_disable_scrolling"

    .line 800
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    const/4 v1, 0x1

    const-string v2, "ptr_show_refreshing_view"

    .line 801
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mShowViewWhileRefreshing:Z

    const-string v2, "ptr_super"

    .line 804
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    invoke-super {p0, v2}, Landroid/widget/LinearLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    const-string v2, "ptr_state"

    .line 806
    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->mapIntToValue(I)Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    move-result-object v2

    .line 807
    sget-object v3, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->REFRESHING:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    if-eq v2, v3, :cond_0

    sget-object v3, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->MANUAL_REFRESHING:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    if-ne v2, v3, :cond_1

    :cond_0
    new-array v3, v1, [Z

    aput-boolean v1, v3, v0

    .line 808
    invoke-virtual {p0, v2, v3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setState(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;[Z)V

    .line 812
    :cond_1
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->onPtrRestoreInstanceState(Landroid/os/Bundle;)V

    return-void

    .line 816
    :cond_2
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method protected final onSaveInstanceState()Landroid/os/Parcelable;
    .locals 3

    .line 821
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 825
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->onPtrSaveInstanceState(Landroid/os/Bundle;)V

    .line 827
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->getIntValue()I

    move-result v1

    const-string v2, "ptr_state"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 828
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->getIntValue()I

    move-result v1

    const-string v2, "ptr_mode"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 829
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->getIntValue()I

    move-result v1

    const-string v2, "ptr_current_mode"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 830
    iget-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    const-string v2, "ptr_disable_scrolling"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 831
    iget-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mShowViewWhileRefreshing:Z

    const-string v2, "ptr_show_refreshing_view"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 832
    invoke-super {p0}, Landroid/widget/LinearLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v1

    const-string v2, "ptr_super"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-object v0
.end method

.method protected final onSizeChanged(IIII)V
    .locals 0

    .line 843
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->onSizeChanged(IIII)V

    .line 846
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->refreshLoadingViewsSize()V

    .line 849
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->refreshRefreshableViewSize(II)V

    .line 855
    new-instance p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$2;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$2;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;)V

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 313
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isPullToRefreshEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 318
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    const/4 v2, 0x1

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isRefreshing()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 322
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEdgeFlags()I

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 326
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_8

    if-eq v0, v2, :cond_4

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 p1, 0x3

    if-eq v0, p1, :cond_4

    goto :goto_0

    .line 328
    :cond_3
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    if-eqz v0, :cond_9

    .line 329
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionY:F

    .line 330
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionX:F

    .line 331
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->pullEvent()V

    return v2

    .line 348
    :cond_4
    iget-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    if-eqz p1, :cond_9

    .line 349
    iput-boolean v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mIsBeingDragged:Z

    .line 351
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->RELEASE_TO_REFRESH:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    if-ne p1, v0, :cond_6

    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnRefreshListener2:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;

    if-eqz p1, :cond_6

    .line 353
    :cond_5
    sget-object p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->REFRESHING:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    new-array v0, v2, [Z

    aput-boolean v2, v0, v1

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setState(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;[Z)V

    return v2

    .line 358
    :cond_6
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isRefreshing()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 359
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(I)V

    return v2

    .line 365
    :cond_7
    sget-object p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->RESET:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    new-array v0, v1, [Z

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setState(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;[Z)V

    return v2

    .line 338
    :cond_8
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isReadyForPull()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 339
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mInitialMotionY:F

    iput v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionY:F

    .line 340
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mInitialMotionX:F

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLastMotionX:F

    return v2

    :cond_9
    :goto_0
    return v1
.end method

.method protected final refreshLoadingViewsSize()V
    .locals 8

    .line 868
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getMaximumPullScroll()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f99999a    # 1.2f

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 870
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPaddingLeft()I

    move-result v1

    .line 871
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPaddingTop()I

    move-result v2

    .line 872
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPaddingRight()I

    move-result v3

    .line 873
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPaddingBottom()I

    move-result v4

    .line 875
    sget-object v5, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eq v5, v6, :cond_3

    const/4 v6, 0x2

    if-eq v5, v6, :cond_0

    goto :goto_2

    .line 893
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 894
    iget-object v2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v2, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setHeight(I)V

    neg-int v2, v0

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 900
    :goto_0
    iget-object v4, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v4}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 901
    iget-object v4, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v4, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setHeight(I)V

    neg-int v4, v0

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    goto :goto_2

    .line 877
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 878
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setWidth(I)V

    neg-int v1, v0

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    .line 884
    :goto_1
    iget-object v3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 885
    iget-object v3, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v3, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setWidth(I)V

    neg-int v3, v0

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    .line 912
    :goto_2
    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setPadding(IIII)V

    return-void
.end method

.method protected final refreshRefreshableViewSize(II)V
    .locals 3

    .line 918
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableViewWrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 920
    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/4 p1, 0x2

    if-eq v1, p1, :cond_0

    goto :goto_0

    .line 928
    :cond_0
    iget p1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    if-eq p1, p2, :cond_2

    .line 929
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 930
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableViewWrapper:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestLayout()V

    goto :goto_0

    .line 922
    :cond_1
    iget p2, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    if-eq p2, p1, :cond_2

    .line 923
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 924
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mRefreshableViewWrapper:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestLayout()V

    :cond_2
    :goto_0
    return-void
.end method

.method public setDisableScrollingWhileRefreshing(Z)V
    .locals 0

    xor-int/lit8 p1, p1, 0x1

    .line 384
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setScrollingWhileRefreshingEnabled(Z)V

    return-void
.end method

.method public final setFilterTouchEvents(Z)V
    .locals 0

    .line 389
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFilterTouchEvents:Z

    return-void
.end method

.method protected final setHeaderScroll(I)V
    .locals 3

    .line 948
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getMaximumPullScroll()I

    move-result v0

    neg-int v1, v0

    .line 949
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 951
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mLayoutVisibilityChangesEnabled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    if-gez p1, :cond_0

    .line 953
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setVisibility(I)V

    goto :goto_0

    :cond_0
    if-lez p1, :cond_1

    .line 955
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setVisibility(I)V

    goto :goto_0

    .line 957
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setVisibility(I)V

    .line 958
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->setVisibility(I)V

    .line 972
    :cond_2
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    goto :goto_1

    .line 974
    :cond_3
    invoke-virtual {p0, v1, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->scrollTo(II)V

    goto :goto_1

    .line 977
    :cond_4
    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->scrollTo(II)V

    :goto_1
    return-void
.end method

.method public setLastUpdatedLabel(Ljava/lang/CharSequence;)V
    .locals 1

    .line 397
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getLoadingLayoutProxy()Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;->setLastUpdatedLabel(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setLoadingDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 405
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getLoadingLayoutProxy()Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;->setLoadingDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setLoadingDrawable(Landroid/graphics/drawable/Drawable;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V
    .locals 1

    .line 413
    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result v0

    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result p2

    invoke-virtual {p0, v0, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getLoadingLayoutProxy(ZZ)Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;->setLoadingDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setLongClickable(Z)V
    .locals 1

    .line 419
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getRefreshableView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setLongClickable(Z)V

    return-void
.end method

.method public final setMode(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V
    .locals 1

    .line 424
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    if-eq p1, v0, :cond_0

    .line 428
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    .line 429
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->updateUIForMode()V

    :cond_0
    return-void
.end method

.method public setOnPullEventListener(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnPullEventListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnPullEventListener<",
            "TT;>;)V"
        }
    .end annotation

    .line 434
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnPullEventListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnPullEventListener;

    return-void
.end method

.method public final setOnRefreshListener(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2<",
            "TT;>;)V"
        }
    .end annotation

    .line 445
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnRefreshListener2:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;

    const/4 p1, 0x0

    .line 446
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;

    return-void
.end method

.method public final setOnRefreshListener(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener<",
            "TT;>;)V"
        }
    .end annotation

    .line 439
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;

    const/4 p1, 0x0

    .line 440
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnRefreshListener2:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener2;

    return-void
.end method

.method public setPullLabel(Ljava/lang/CharSequence;)V
    .locals 1

    .line 454
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getLoadingLayoutProxy()Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;->setPullLabel(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setPullLabel(Ljava/lang/CharSequence;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V
    .locals 1

    .line 462
    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result v0

    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result p2

    invoke-virtual {p0, v0, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getLoadingLayoutProxy(ZZ)Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;->setPullLabel(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setPullToRefreshEnabled(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 471
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->getDefault()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->DISABLED:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setMode(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V

    return-void
.end method

.method public final setPullToRefreshOverScrollEnabled(Z)V
    .locals 0

    .line 476
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOverScrollEnabled:Z

    return-void
.end method

.method public final setRefreshing()V
    .locals 1

    const/4 v0, 0x1

    .line 481
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setRefreshing(Z)V

    return-void
.end method

.method public final setRefreshing(Z)V
    .locals 3

    .line 486
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->isRefreshing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 487
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->MANUAL_REFRESHING:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    const/4 v1, 0x1

    new-array v1, v1, [Z

    const/4 v2, 0x0

    aput-boolean p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setState(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;[Z)V

    :cond_0
    return-void
.end method

.method public setRefreshingLabel(Ljava/lang/CharSequence;)V
    .locals 1

    .line 496
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getLoadingLayoutProxy()Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;->setRefreshingLabel(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setRefreshingLabel(Ljava/lang/CharSequence;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V
    .locals 1

    .line 504
    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result v0

    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result p2

    invoke-virtual {p0, v0, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getLoadingLayoutProxy(ZZ)Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;->setRefreshingLabel(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setReleaseLabel(Ljava/lang/CharSequence;)V
    .locals 1

    .line 513
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->BOTH:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->setReleaseLabel(Ljava/lang/CharSequence;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V

    return-void
.end method

.method public setReleaseLabel(Ljava/lang/CharSequence;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V
    .locals 1

    .line 521
    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result v0

    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result p2

    invoke-virtual {p0, v0, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getLoadingLayoutProxy(ZZ)Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/ILoadingLayout;->setReleaseLabel(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setScrollAnimationInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 0

    .line 526
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollAnimationInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setScrollingWhileRefreshingEnabled(Z)V
    .locals 0

    .line 377
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mScrollingWhileRefreshingEnabled:Z

    return-void
.end method

.method public final setShowViewWhileRefreshing(Z)V
    .locals 0

    .line 531
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mShowViewWhileRefreshing:Z

    return-void
.end method

.method final varargs setState(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;[Z)V
    .locals 1

    .line 538
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    .line 543
    sget-object p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$4;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$State:[I

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;->ordinal()I

    move-result v0

    aget p1, p1, v0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 555
    aget-boolean p1, p2, p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->onRefreshing(Z)V

    goto :goto_0

    .line 551
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->onReleaseToRefresh()V

    goto :goto_0

    .line 548
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->onPullToRefresh()V

    goto :goto_0

    .line 545
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->onReset()V

    .line 563
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mOnPullEventListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnPullEventListener;

    if-eqz p1, :cond_4

    .line 564
    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mState:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-interface {p1, p0, p2, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnPullEventListener;->onPullEvent(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V

    :cond_4
    return-void
.end method

.method protected final smoothScrollTo(I)V
    .locals 2

    .line 989
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDuration()I

    move-result v0

    int-to-long v0, v0

    invoke-direct {p0, p1, v0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(IJ)V

    return-void
.end method

.method protected final smoothScrollTo(ILcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;)V
    .locals 8

    .line 1000
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDuration()I

    move-result v0

    int-to-long v3, v0

    const-wide/16 v5, 0x0

    move-object v1, p0

    move v2, p1

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(IJJLcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;)V

    return-void
.end method

.method protected final smoothScrollToLonger(I)V
    .locals 2

    .line 1010
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getPullToRefreshScrollDurationLonger()I

    move-result v0

    int-to-long v0, v0

    invoke-direct {p0, p1, v0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->smoothScrollTo(IJ)V

    return-void
.end method

.method protected updateUIForMode()V
    .locals 3

    .line 1020
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->getLoadingLayoutLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 1023
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne p0, v1, :cond_0

    .line 1024
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->removeView(Landroid/view/View;)V

    .line 1026
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showHeaderLoadingLayout()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1027
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mHeaderLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->addViewInternal(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1031
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne p0, v1, :cond_2

    .line 1032
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->removeView(Landroid/view/View;)V

    .line 1034
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->showFooterLoadingLayout()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1035
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mFooterLayout:Lcom/yanhua/femv2/ui/pulltorefresh/internal/LoadingLayout;

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->addViewInternal(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1039
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->refreshLoadingViewsSize()V

    .line 1043
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->BOTH:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;->PULL_FROM_START:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    :goto_0
    iput-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->mCurrentMode:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;

    return-void
.end method
