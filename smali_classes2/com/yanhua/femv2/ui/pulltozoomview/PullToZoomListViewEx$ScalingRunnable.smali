.class Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;
.super Ljava/lang/Object;
.source "PullToZoomListViewEx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ScalingRunnable"
.end annotation


# instance fields
.field protected mDuration:J

.field protected mIsFinished:Z

.field protected mScale:F

.field protected mStartTime:J

.field final synthetic this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;)V
    .locals 0

    .line 273
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 269
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mIsFinished:Z

    return-void
.end method


# virtual methods
.method public abortAnimation()V
    .locals 1

    const/4 v0, 0x1

    .line 277
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mIsFinished:Z

    return-void
.end method

.method public isFinished()Z
    .locals 1

    .line 281
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mIsFinished:Z

    return v0
.end method

.method public run()V
    .locals 6

    .line 285
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mZoomView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 288
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mIsFinished:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mScale:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_1

    .line 289
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    long-to-float v0, v0

    iget-wide v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mStartTime:J

    long-to-float v1, v1

    sub-float/2addr v0, v1

    iget-wide v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mDuration:J

    long-to-float v1, v1

    div-float/2addr v0, v1

    .line 290
    iget v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mScale:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v1, v2

    invoke-static {}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->access$000()Landroid/view/animation/Interpolator;

    move-result-object v4

    invoke-interface {v4, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    mul-float v3, v3, v0

    sub-float/2addr v1, v3

    .line 291
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->access$100(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 292
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->access$200()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ScalingRunnable --> f2 = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    cmpl-float v2, v1, v2

    if-lez v2, :cond_0

    .line 294
    iget-object v2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->access$300(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;)I

    move-result v2

    int-to-float v2, v2

    mul-float v1, v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 295
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->access$100(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 299
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mIsFinished:Z

    :cond_1
    return-void
.end method

.method public startAnimation(J)V
    .locals 2

    .line 305
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->mZoomView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 306
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mStartTime:J

    .line 307
    iput-wide p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mDuration:J

    .line 308
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->access$100(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getBottom()I

    move-result p1

    int-to-float p1, p1

    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    invoke-static {p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->access$300(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mScale:F

    const/4 p1, 0x0

    .line 309
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->mIsFinished:Z

    .line 310
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomListViewEx;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
