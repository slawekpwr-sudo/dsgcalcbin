.class Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "HelpDetailImageViewForLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$100(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;FF)V

    const/4 p1, 0x1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 14

    move-object v0, p0

    .line 97
    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$202(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;I)I

    .line 98
    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$302(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;I)I

    .line 100
    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$400(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/graphics/RectF;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    return v1

    .line 105
    :cond_0
    iget-object v2, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$200(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)I

    move-result v4

    .line 106
    iget-object v2, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$300(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)I

    move-result v5

    .line 108
    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 109
    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 111
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 112
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v13

    if-ne v4, v12, :cond_1

    if-eq v5, v13, :cond_2

    .line 118
    :cond_1
    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$500(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/widget/OverScroller;

    move-result-object v3

    const/4 v8, 0x0

    const/4 v10, 0x0

    move v9, v12

    move v11, v13

    invoke-virtual/range {v3 .. v13}, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V

    .line 121
    :cond_2
    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$600(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/animation/ValueAnimator;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$600(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 122
    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$600(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->end()V

    .line 124
    :cond_3
    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ObjectAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$602(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 125
    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$600(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/animation/ValueAnimator;

    move-result-object v1

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 126
    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$600(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/animation/ValueAnimator;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2$1;-><init>(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 144
    iget-object v1, v0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$600(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    .line 145
    invoke-super/range {p0 .. p4}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result v1

    return v1

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 82
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    neg-float p2, p3

    neg-float p3, p4

    invoke-static {p1, p2, p3}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$000(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;FF)V

    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 151
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$700(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/view/View$OnClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 152
    iget-object p1, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;->access$700(Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;)Landroid/view/View$OnClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal$2;->this$0:Lcom/yanhua/femv2/ui/HelpDetailImageViewForLocal;

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
