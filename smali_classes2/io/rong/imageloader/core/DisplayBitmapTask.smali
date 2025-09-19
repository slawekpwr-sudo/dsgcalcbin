.class final Lio/rong/imageloader/core/DisplayBitmapTask;
.super Ljava/lang/Object;
.source "DisplayBitmapTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final LOG_DISPLAY_IMAGE_IN_IMAGEAWARE:Ljava/lang/String; = "Display image in ImageAware (loaded from %1$s) [%2$s]"

.field private static final LOG_TASK_CANCELLED_IMAGEAWARE_COLLECTED:Ljava/lang/String; = "ImageAware was collected by GC. Task is cancelled. [%s]"

.field private static final LOG_TASK_CANCELLED_IMAGEAWARE_REUSED:Ljava/lang/String; = "ImageAware is reused for another image. Task is cancelled. [%s]"


# instance fields
.field private final bitmap:Landroid/graphics/Bitmap;

.field private final displayer:Lio/rong/imageloader/core/display/BitmapDisplayer;

.field private final engine:Lio/rong/imageloader/core/ImageLoaderEngine;

.field private final imageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

.field private final imageUri:Ljava/lang/String;

.field private final listener:Lio/rong/imageloader/core/listener/ImageLoadingListener;

.field private final loadedFrom:Lio/rong/imageloader/core/assist/LoadedFrom;

.field private final memoryCacheKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;Lio/rong/imageloader/core/ImageLoadingInfo;Lio/rong/imageloader/core/ImageLoaderEngine;Lio/rong/imageloader/core/assist/LoadedFrom;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->bitmap:Landroid/graphics/Bitmap;

    .line 51
    iget-object p1, p2, Lio/rong/imageloader/core/ImageLoadingInfo;->uri:Ljava/lang/String;

    iput-object p1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageUri:Ljava/lang/String;

    .line 52
    iget-object p1, p2, Lio/rong/imageloader/core/ImageLoadingInfo;->imageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    iput-object p1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    .line 53
    iget-object p1, p2, Lio/rong/imageloader/core/ImageLoadingInfo;->memoryCacheKey:Ljava/lang/String;

    iput-object p1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->memoryCacheKey:Ljava/lang/String;

    .line 54
    iget-object p1, p2, Lio/rong/imageloader/core/ImageLoadingInfo;->options:Lio/rong/imageloader/core/DisplayImageOptions;

    invoke-virtual {p1}, Lio/rong/imageloader/core/DisplayImageOptions;->getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->displayer:Lio/rong/imageloader/core/display/BitmapDisplayer;

    .line 55
    iget-object p1, p2, Lio/rong/imageloader/core/ImageLoadingInfo;->listener:Lio/rong/imageloader/core/listener/ImageLoadingListener;

    iput-object p1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->listener:Lio/rong/imageloader/core/listener/ImageLoadingListener;

    .line 56
    iput-object p3, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    .line 57
    iput-object p4, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->loadedFrom:Lio/rong/imageloader/core/assist/LoadedFrom;

    return-void
.end method

.method private isViewWasReused()Z
    .locals 2

    .line 78
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    iget-object v1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/ImageLoaderEngine;->getLoadingUriForView(Lio/rong/imageloader/core/imageaware/ImageAware;)Ljava/lang/String;

    move-result-object v0

    .line 79
    iget-object v1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->memoryCacheKey:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 62
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    invoke-interface {v0}, Lio/rong/imageloader/core/imageaware/ImageAware;->isCollected()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    new-array v0, v2, [Ljava/lang/Object;

    .line 63
    iget-object v2, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->memoryCacheKey:Ljava/lang/String;

    aput-object v2, v0, v1

    const-string v1, "ImageAware was collected by GC. Task is cancelled. [%s]"

    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 64
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->listener:Lio/rong/imageloader/core/listener/ImageLoadingListener;

    iget-object v1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageUri:Ljava/lang/String;

    iget-object v2, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    invoke-interface {v2}, Lio/rong/imageloader/core/imageaware/ImageAware;->getWrappedView()Landroid/view/View;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lio/rong/imageloader/core/listener/ImageLoadingListener;->onLoadingCancelled(Ljava/lang/String;Landroid/view/View;)V

    goto :goto_0

    .line 65
    :cond_0
    invoke-direct {p0}, Lio/rong/imageloader/core/DisplayBitmapTask;->isViewWasReused()Z

    move-result v0

    if-eqz v0, :cond_1

    new-array v0, v2, [Ljava/lang/Object;

    .line 66
    iget-object v2, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->memoryCacheKey:Ljava/lang/String;

    aput-object v2, v0, v1

    const-string v1, "ImageAware is reused for another image. Task is cancelled. [%s]"

    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 67
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->listener:Lio/rong/imageloader/core/listener/ImageLoadingListener;

    iget-object v1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageUri:Ljava/lang/String;

    iget-object v2, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    invoke-interface {v2}, Lio/rong/imageloader/core/imageaware/ImageAware;->getWrappedView()Landroid/view/View;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lio/rong/imageloader/core/listener/ImageLoadingListener;->onLoadingCancelled(Ljava/lang/String;Landroid/view/View;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 69
    iget-object v3, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->loadedFrom:Lio/rong/imageloader/core/assist/LoadedFrom;

    aput-object v3, v0, v1

    iget-object v1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->memoryCacheKey:Ljava/lang/String;

    aput-object v1, v0, v2

    const-string v1, "Display image in ImageAware (loaded from %1$s) [%2$s]"

    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 70
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->displayer:Lio/rong/imageloader/core/display/BitmapDisplayer;

    iget-object v1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->bitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    iget-object v3, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->loadedFrom:Lio/rong/imageloader/core/assist/LoadedFrom;

    invoke-interface {v0, v1, v2, v3}, Lio/rong/imageloader/core/display/BitmapDisplayer;->display(Landroid/graphics/Bitmap;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/LoadedFrom;)V

    .line 71
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    iget-object v1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/ImageLoaderEngine;->cancelDisplayTaskFor(Lio/rong/imageloader/core/imageaware/ImageAware;)V

    .line 72
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->listener:Lio/rong/imageloader/core/listener/ImageLoadingListener;

    iget-object v1, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageUri:Ljava/lang/String;

    iget-object v2, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->imageAware:Lio/rong/imageloader/core/imageaware/ImageAware;

    invoke-interface {v2}, Lio/rong/imageloader/core/imageaware/ImageAware;->getWrappedView()Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imageloader/core/DisplayBitmapTask;->bitmap:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1, v2, v3}, Lio/rong/imageloader/core/listener/ImageLoadingListener;->onLoadingComplete(Ljava/lang/String;Landroid/view/View;Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method
