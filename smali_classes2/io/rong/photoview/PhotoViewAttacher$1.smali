.class Lio/rong/photoview/PhotoViewAttacher$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "PhotoViewAttacher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/photoview/PhotoViewAttacher;-><init>(Landroid/widget/ImageView;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/photoview/PhotoViewAttacher;


# direct methods
.method constructor <init>(Lio/rong/photoview/PhotoViewAttacher;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lio/rong/photoview/PhotoViewAttacher$1;->this$0:Lio/rong/photoview/PhotoViewAttacher;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 3

    .line 197
    iget-object v0, p0, Lio/rong/photoview/PhotoViewAttacher$1;->this$0:Lio/rong/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lio/rong/photoview/PhotoViewAttacher;->access$100(Lio/rong/photoview/PhotoViewAttacher;)Lio/rong/photoview/PhotoViewAttacher$OnSingleFlingListener;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 198
    iget-object v0, p0, Lio/rong/photoview/PhotoViewAttacher$1;->this$0:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lio/rong/photoview/PhotoViewAttacher;->getScale()F

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    return v1

    .line 202
    :cond_0
    invoke-static {p1}, Landroid/support/v4/view/MotionEventCompat;->getPointerCount(Landroid/view/MotionEvent;)I

    move-result v0

    sget v2, Lio/rong/photoview/PhotoViewAttacher;->SINGLE_TOUCH:I

    if-gt v0, v2, :cond_2

    .line 203
    invoke-static {p2}, Landroid/support/v4/view/MotionEventCompat;->getPointerCount(Landroid/view/MotionEvent;)I

    move-result v0

    sget v2, Lio/rong/photoview/PhotoViewAttacher;->SINGLE_TOUCH:I

    if-le v0, v2, :cond_1

    goto :goto_0

    .line 207
    :cond_1
    iget-object v0, p0, Lio/rong/photoview/PhotoViewAttacher$1;->this$0:Lio/rong/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lio/rong/photoview/PhotoViewAttacher;->access$100(Lio/rong/photoview/PhotoViewAttacher;)Lio/rong/photoview/PhotoViewAttacher$OnSingleFlingListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Lio/rong/photoview/PhotoViewAttacher$OnSingleFlingListener;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    return v1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 1

    .line 189
    iget-object p1, p0, Lio/rong/photoview/PhotoViewAttacher$1;->this$0:Lio/rong/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lio/rong/photoview/PhotoViewAttacher;->access$000(Lio/rong/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 190
    iget-object p1, p0, Lio/rong/photoview/PhotoViewAttacher$1;->this$0:Lio/rong/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lio/rong/photoview/PhotoViewAttacher;->access$000(Lio/rong/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;

    move-result-object p1

    iget-object v0, p0, Lio/rong/photoview/PhotoViewAttacher$1;->this$0:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lio/rong/photoview/PhotoViewAttacher;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z

    :cond_0
    return-void
.end method
