.class final Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;
.super Ljava/util/TimerTask;
.source "InertiaTimerTask.java"


# instance fields
.field a:F

.field final loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

.field final velocityY:F


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/wheelview/LoopView;F)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    .line 21
    iput p2, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->velocityY:F

    const/high16 p1, 0x4f000000

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 27
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    const/4 v1, 0x0

    const/high16 v2, 0x4f000000

    cmpl-float v0, v0, v2

    if-nez v0, :cond_2

    .line 28
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->velocityY:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x44fa0000    # 2000.0f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    .line 29
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->velocityY:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 30
    iput v2, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    goto :goto_0

    :cond_0
    const/high16 v0, -0x3b060000    # -2000.0f

    .line 32
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    goto :goto_0

    .line 35
    :cond_1
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->velocityY:F

    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    .line 38
    :cond_2
    :goto_0
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x41a00000    # 20.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_3

    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_3

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->cancelFuture()V

    .line 40
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->handler:Landroid/os/Handler;

    const/16 v1, 0x7d0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void

    .line 43
    :cond_3
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float v0, v0, v3

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v0, v3

    float-to-int v0, v0

    .line 44
    iget-object v3, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    .line 45
    iget v4, v3, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    sub-int/2addr v4, v0

    iput v4, v3, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget-boolean v0, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->isLoop:Z

    if-nez v0, :cond_5

    .line 47
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget v0, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->lineSpacingMultiplier:F

    iget-object v3, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget v3, v3, Lcom/yanhua/femv2/ui/wheelview/LoopView;->maxTextHeight:I

    int-to-float v3, v3

    mul-float v0, v0, v3

    .line 48
    iget-object v3, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget v3, v3, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    iget-object v4, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget v4, v4, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    neg-int v4, v4

    int-to-float v4, v4

    mul-float v4, v4, v0

    float-to-int v4, v4

    if-gt v3, v4, :cond_4

    const/high16 v3, 0x42200000    # 40.0f

    .line 49
    iput v3, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    .line 50
    iget-object v3, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget v4, v3, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    neg-int v4, v4

    int-to-float v4, v4

    mul-float v4, v4, v0

    float-to-int v0, v4

    iput v0, v3, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    goto :goto_1

    .line 51
    :cond_4
    iget-object v3, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget v3, v3, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    iget-object v4, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget-object v4, v4, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    iget-object v5, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget v5, v5, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    mul-float v4, v4, v0

    float-to-int v4, v4

    if-lt v3, v4, :cond_5

    .line 52
    iget-object v3, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget-object v4, v3, Lcom/yanhua/femv2/ui/wheelview/LoopView;->items:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    iget-object v5, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget v5, v5, Lcom/yanhua/femv2/ui/wheelview/LoopView;->initPosition:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    mul-float v4, v4, v0

    float-to-int v0, v4

    iput v0, v3, Lcom/yanhua/femv2/ui/wheelview/LoopView;->totalScrollY:I

    const/high16 v0, -0x3de00000    # -40.0f

    .line 53
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    .line 56
    :cond_5
    :goto_1
    iget v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    cmpg-float v1, v0, v1

    if-gez v1, :cond_6

    add-float/2addr v0, v2

    .line 57
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    goto :goto_2

    :cond_6
    sub-float/2addr v0, v2

    .line 59
    iput v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->a:F

    .line 61
    :goto_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/wheelview/InertiaTimerTask;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iget-object v0, v0, Lcom/yanhua/femv2/ui/wheelview/LoopView;->handler:Landroid/os/Handler;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
