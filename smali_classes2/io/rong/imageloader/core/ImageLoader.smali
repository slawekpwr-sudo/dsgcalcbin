.class public Lio/rong/imageloader/core/ImageLoader;
.super Ljava/lang/Object;
.source "ImageLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imageloader/core/ImageLoader$SyncImageLoadingListener;
    }
.end annotation


# static fields
.field private static final ERROR_INIT_CONFIG_WITH_NULL:Ljava/lang/String; = "ImageLoader configuration can not be initialized with null"

.field private static final ERROR_NOT_INIT:Ljava/lang/String; = "ImageLoader must be init with configuration before using"

.field private static final ERROR_WRONG_ARGUMENTS:Ljava/lang/String; = "Wrong arguments were passed to displayImage() method (ImageView reference must not be null)"

.field static final LOG_DESTROY:Ljava/lang/String; = "Destroy ImageLoader"

.field static final LOG_INIT_CONFIG:Ljava/lang/String; = "Initialize ImageLoader with configuration"

.field static final LOG_LOAD_IMAGE_FROM_MEMORY_CACHE:Ljava/lang/String; = "Load image from memory cache [%s]"

.field public static final TAG:Ljava/lang/String;

.field private static final WARNING_RE_INIT_CONFIG:Ljava/lang/String; = "Try to initialize ImageLoader which had already been initialized before. To re-init ImageLoader with new configuration call ImageLoader.destroy() at first."

.field private static volatile instance:Lio/rong/imageloader/core/ImageLoader;


# instance fields
.field private configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

.field private defaultListener:Lio/rong/imageloader/core/listener/ImageLoadingListener;

.field private engine:Lio/rong/imageloader/core/ImageLoaderEngine;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    const-class v0, Lio/rong/imageloader/core/ImageLoader;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/rong/imageloader/core/ImageLoader;->TAG:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>()V
    .locals 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Lio/rong/imageloader/core/listener/SimpleImageLoadingListener;

    invoke-direct {v0}, Lio/rong/imageloader/core/listener/SimpleImageLoadingListener;-><init>()V

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->defaultListener:Lio/rong/imageloader/core/listener/ImageLoadingListener;

    return-void
.end method

.method private checkConfiguration()V
    .locals 2

    .line 624
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    if-eqz v0, :cond_0

    return-void

    .line 625
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "ImageLoader must be init with configuration before using"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static defineHandler(Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/os/Handler;
    .locals 2

    .line 800
    invoke-virtual {p0}, Lio/rong/imageloader/core/DisplayImageOptions;->getHandler()Landroid/os/Handler;

    move-result-object v0

    .line 801
    invoke-virtual {p0}, Lio/rong/imageloader/core/DisplayImageOptions;->isSyncLoading()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    .line 803
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p0, v1, :cond_1

    .line 804
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    :cond_1
    :goto_0
    return-object v0
.end method

.method public static getInstance()Lio/rong/imageloader/core/ImageLoader;
    .locals 2

    .line 71
    sget-object v0, Lio/rong/imageloader/core/ImageLoader;->instance:Lio/rong/imageloader/core/ImageLoader;

    if-nez v0, :cond_1

    .line 72
    const-class v0, Lio/rong/imageloader/core/ImageLoader;

    monitor-enter v0

    .line 73
    :try_start_0
    sget-object v1, Lio/rong/imageloader/core/ImageLoader;->instance:Lio/rong/imageloader/core/ImageLoader;

    if-nez v1, :cond_0

    .line 74
    new-instance v1, Lio/rong/imageloader/core/ImageLoader;

    invoke-direct {v1}, Lio/rong/imageloader/core/ImageLoader;-><init>()V

    sput-object v1, Lio/rong/imageloader/core/ImageLoader;->instance:Lio/rong/imageloader/core/ImageLoader;

    .line 76
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 78
    :cond_1
    :goto_0
    sget-object v0, Lio/rong/imageloader/core/ImageLoader;->instance:Lio/rong/imageloader/core/ImageLoader;

    return-object v0
.end method


# virtual methods
.method public cancelDisplayTask(Landroid/widget/ImageView;)V
    .locals 2

    .line 730
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    new-instance v1, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v1, p1}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/ImageLoaderEngine;->cancelDisplayTaskFor(Lio/rong/imageloader/core/imageaware/ImageAware;)V

    return-void
