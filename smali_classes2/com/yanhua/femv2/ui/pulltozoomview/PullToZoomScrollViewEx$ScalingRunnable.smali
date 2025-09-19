.class Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;
.super Ljava/lang/Object;
.source "PullToZoomScrollViewEx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;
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

.field final synthetic this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 240
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mIsFinished:Z

    return-void
.end method


# virtual methods
.method public abortAnimation()V
    .locals 1

    const/4 v0, 0x1

    .line 248
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mIsFinished:Z

    return-void
.end method

.method public isFinished()Z
    .locals 1

    .line 252
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mIsFinished:Z

    return v0
.end method

.method public run()V
    .locals 6

    .line 256
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 259
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mIsFinished:Z

    if-nez v0, :cond_2

    iget v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mScale:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_2

    .line 260
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    long-to-float v0, v0

    iget-wide v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mStartTime:J

    long-to-float v1, v1

    sub-float/2addr v0, v1

    iget-wide v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mDuration:J

    long-to-float v1, v1

    div-float/2addr v0, v1

    .line 261
    iget v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mScale:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v1, v2

    invoke-static {}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$300()Landroid/view/animation/Interpolator;

    move-result-object v4

    invoke-interface {v4, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    mul-float v3, v3, v0

    sub-float/2addr v1, v3

    .line 262
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$200(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 263
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$000()Ljava/lang/String;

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

    if-lez v2, :cond_1

    .line 265
    iget-object v2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$100(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    float-to-int v2, v2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 266
    iget-object v2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$200(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$400(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 269
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 270
    iget-object v2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$100(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)I

    move-result v2

    int-to-float v2, v2

    mul-float v1, v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 271
    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    iget-object v1, v1, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 276
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mIsFinished:Z

    :cond_2
    return-void
.end method

.method public startAnimation(J)V
    .locals 2

    .line 282
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->mZoomView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 283
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mStartTime:J

    .line 284
    iput-wide p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mDuration:J

    .line 285
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$200(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getBottom()I

    move-result p1

    int-to-float p1, p1

    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-static {p2}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->access$100(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    iput p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mScale:F

    const/4 p1, 0x0

    .line 286
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->mIsFinished:Z

    .line 287
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$ScalingRunnable;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
