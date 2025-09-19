.class public Lio/rong/photoview/DefaultOnDoubleTapListener;
.super Ljava/lang/Object;
.source "DefaultOnDoubleTapListener.java"

# interfaces
.implements Landroid/view/GestureDetector$OnDoubleTapListener;


# instance fields
.field private photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;


# direct methods
.method public constructor <init>(Lio/rong/photoview/PhotoViewAttacher;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    invoke-virtual {p0, p1}, Lio/rong/photoview/DefaultOnDoubleTapListener;->setPhotoViewAttacher(Lio/rong/photoview/PhotoViewAttacher;)V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 74
    iget-object v0, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v1, 0x1

    .line 78
    :try_start_0
    invoke-virtual {v0}, Lio/rong/photoview/PhotoViewAttacher;->getScale()F

    move-result v0

    .line 79
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    .line 80
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 82
    iget-object v3, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lio/rong/photoview/PhotoViewAttacher;->getMediumScale()F

    move-result v3

    cmpg-float v3, v0, v3

    if-gez v3, :cond_1

    .line 83
    iget-object v0, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    iget-object v3, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lio/rong/photoview/PhotoViewAttacher;->getMediumScale()F

    move-result v3

    invoke-virtual {v0, v3, v2, p1, v1}, Lio/rong/photoview/PhotoViewAttacher;->setScale(FFFZ)V

    goto :goto_0

    .line 84
    :cond_1
    iget-object v3, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lio/rong/photoview/PhotoViewAttacher;->getMediumScale()F

    move-result v3

    cmpl-float v3, v0, v3

    if-ltz v3, :cond_2

    iget-object v3, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lio/rong/photoview/PhotoViewAttacher;->getMaximumScale()F

    move-result v3

    cmpg-float v0, v0, v3

    if-gez v0, :cond_2

    .line 85
    iget-object v0, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    iget-object v3, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lio/rong/photoview/PhotoViewAttacher;->getMaximumScale()F

    move-result v3

    invoke-virtual {v0, v3, v2, p1, v1}, Lio/rong/photoview/PhotoViewAttacher;->setScale(FFFZ)V

    goto :goto_0

    .line 87
    :cond_2
    iget-object v0, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    iget-object v3, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lio/rong/photoview/PhotoViewAttacher;->getMinimumScale()F

    move-result v3

    invoke-virtual {v0, v3, v2, p1, v1}, Lio/rong/photoview/PhotoViewAttacher;->setScale(FFFZ)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return v1
.end method

.method public onDoubleTapEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 39
    iget-object v0, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 42
    :cond_0
    invoke-virtual {v0}, Lio/rong/photoview/PhotoViewAttacher;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    .line 44
    iget-object v2, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v2}, Lio/rong/photoview/PhotoViewAttacher;->getOnPhotoTapListener()Lio/rong/photoview/PhotoViewAttacher$OnPhotoTapListener;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 45
    iget-object v2, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v2}, Lio/rong/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 48
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 53
    iget v3, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v3

    .line 54
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v1, v3

    .line 55
    iget v3, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, v3

    .line 56
    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr p1, v2

    .line 58
    iget-object v2, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v2}, Lio/rong/photoview/PhotoViewAttacher;->getOnPhotoTapListener()Lio/rong/photoview/PhotoViewAttacher$OnPhotoTapListener;

    move-result-object v2

    invoke-interface {v2, v0, v1, p1}, Lio/rong/photoview/PhotoViewAttacher$OnPhotoTapListener;->onPhotoTap(Landroid/view/View;FF)V

    const/4 p1, 0x1

    return p1

    .line 65
    :cond_1
    iget-object v2, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v2}, Lio/rong/photoview/PhotoViewAttacher;->getOnViewTapListener()Lio/rong/photoview/PhotoViewAttacher$OnViewTapListener;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 66
    iget-object v2, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    invoke-virtual {v2}, Lio/rong/photoview/PhotoViewAttacher;->getOnViewTapListener()Lio/rong/photoview/PhotoViewAttacher$OnViewTapListener;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {v2, v0, v3, p1}, Lio/rong/photoview/PhotoViewAttacher$OnViewTapListener;->onViewTap(Landroid/view/View;FF)V

    :cond_2
    return v1
.end method

.method public setPhotoViewAttacher(Lio/rong/photoview/PhotoViewAttacher;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lio/rong/photoview/DefaultOnDoubleTapListener;->photoViewAttacher:Lio/rong/photoview/PhotoViewAttacher;

    return-void
.end method