.end method

.method public cancelDisplayTask(Lio/rong/imageloader/core/imageaware/ImageAware;)V
    .locals 1

    .line 720
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/ImageLoaderEngine;->cancelDisplayTaskFor(Lio/rong/imageloader/core/imageaware/ImageAware;)V

    return-void
.end method

.method public clearDiscCache()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 683
    invoke-virtual {p0}, Lio/rong/imageloader/core/ImageLoader;->clearDiskCache()V

    return-void
.end method

.method public clearDiskCache()V
    .locals 1

    .line 692
    invoke-direct {p0}, Lio/rong/imageloader/core/ImageLoader;->checkConfiguration()V

    .line 693
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object v0, v0, Lio/rong/imageloader/core/ImageLoaderConfiguration;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    invoke-interface {v0}, Lio/rong/imageloader/cache/disc/DiskCache;->clear()V

    return-void
.end method

.method public clearMemoryCache()V
    .locals 1

    .line 650
    invoke-direct {p0}, Lio/rong/imageloader/core/ImageLoader;->checkConfiguration()V

    .line 651
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object v0, v0, Lio/rong/imageloader/core/ImageLoaderConfiguration;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    invoke-interface {v0}, Lio/rong/imageloader/cache/memory/MemoryCache;->clear()V

    return-void
.end method

.method public denyNetworkDownloads(Z)V
    .locals 1

    .line 744
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/ImageLoaderEngine;->denyNetworkDownloads(Z)V

    return-void
.end method

.method public destroy()V
    .locals 2

    .line 792
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Destroy ImageLoader"

    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 793
    :cond_0
    invoke-virtual {p0}, Lio/rong/imageloader/core/ImageLoader;->stop()V

    .line 794
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object v0, v0, Lio/rong/imageloader/core/ImageLoaderConfiguration;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    invoke-interface {v0}, Lio/rong/imageloader/cache/disc/DiskCache;->close()V

    const/4 v0, 0x0

    .line 795
    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    .line 796
    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    return-void
.end method

