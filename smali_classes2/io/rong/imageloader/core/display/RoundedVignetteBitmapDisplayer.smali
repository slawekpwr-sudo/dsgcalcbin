.class public Lio/rong/imageloader/core/display/RoundedVignetteBitmapDisplayer;
.super Lio/rong/imageloader/core/display/RoundedBitmapDisplayer;
.source "RoundedVignetteBitmapDisplayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imageloader/core/display/RoundedVignetteBitmapDisplayer$RoundedVignetteDrawable;
    }
.end annotation


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Lio/rong/imageloader/core/display/RoundedBitmapDisplayer;-><init>(II)V

    return-void
.end method


# virtual methods
.method public display(Landroid/graphics/Bitmap;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/LoadedFrom;)V
    .locals 2

    .line 46
    instance-of p3, p2, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    if-eqz p3, :cond_0

    .line 50
    new-instance p3, Lio/rong/imageloader/core/display/RoundedVignetteBitmapDisplayer$RoundedVignetteDrawable;

    iget v0, p0, Lio/rong/imageloader/core/display/RoundedVignetteBitmapDisplayer;->cornerRadius:I

    iget v1, p0, Lio/rong/imageloader/core/display/RoundedVignetteBitmapDisplayer;->margin:I

    invoke-direct {p3, p1, v0, v1}, Lio/rong/imageloader/core/display/RoundedVignetteBitmapDisplayer$RoundedVignetteDrawable;-><init>(Landroid/graphics/Bitmap;II)V

    invoke-interface {p2, p3}, Lio/rong/imageloader/core/imageaware/ImageAware;->setImageDrawable(Landroid/graphics/drawable/Drawable;)Z

    return-void

    .line 47
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "ImageAware should wrap ImageView. ImageViewAware is expected."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