.method public displayImage(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 6

    .line 328
    new-instance v2, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v2, p2}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lio/rong/imageloader/core/DisplayImageOptions;)V
    .locals 6

    .line 360
    new-instance v2, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v2, p2}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 397
    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V
    .locals 6

    .line 422
    new-instance v2, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v2, p2}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    move-object v0, p0

    move-object v1, p1

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lio/rong/imageloader/core/assist/ImageSize;)V
    .locals 7

    .line 343
    new-instance v2, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v2, p2}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p3

    invoke-virtual/range {v0 .. v6}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lio/rong/imageloader/core/listener/ImageLoadingListener;)V
    .locals 6

    .line 377
    new-instance v2, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v2, p2}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p3

    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;)V
    .locals 6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 126
    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 162
    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V
    .locals 9

    .line 236
    invoke-direct {p0}, Lio/rong/imageloader/core/ImageLoader;->checkConfiguration()V

    if-eqz p2, :cond_e

    if-nez p5, :cond_0

    .line 241
    iget-object p5, p0, Lio/rong/imageloader/core/ImageLoader;->defaultListener:Lio/rong/imageloader/core/listener/ImageLoadingListener;

    :cond_0
    move-object v6, p5

    if-nez p3, :cond_1

    .line 244
    iget-object p3, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object p3, p3, Lio/rong/imageloader/core/ImageLoaderConfiguration;->defaultDisplayImageOptions:Lio/rong/imageloader/core/DisplayImageOptions;

    .line 247
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p5

    const/4 v0, 0x0

    if-eqz p5, :cond_5

    .line 248
    iget-object p4, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    invoke-virtual {p4, p2}, Lio/rong/imageloader/core/ImageLoaderEngine;->cancelDisplayTaskFor(Lio/rong/imageloader/core/imageaware/ImageAware;)V

    .line 249
    invoke-interface {p2}, Lio/rong/imageloader/core/imageaware/ImageAware;->getWrappedView()Landroid/view/View;

    move-result-object p4

    invoke-interface {v6, p1, p4}, Lio/rong/imageloader/core/listener/ImageLoadingListener;->onLoadingStarted(Ljava/lang/String;Landroid/view/View;)V

    .line 250
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->shouldShowImageForEmptyUri()Z

    move-result p4

    if-eqz p4, :cond_3

    .line 251
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object p4

    if-eqz p4, :cond_2

    .line 252
    iget-object p4, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object p4, p4, Lio/rong/imageloader/core/ImageLoaderConfiguration;->resources:Landroid/content/res/Resources;

    invoke-virtual {p3, p4}, Lio/rong/imageloader/core/DisplayImageOptions;->getImageForEmptyUri(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-virtual {p3, p4}, Lio/rong/imageloader/core/DisplayImageOptions;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p4

    if-eqz p4, :cond_4

    .line 254
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object p3

    sget-object p5, Lio/rong/imageloader/core/assist/LoadedFrom;->DISC_CACHE:Lio/rong/imageloader/core/assist/LoadedFrom;

    invoke-interface {p3, p4, p2, p5}, Lio/rong/imageloader/core/display/BitmapDisplayer;->display(Landroid/graphics/Bitmap;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/LoadedFrom;)V

    goto :goto_0

    .line 256
    :cond_2
    iget-object p4, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object p4, p4, Lio/rong/imageloader/core/ImageLoaderConfiguration;->resources:Landroid/content/res/Resources;

    invoke-virtual {p3, p4}, Lio/rong/imageloader/core/DisplayImageOptions;->getImageForEmptyUri(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-interface {p2, p3}, Lio/rong/imageloader/core/imageaware/ImageAware;->setImageDrawable(Landroid/graphics/drawable/Drawable;)Z

    goto :goto_0

    .line 259
    :cond_3
    invoke-interface {p2, v0}, Lio/rong/imageloader/core/imageaware/ImageAware;->setImageDrawable(Landroid/graphics/drawable/Drawable;)Z

    .line 261
    :cond_4
    :goto_0
    invoke-interface {p2}, Lio/rong/imageloader/core/imageaware/ImageAware;->getWrappedView()Landroid/view/View;

    move-result-object p2

    invoke-interface {v6, p1, p2, v0}, Lio/rong/imageloader/core/listener/ImageLoadingListener;->onLoadingComplete(Ljava/lang/String;Landroid/view/View;Landroid/graphics/Bitmap;)V

    return-void

    :cond_5
    if-nez p4, :cond_6

    .line 266
    iget-object p4, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    invoke-virtual {p4}, Lio/rong/imageloader/core/ImageLoaderConfiguration;->getMaxImageSize()Lio/rong/imageloader/core/assist/ImageSize;

    move-result-object p4

    invoke-static {p2, p4}, Lio/rong/imageloader/utils/ImageSizeUtils;->defineTargetSizeForView(Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/ImageSize;)Lio/rong/imageloader/core/assist/ImageSize;

    move-result-object p4

    :cond_6
    move-object v3, p4

    .line 268
    invoke-static {p1, v3}, Lio/rong/imageloader/utils/MemoryCacheUtils;->generateKey(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;)Ljava/lang/String;

    move-result-object v4

    .line 269
    iget-object p4, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    invoke-virtual {p4, p2, v4}, Lio/rong/imageloader/core/ImageLoaderEngine;->prepareDisplayTaskFor(Lio/rong/imageloader/core/imageaware/ImageAware;Ljava/lang/String;)V

    .line 271
    invoke-interface {p2}, Lio/rong/imageloader/core/imageaware/ImageAware;->getWrappedView()Landroid/view/View;

    move-result-object p4

    invoke-interface {v6, p1, p4}, Lio/rong/imageloader/core/listener/ImageLoadingListener;->onLoadingStarted(Ljava/lang/String;Landroid/view/View;)V

    .line 273
    iget-object p4, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object p4, p4, Lio/rong/imageloader/core/ImageLoaderConfiguration;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    invoke-interface {p4, v4}, Lio/rong/imageloader/cache/memory/MemoryCache;->get(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p4

    if-eqz p4, :cond_9

    .line 274
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p5

    if-nez p5, :cond_9

    const/4 p5, 0x1

    new-array p5, p5, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object v4, p5, v0

    const-string v0, "Load image from memory cache [%s]"

    .line 275
    invoke-static {v0, p5}, Lio/rong/imageloader/utils/L;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 277
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->shouldPostProcess()Z

    move-result p5

    if-eqz p5, :cond_8

    .line 278
    new-instance p5, Lio/rong/imageloader/core/ImageLoadingInfo;

    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    .line 279
    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/ImageLoaderEngine;->getLockForUri(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v8

    move-object v0, p5

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    move-object v7, p6

    invoke-direct/range {v0 .. v8}, Lio/rong/imageloader/core/ImageLoadingInfo;-><init>(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/ImageSize;Ljava/lang/String;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;Ljava/util/concurrent/locks/ReentrantLock;)V

    .line 280
    new-instance p1, Lio/rong/imageloader/core/ProcessAndDisplayImageTask;

    iget-object p2, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    .line 281
    invoke-static {p3}, Lio/rong/imageloader/core/ImageLoader;->defineHandler(Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/os/Handler;

    move-result-object p6

    invoke-direct {p1, p2, p4, p5, p6}, Lio/rong/imageloader/core/ProcessAndDisplayImageTask;-><init>(Lio/rong/imageloader/core/ImageLoaderEngine;Landroid/graphics/Bitmap;Lio/rong/imageloader/core/ImageLoadingInfo;Landroid/os/Handler;)V

    .line 282
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->isSyncLoading()Z

    move-result p2

    if-eqz p2, :cond_7

    .line 283
    invoke-virtual {p1}, Lio/rong/imageloader/core/ProcessAndDisplayImageTask;->run()V

    goto/16 :goto_2

    .line 285
    :cond_7
    iget-object p2, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    invoke-virtual {p2, p1}, Lio/rong/imageloader/core/ImageLoaderEngine;->submit(Lio/rong/imageloader/core/ProcessAndDisplayImageTask;)V

    goto/16 :goto_2

    .line 288
    :cond_8
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object p3

    sget-object p5, Lio/rong/imageloader/core/assist/LoadedFrom;->MEMORY_CACHE:Lio/rong/imageloader/core/assist/LoadedFrom;

    invoke-interface {p3, p4, p2, p5}, Lio/rong/imageloader/core/display/BitmapDisplayer;->display(Landroid/graphics/Bitmap;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/LoadedFrom;)V

    .line 289
    invoke-interface {p2}, Lio/rong/imageloader/core/imageaware/ImageAware;->getWrappedView()Landroid/view/View;

    move-result-object p2

    invoke-interface {v6, p1, p2, p4}, Lio/rong/imageloader/core/listener/ImageLoadingListener;->onLoadingComplete(Ljava/lang/String;Landroid/view/View;Landroid/graphics/Bitmap;)V

    goto :goto_2

    .line 292
    :cond_9
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->shouldShowImageOnLoading()Z

    move-result p4

    if-eqz p4, :cond_b

    .line 293
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object p4

    if-eqz p4, :cond_a

    .line 294
    iget-object p4, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object p4, p4, Lio/rong/imageloader/core/ImageLoaderConfiguration;->resources:Landroid/content/res/Resources;

    invoke-virtual {p3, p4}, Lio/rong/imageloader/core/DisplayImageOptions;->getImageOnLoading(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-virtual {p3, p4}, Lio/rong/imageloader/core/DisplayImageOptions;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p4

    if-eqz p4, :cond_c

    .line 296
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object p5

    sget-object v0, Lio/rong/imageloader/core/assist/LoadedFrom;->DISC_CACHE:Lio/rong/imageloader/core/assist/LoadedFrom;

    invoke-interface {p5, p4, p2, v0}, Lio/rong/imageloader/core/display/BitmapDisplayer;->display(Landroid/graphics/Bitmap;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/LoadedFrom;)V

    goto :goto_1

    .line 298
    :cond_a
    iget-object p4, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object p4, p4, Lio/rong/imageloader/core/ImageLoaderConfiguration;->resources:Landroid/content/res/Resources;

    invoke-virtual {p3, p4}, Lio/rong/imageloader/core/DisplayImageOptions;->getImageOnLoading(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-interface {p2, p4}, Lio/rong/imageloader/core/imageaware/ImageAware;->setImageDrawable(Landroid/graphics/drawable/Drawable;)Z

    goto :goto_1

    .line 300
    :cond_b
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->isResetViewBeforeLoading()Z

    move-result p4

    if-eqz p4, :cond_c

    .line 301
    invoke-interface {p2, v0}, Lio/rong/imageloader/core/imageaware/ImageAware;->setImageDrawable(Landroid/graphics/drawable/Drawable;)Z

    .line 304
    :cond_c
    :goto_1
    new-instance p4, Lio/rong/imageloader/core/ImageLoadingInfo;

    iget-object p5, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    .line 305
    invoke-virtual {p5, p1}, Lio/rong/imageloader/core/ImageLoaderEngine;->getLockForUri(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v8

    move-object v0, p4

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    move-object v7, p6

    invoke-direct/range {v0 .. v8}, Lio/rong/imageloader/core/ImageLoadingInfo;-><init>(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/ImageSize;Ljava/lang/String;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;Ljava/util/concurrent/locks/ReentrantLock;)V

    .line 306
    new-instance p1, Lio/rong/imageloader/core/LoadAndDisplayImageTask;

    iget-object p2, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    .line 307
    invoke-static {p3}, Lio/rong/imageloader/core/ImageLoader;->defineHandler(Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/os/Handler;

    move-result-object p5

    invoke-direct {p1, p2, p4, p5}, Lio/rong/imageloader/core/LoadAndDisplayImageTask;-><init>(Lio/rong/imageloader/core/ImageLoaderEngine;Lio/rong/imageloader/core/ImageLoadingInfo;Landroid/os/Handler;)V

    .line 308
    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions;->isSyncLoading()Z

    move-result p2

    if-eqz p2, :cond_d

    .line 309
    invoke-virtual {p1}, Lio/rong/imageloader/core/LoadAndDisplayImageTask;->run()V

    goto :goto_2

    .line 311
    :cond_d
    iget-object p2, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    invoke-virtual {p2, p1}, Lio/rong/imageloader/core/ImageLoaderEngine;->submit(Lio/rong/imageloader/core/LoadAndDisplayImageTask;)V

    :goto_2
    return-void

    .line 238
    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Wrong arguments were passed to displayImage() method (ImageView reference must not be null)"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 183
    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V
    .locals 7

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move-object v6, p5

    .line 209
    invoke-virtual/range {v0 .. v6}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/listener/ImageLoadingListener;)V
    .locals 6

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    .line 144
    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public getDiscCache()Lio/rong/imageloader/cache/disc/DiskCache;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 662
    invoke-virtual {p0}, Lio/rong/imageloader/core/ImageLoader;->getDiskCache()Lio/rong/imageloader/cache/disc/DiskCache;

    move-result-object v0

    return-object v0
.end method

.method public getDiskCache()Lio/rong/imageloader/cache/disc/DiskCache;
    .locals 1

    .line 671
    invoke-direct {p0}, Lio/rong/imageloader/core/ImageLoader;->checkConfiguration()V

    .line 672
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object v0, v0, Lio/rong/imageloader/core/ImageLoaderConfiguration;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    return-object v0
.end method

.method public getLoadingUriForView(Landroid/widget/ImageView;)Ljava/lang/String;
    .locals 2

    .line 709
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    new-instance v1, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v1, p1}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/ImageLoaderEngine;->getLoadingUriForView(Lio/rong/imageloader/core/imageaware/ImageAware;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getLoadingUriForView(Lio/rong/imageloader/core/imageaware/ImageAware;)Ljava/lang/String;
    .locals 1

    .line 701
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/ImageLoaderEngine;->getLoadingUriForView(Lio/rong/imageloader/core/imageaware/ImageAware;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getMemoryCache()Lio/rong/imageloader/cache/memory/MemoryCache;
    .locals 1

    .line 640
    invoke-direct {p0}, Lio/rong/imageloader/core/ImageLoader;->checkConfiguration()V

    .line 641
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object v0, v0, Lio/rong/imageloader/core/ImageLoaderConfiguration;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    return-object v0
.end method

.method public handleSlowNetwork(Z)V
    .locals 1

    .line 755
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/ImageLoaderEngine;->handleSlowNetwork(Z)V

    return-void
.end method

.method public declared-synchronized init(Lio/rong/imageloader/core/ImageLoaderConfiguration;)V
    .locals 2

    monitor-enter p0

    if-eqz p1, :cond_1

    .line 96
    :try_start_0
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "Initialize ImageLoader with configuration"

    new-array v1, v1, [Ljava/lang/Object;

    .line 97
    invoke-static {v0, v1}, Lio/rong/imageloader/utils/L;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 98
    new-instance v0, Lio/rong/imageloader/core/ImageLoaderEngine;

    invoke-direct {v0, p1}, Lio/rong/imageloader/core/ImageLoaderEngine;-><init>(Lio/rong/imageloader/core/ImageLoaderConfiguration;)V

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    .line 99
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    goto :goto_0

    :cond_0
    const-string p1, "Try to initialize ImageLoader which had already been initialized before. To re-init ImageLoader with new configuration call ImageLoader.destroy() at first."

    new-array v0, v1, [Ljava/lang/Object;

    .line 101
    invoke-static {p1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    .line 94
    :cond_1
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "ImageLoader configuration can not be initialized with null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public isInited()Z
    .locals 1

    .line 110
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public loadImage(Ljava/lang/String;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;)V
    .locals 6

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    .line 476
    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->loadImage(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public loadImage(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 501
    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->loadImage(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public loadImage(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V
    .locals 6

    .line 531
    invoke-direct {p0}, Lio/rong/imageloader/core/ImageLoader;->checkConfiguration()V

    if-nez p2, :cond_0

    .line 533
    iget-object p2, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    invoke-virtual {p2}, Lio/rong/imageloader/core/ImageLoaderConfiguration;->getMaxImageSize()Lio/rong/imageloader/core/assist/ImageSize;

    move-result-object p2

    :cond_0
    if-nez p3, :cond_1

    .line 536
    iget-object p3, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object p3, p3, Lio/rong/imageloader/core/ImageLoaderConfiguration;->defaultDisplayImageOptions:Lio/rong/imageloader/core/DisplayImageOptions;

    :cond_1
    move-object v3, p3

    .line 539
    new-instance v2, Lio/rong/imageloader/core/imageaware/NonViewAware;

    sget-object p3, Lio/rong/imageloader/core/assist/ViewScaleType;->CROP:Lio/rong/imageloader/core/assist/ViewScaleType;

    invoke-direct {v2, p1, p2, p3}, Lio/rong/imageloader/core/imageaware/NonViewAware;-><init>(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/assist/ViewScaleType;)V

    move-object v0, p0

    move-object v1, p1

    move-object v4, p4

    move-object v5, p5

    .line 540
    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public loadImage(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/listener/ImageLoadingListener;)V
    .locals 6

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    .line 457
    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->loadImage(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public loadImage(Ljava/lang/String;Lio/rong/imageloader/core/listener/ImageLoadingListener;)V
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    .line 437
    invoke-virtual/range {v0 .. v5}, Lio/rong/imageloader/core/ImageLoader;->loadImage(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public loadImageSync(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    .line 555
    invoke-virtual {p0, p1, v0, v0}, Lio/rong/imageloader/core/ImageLoader;->loadImageSync(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public loadImageSync(Ljava/lang/String;Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    .line 571
    invoke-virtual {p0, p1, v0, p2}, Lio/rong/imageloader/core/ImageLoader;->loadImageSync(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public loadImageSync(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    .line 589
    invoke-virtual {p0, p1, p2, v0}, Lio/rong/imageloader/core/ImageLoader;->loadImageSync(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public loadImageSync(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/graphics/Bitmap;
    .locals 2

    if-nez p3, :cond_0

    .line 609
    iget-object p3, p0, Lio/rong/imageloader/core/ImageLoader;->configuration:Lio/rong/imageloader/core/ImageLoaderConfiguration;

    iget-object p3, p3, Lio/rong/imageloader/core/ImageLoaderConfiguration;->defaultDisplayImageOptions:Lio/rong/imageloader/core/DisplayImageOptions;

    .line 611
    :cond_0
    new-instance v0, Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    invoke-direct {v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;-><init>()V

    invoke-virtual {v0, p3}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->cloneFrom(Lio/rong/imageloader/core/DisplayImageOptions;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p3

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->syncLoading(Z)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p3

    invoke-virtual {p3}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->build()Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object p3

    .line 613
    new-instance v0, Lio/rong/imageloader/core/ImageLoader$SyncImageLoadingListener;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/rong/imageloader/core/ImageLoader$SyncImageLoadingListener;-><init>(Lio/rong/imageloader/core/ImageLoader$1;)V

    .line 614
    invoke-virtual {p0, p1, p2, p3, v0}, Lio/rong/imageloader/core/ImageLoader;->loadImage(Ljava/lang/String;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;)V

    .line 615
    invoke-virtual {v0}, Lio/rong/imageloader/core/ImageLoader$SyncImageLoadingListener;->getLoadedBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public pause()V
    .locals 1

    .line 764
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    if-nez v0, :cond_0

    return-void

    .line 765
    :cond_0
    invoke-virtual {v0}, Lio/rong/imageloader/core/ImageLoaderEngine;->pause()V

    return-void
.end method

.method public resume()V
    .locals 1

    .line 770
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    if-nez v0, :cond_0

    return-void

    .line 771
    :cond_0
    invoke-virtual {v0}, Lio/rong/imageloader/core/ImageLoaderEngine;->resume()V

    return-void
.end method

.method public setDefaultLoadingListener(Lio/rong/imageloader/core/listener/ImageLoadingListener;)V
    .locals 0

    if-nez p1, :cond_0

    .line 631
    new-instance p1, Lio/rong/imageloader/core/listener/SimpleImageLoadingListener;

    invoke-direct {p1}, Lio/rong/imageloader/core/listener/SimpleImageLoadingListener;-><init>()V

    :cond_0
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoader;->defaultListener:Lio/rong/imageloader/core/listener/ImageLoadingListener;

    return-void
.end method

.method public stop()V
    .locals 1

    .line 782
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoader;->engine:Lio/rong/imageloader/core/ImageLoaderEngine;

    if-nez v0, :cond_0

    return-void

    .line 783
    :cond_0
    invoke-virtual {v0}, Lio/rong/imageloader/core/ImageLoaderEngine;->stop()V

    return-void
.end method
