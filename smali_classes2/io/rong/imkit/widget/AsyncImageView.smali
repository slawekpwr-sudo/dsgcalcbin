.class public Lio/rong/imkit/widget/AsyncImageView;
.super Landroid/widget/ImageView;
.source "AsyncImageView.java"


# static fields
.field private static final AVATAR_SIZE:I = 0x50

.field private static final TAG:Ljava/lang/String; = "AsyncImageView"


# instance fields
.field private isCircle:Z

.field private mCornerRadius:I

.field private mDefaultDrawable:Landroid/graphics/drawable/Drawable;

.field private mHasMask:Z

.field private mShardWeakBitmap:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mWeakBitmap:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private minShortSideSize:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 46
    iput p1, p0, Lio/rong/imkit/widget/AsyncImageView;->minShortSideSize:F

    const/4 p1, 0x0

    .line 47
    iput p1, p0, Lio/rong/imkit/widget/AsyncImageView;->mCornerRadius:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 60
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lio/rong/imkit/widget/AsyncImageView;->minShortSideSize:F

    const/4 v1, 0x0

    .line 47
    iput v1, p0, Lio/rong/imkit/widget/AsyncImageView;->mCornerRadius:I

    .line 61
    invoke-virtual {p0}, Lio/rong/imkit/widget/AsyncImageView;->isInEditMode()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 62
    :cond_0
    sget-object v2, Lio/rong/imkit/R$styleable;->AsyncImageView:[I

    invoke-virtual {p1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 63
    sget p2, Lio/rong/imkit/R$styleable;->AsyncImageView_RCDefDrawable:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    .line 64
    sget v2, Lio/rong/imkit/R$styleable;->AsyncImageView_RCShape:I

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    iput-boolean v3, p0, Lio/rong/imkit/widget/AsyncImageView;->isCircle:Z

    .line 65
    sget v2, Lio/rong/imkit/R$styleable;->AsyncImageView_RCMinShortSideSize:I

    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    iput v2, p0, Lio/rong/imkit/widget/AsyncImageView;->minShortSideSize:F

    .line 66
    sget v2, Lio/rong/imkit/R$styleable;->AsyncImageView_RCCornerRadius:I

    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mCornerRadius:I

    .line 67
    sget v0, Lio/rong/imkit/R$styleable;->AsyncImageView_RCMask:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mHasMask:Z

    if-eqz p2, :cond_2

    .line 70
    invoke-virtual {p0}, Lio/rong/imkit/widget/AsyncImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mDefaultDrawable:Landroid/graphics/drawable/Drawable;

    .line 72
    :cond_2
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 74
    iget-object p1, p0, Lio/rong/imkit/widget/AsyncImageView;->mDefaultDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_3

    .line 75
    invoke-direct {p0, p2, v1}, Lio/rong/imkit/widget/AsyncImageView;->createDisplayImageOptions(IZ)Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object p1

    const/4 p2, 0x0

    .line 76
    invoke-virtual {p1, p2}, Lio/rong/imageloader/core/DisplayImageOptions;->getImageForEmptyUri(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 77
    invoke-direct {p0, p2}, Lio/rong/imkit/widget/AsyncImageView;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 78
    new-instance v0, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v0, p0}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    .line 79
    invoke-virtual {p1}, Lio/rong/imageloader/core/DisplayImageOptions;->getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object p1

    sget-object v1, Lio/rong/imageloader/core/assist/LoadedFrom;->DISC_CACHE:Lio/rong/imageloader/core/assist/LoadedFrom;

    invoke-interface {p1, p2, v0, v1}, Lio/rong/imageloader/core/display/BitmapDisplayer;->display(Landroid/graphics/Bitmap;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/LoadedFrom;)V

    :cond_3
    return-void
.end method

.method private createDisplayImageOptions(IZ)Lio/rong/imageloader/core/DisplayImageOptions;
    .locals 1

    const/4 v0, 0x0

    .line 406
    invoke-direct {p0, p1, p2, v0}, Lio/rong/imkit/widget/AsyncImageView;->createDisplayImageOptions(IZLjava/lang/Object;)Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object p1

    return-object p1
.end method

.method private createDisplayImageOptions(IZLjava/lang/Object;)Lio/rong/imageloader/core/DisplayImageOptions;
    .locals 3

    .line 410
    new-instance v0, Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    invoke-direct {v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;-><init>()V

    .line 411
    iget-object v1, p0, Lio/rong/imkit/widget/AsyncImageView;->mDefaultDrawable:Landroid/graphics/drawable/Drawable;

    if-lez p1, :cond_0

    .line 414
    :try_start_0
    invoke-virtual {p0}, Lio/rong/imkit/widget/AsyncImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 416
    invoke-virtual {p1}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    .line 421
    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->showImageOnLoading(Landroid/graphics/drawable/Drawable;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    .line 422
    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->showImageForEmptyUri(Landroid/graphics/drawable/Drawable;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    .line 423
    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->showImageOnFail(Landroid/graphics/drawable/Drawable;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    :cond_1
    if-eqz p3, :cond_2

    .line 426
    invoke-virtual {v0, p3}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->extraForDownloader(Ljava/lang/Object;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    .line 429
    :cond_2
    iget-boolean p1, p0, Lio/rong/imkit/widget/AsyncImageView;->isCircle:Z

    if-eqz p1, :cond_3

    .line 430
    new-instance p1, Lio/rong/imageloader/core/display/CircleBitmapDisplayer;

    invoke-direct {p1}, Lio/rong/imageloader/core/display/CircleBitmapDisplayer;-><init>()V

    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->displayer(Lio/rong/imageloader/core/display/BitmapDisplayer;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    goto :goto_1

    .line 431
    :cond_3
    iget p1, p0, Lio/rong/imkit/widget/AsyncImageView;->mCornerRadius:I

    if-lez p1, :cond_4

    .line 432
    new-instance p3, Lio/rong/imageloader/core/display/RoundedBitmapDisplayer;

    invoke-direct {p3, p1}, Lio/rong/imageloader/core/display/RoundedBitmapDisplayer;-><init>(I)V

    invoke-virtual {v0, p3}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->displayer(Lio/rong/imageloader/core/display/BitmapDisplayer;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    goto :goto_1

    .line 434
    :cond_4
    new-instance p1, Lio/rong/imageloader/core/display/SimpleBitmapDisplayer;

    invoke-direct {p1}, Lio/rong/imageloader/core/display/SimpleBitmapDisplayer;-><init>()V

    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->displayer(Lio/rong/imageloader/core/display/BitmapDisplayer;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    :goto_1
    const/4 p1, 0x0

    .line 437
    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->resetViewBeforeLoading(Z)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 438
    invoke-virtual {p1, p2}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->cacheInMemory(Z)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    const/4 p2, 0x1

    .line 439
    invoke-virtual {p1, p2}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->cacheOnDisk(Z)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object p2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 440
    invoke-virtual {p1, p2}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->bitmapConfig(Landroid/graphics/Bitmap$Config;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 441
    invoke-virtual {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->build()Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object p1

    return-object p1
.end method

.method private drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    .line 332
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 333
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 334
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    :cond_0
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 335
    :goto_0
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 336
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v4, 0x0

    .line 337
    invoke-virtual {p1, v4, v4, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 338
    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object v2
.end method

.method private getBitmap(Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .locals 3

    .line 392
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 393
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 394
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 397
    :try_start_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 399
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getBitmap Exception : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "AsyncImageView"

    invoke-static {v1, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private getShardImage(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap;Landroid/graphics/Canvas;)V
    .locals 9

    .line 130
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 131
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 132
    iget-object v2, p0, Lio/rong/imkit/widget/AsyncImageView;->mShardWeakBitmap:Ljava/lang/ref/WeakReference;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    :goto_0
    if-lez v0, :cond_5

    if-gtz v1, :cond_1

    goto :goto_3

    :cond_1
    const/4 v4, 0x0

    if-eqz v2, :cond_3

    .line 136
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    .line 166
    :cond_2
    invoke-virtual {p3, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 138
    :cond_3
    :goto_1
    :try_start_0
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v3

    const-string v5, "AsyncImageView"

    const-string v6, "getShardImage OutOfMemoryError"

    .line 140
    invoke-static {v5, v6}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    invoke-virtual {v3}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 142
    invoke-static {}, Ljava/lang/System;->gc()V

    :goto_2
    if-eqz v2, :cond_5

    .line 146
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 147
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    const/4 v6, 0x1

    .line 148
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 149
    new-instance v7, Landroid/graphics/Rect;

    const/4 v8, 0x0

    invoke-direct {v7, v8, v8, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 150
    new-instance v8, Landroid/graphics/Rect;

    sub-int/2addr v0, v6

    sub-int/2addr v1, v6

    invoke-direct {v8, v6, v6, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 152
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v0, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    .line 153
    invoke-virtual {v0, v8}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(Landroid/graphics/Rect;)V

    .line 154
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/BitmapDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 155
    instance-of p2, p1, Landroid/graphics/drawable/NinePatchDrawable;

    if-eqz p2, :cond_4

    .line 156
    check-cast p1, Landroid/graphics/drawable/NinePatchDrawable;

    .line 157
    invoke-virtual {p1, v7}, Landroid/graphics/drawable/NinePatchDrawable;->setBounds(Landroid/graphics/Rect;)V

    .line 158
    invoke-virtual {p1}, Landroid/graphics/drawable/NinePatchDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object p2

    .line 159
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_OVER:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 160
    invoke-virtual {p1, v3}, Landroid/graphics/drawable/NinePatchDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 162
    :cond_4
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lio/rong/imkit/widget/AsyncImageView;->mShardWeakBitmap:Ljava/lang/ref/WeakReference;

    .line 163
    invoke-virtual {p3, v2, v4, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_5
    :goto_3
    return-void
.end method

.method private setLayoutParam(Landroid/graphics/Bitmap;)V
    .locals 3

    .line 454
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 455
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    .line 460
    iget v1, p0, Lio/rong/imkit/widget/AsyncImageView;->minShortSideSize:F

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_5

    cmpg-float v2, v0, v1

    if-lez v2, :cond_1

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 483
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/widget/AsyncImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    float-to-int p1, p1

    .line 484
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    float-to-int p1, v0

    .line 485
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 486
    invoke-virtual {p0, v1}, Lio/rong/imkit/widget/AsyncImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_1
    :goto_0
    div-float/2addr v0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    const/16 v1, 0x64

    cmpl-float p1, v0, p1

    if-lez p1, :cond_3

    .line 465
    iget p1, p0, Lio/rong/imkit/widget/AsyncImageView;->minShortSideSize:F

    div-float/2addr p1, v0

    float-to-int p1, p1

    if-ge p1, v1, :cond_2

    const/16 p1, 0x64

    .line 469
    :cond_2
    iget v0, p0, Lio/rong/imkit/widget/AsyncImageView;->minShortSideSize:F

    float-to-int v1, v0

    move v2, p1

    goto :goto_1

    .line 471
    :cond_3
    iget p1, p0, Lio/rong/imkit/widget/AsyncImageView;->minShortSideSize:F

    float-to-int v2, p1

    mul-float p1, p1, v0

    float-to-int p1, p1

    if-ge p1, v1, :cond_4

    goto :goto_1

    :cond_4
    move v1, p1

    .line 478
    :goto_1
    invoke-virtual {p0}, Lio/rong/imkit/widget/AsyncImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 479
    iput v2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 480
    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 481
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/AsyncImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    :goto_2
    return-void
.end method


# virtual methods
.method public getCornerRadius()I
    .locals 1

    .line 446
    iget v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mCornerRadius:I

    return v0
.end method

.method public invalidate()V
    .locals 3

    .line 189
    iget-object v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mWeakBitmap:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 190
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 191
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 192
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 193
    :cond_0
    iput-object v1, p0, Lio/rong/imkit/widget/AsyncImageView;->mWeakBitmap:Ljava/lang/ref/WeakReference;

    .line 195
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mShardWeakBitmap:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_3

    .line 196
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 197
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2

    .line 198
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 199
    :cond_2
    iput-object v1, p0, Lio/rong/imkit/widget/AsyncImageView;->mShardWeakBitmap:Ljava/lang/ref/WeakReference;

    .line 201
    :cond_3
    invoke-super {p0}, Landroid/widget/ImageView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 3

    .line 172
    iget-object v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mWeakBitmap:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 173
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 174
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 175
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 176
    :cond_0
    iput-object v1, p0, Lio/rong/imkit/widget/AsyncImageView;->mWeakBitmap:Ljava/lang/ref/WeakReference;

    .line 178
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mShardWeakBitmap:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_3

    .line 179
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 180
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2

    .line 181
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 182
    :cond_2
    iput-object v1, p0, Lio/rong/imkit/widget/AsyncImageView;->mShardWeakBitmap:Ljava/lang/ref/WeakReference;

    .line 184
    :cond_3
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 85
    iget-boolean v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mHasMask:Z

    if-eqz v0, :cond_7

    .line 86
    iget-object v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mWeakBitmap:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 87
    :goto_0
    invoke-virtual {p0}, Lio/rong/imkit/widget/AsyncImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 88
    invoke-virtual {p0}, Lio/rong/imkit/widget/AsyncImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/widget/RCMessageFrameLayout;

    .line 89
    invoke-virtual {v3}, Lio/rong/imkit/widget/RCMessageFrameLayout;->getBackgroundDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    .line 91
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 121
    :cond_1
    invoke-virtual {p1, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 122
    invoke-direct {p0, v3, v0, p1}, Lio/rong/imkit/widget/AsyncImageView;->getShardImage(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap;Landroid/graphics/Canvas;)V

    goto :goto_4

    .line 92
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lio/rong/imkit/widget/AsyncImageView;->getWidth()I

    move-result v5

    .line 93
    invoke-virtual {p0}, Lio/rong/imkit/widget/AsyncImageView;->getHeight()I

    move-result v6

    if-lez v5, :cond_6

    if-gtz v6, :cond_3

    goto :goto_3

    .line 97
    :cond_3
    :try_start_0
    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v7

    const-string v8, "AsyncImageView"

    const-string v9, "onDraw OutOfMemoryError"

    .line 99
    invoke-static {v8, v9}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    invoke-virtual {v7}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 101
    invoke-static {}, Ljava/lang/System;->gc()V

    :goto_2
    if-eqz v0, :cond_8

    .line 104
    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    if-eqz v2, :cond_5

    const/4 v8, 0x0

    .line 106
    invoke-virtual {v2, v8, v8, v5, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 107
    invoke-virtual {v2, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    if-eqz v3, :cond_4

    .line 108
    instance-of v2, v3, Landroid/graphics/drawable/NinePatchDrawable;

    if-eqz v2, :cond_4

    .line 109
    move-object v2, v3

    check-cast v2, Landroid/graphics/drawable/NinePatchDrawable;

    .line 110
    invoke-virtual {v2, v8, v8, v5, v6}, Landroid/graphics/drawable/NinePatchDrawable;->setBounds(IIII)V

    .line 111
    invoke-virtual {v2}, Landroid/graphics/drawable/NinePatchDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v5

    .line 112
    new-instance v6, Landroid/graphics/PorterDuffXfermode;

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v6, v8}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 113
    invoke-virtual {v2, v7}, Landroid/graphics/drawable/NinePatchDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 115
    :cond_4
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Lio/rong/imkit/widget/AsyncImageView;->mWeakBitmap:Ljava/lang/ref/WeakReference;

    .line 117
    :cond_5
    invoke-virtual {p1, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 118
    invoke-direct {p0, v3, v0, p1}, Lio/rong/imkit/widget/AsyncImageView;->getShardImage(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap;Landroid/graphics/Canvas;)V

    goto :goto_4

    :cond_6
    :goto_3
    return-void

    .line 125
    :cond_7
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    :cond_8
    :goto_4
    return-void
.end method

.method public setAvatar(Landroid/net/Uri;)V
    .locals 7

    if-eqz p1, :cond_0

    .line 382
    new-instance v2, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v2, p0}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    .line 383
    new-instance v4, Lio/rong/imageloader/core/assist/ImageSize;

    const/16 v0, 0x50

    invoke-direct {v4, v0, v0}, Lio/rong/imageloader/core/assist/ImageSize;-><init>(II)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 384
    invoke-direct {p0, v0, v1}, Lio/rong/imkit/widget/AsyncImageView;->createDisplayImageOptions(IZ)Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object v3

    .line 385
    invoke-static {}, Lio/rong/imageloader/core/ImageLoader;->getInstance()Lio/rong/imageloader/core/ImageLoader;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    :cond_0
    return-void
.end method

.method public setAvatar(Ljava/lang/String;I)V
    .locals 7

    .line 351
    new-instance v2, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v2, p0}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    .line 352
    new-instance v4, Lio/rong/imageloader/core/assist/ImageSize;

    const/16 v0, 0x50

    invoke-direct {v4, v0, v0}, Lio/rong/imageloader/core/assist/ImageSize;-><init>(II)V

    const/4 v0, 0x1

    .line 353
    invoke-direct {p0, p2, v0}, Lio/rong/imkit/widget/AsyncImageView;->createDisplayImageOptions(IZ)Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object v3

    .line 354
    invoke-static {}, Lio/rong/imageloader/core/ImageLoader;->getInstance()Lio/rong/imageloader/core/ImageLoader;

    move-result-object v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public setAvatar(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 7

    .line 365
    new-instance v2, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v2, p0}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    .line 366
    new-instance v4, Lio/rong/imageloader/core/assist/ImageSize;

    const/16 v0, 0x50

    invoke-direct {v4, v0, v0}, Lio/rong/imageloader/core/assist/ImageSize;-><init>(II)V

    const/4 v0, 0x1

    .line 367
    invoke-direct {p0, p3, v0, p2}, Lio/rong/imkit/widget/AsyncImageView;->createDisplayImageOptions(IZLjava/lang/Object;)Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object v3

    .line 368
    invoke-static {}, Lio/rong/imageloader/core/ImageLoader;->getInstance()Lio/rong/imageloader/core/ImageLoader;

    move-result-object v0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "avatar://"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/assist/ImageSize;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    return-void
.end method

.method public setCircle(Z)V
    .locals 0

    .line 250
    iput-boolean p1, p0, Lio/rong/imkit/widget/AsyncImageView;->isCircle:Z

    return-void
.end method

.method public setCornerRadius(I)V
    .locals 0

    .line 450
    iput p1, p0, Lio/rong/imkit/widget/AsyncImageView;->mCornerRadius:I

    return-void
.end method

.method public setDefaultDrawable()V
    .locals 4

    .line 208
    iget-object v0, p0, Lio/rong/imkit/widget/AsyncImageView;->mDefaultDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 209
    invoke-direct {p0, v0, v0}, Lio/rong/imkit/widget/AsyncImageView;->createDisplayImageOptions(IZ)Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object v0

    .line 210
    iget-object v1, p0, Lio/rong/imkit/widget/AsyncImageView;->mDefaultDrawable:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v1}, Lio/rong/imkit/widget/AsyncImageView;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 211
    new-instance v2, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v2, p0}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    .line 212
    invoke-virtual {v0}, Lio/rong/imageloader/core/DisplayImageOptions;->getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object v0

    sget-object v3, Lio/rong/imageloader/core/assist/LoadedFrom;->DISC_CACHE:Lio/rong/imageloader/core/assist/LoadedFrom;

    invoke-interface {v0, v1, v2, v3}, Lio/rong/imageloader/core/display/BitmapDisplayer;->display(Landroid/graphics/Bitmap;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/LoadedFrom;)V

    :cond_0
    return-void
.end method

.method public setLocationResource(Landroid/net/Uri;IIILio/rong/imkit/widget/IImageLoadingListener;)V
    .locals 2

    .line 259
    new-instance v0, Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    invoke-direct {v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;-><init>()V

    const/4 v1, 0x0

    .line 260
    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->resetViewBeforeLoading(Z)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object v0

    .line 261
    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->cacheInMemory(Z)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 262
    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->cacheOnDisk(Z)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 263
    invoke-virtual {v0, v1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->bitmapConfig(Landroid/graphics/Bitmap$Config;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object v0

    .line 264
    invoke-virtual {v0, p2}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->showImageOnLoading(I)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p2

    new-instance v0, Lio/rong/imkit/widget/AsyncImageView$1;

    invoke-direct {v0, p0, p3, p4}, Lio/rong/imkit/widget/AsyncImageView$1;-><init>(Lio/rong/imkit/widget/AsyncImageView;II)V

    .line 265
    invoke-virtual {p2, v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->preProcessor(Lio/rong/imageloader/core/process/BitmapProcessor;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p2

    .line 287
    invoke-virtual {p2}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->build()Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object p2

    .line 288
    invoke-static {}, Lio/rong/imageloader/core/ImageLoader;->getInstance()Lio/rong/imageloader/core/ImageLoader;

    move-result-object p3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    new-instance p4, Lio/rong/imkit/widget/AsyncImageView$2;

    invoke-direct {p4, p0, p5}, Lio/rong/imkit/widget/AsyncImageView$2;-><init>(Lio/rong/imkit/widget/AsyncImageView;Lio/rong/imkit/widget/IImageLoadingListener;)V

    invoke-virtual {p3, p1, p0, p2, p4}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;)V

    return-void
.end method

.method public setResource(Landroid/net/Uri;)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 222
    invoke-direct {p0, v0, v1}, Lio/rong/imkit/widget/AsyncImageView;->createDisplayImageOptions(IZ)Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object v5

    if-eqz p1, :cond_2

    .line 224
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 225
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 226
    new-instance v4, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v4, p0}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    .line 227
    invoke-static {}, Lio/rong/imageloader/core/ImageLoader;->getInstance()Lio/rong/imageloader/core/ImageLoader;

    move-result-object v2

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    goto :goto_0

    .line 229
    :cond_0
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/AsyncImageView;->getBitmap(Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 231
    invoke-direct {p0, p1}, Lio/rong/imkit/widget/AsyncImageView;->setLayoutParam(Landroid/graphics/Bitmap;)V

    .line 232
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/AsyncImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 234
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/AsyncImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 235
    invoke-virtual {p0}, Lio/rong/imkit/widget/AsyncImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/high16 v0, 0x42a00000    # 80.0f

    .line 236
    invoke-static {v0}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/high16 v0, 0x42dc0000    # 110.0f

    .line 237
    invoke-static {v0}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 238
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/AsyncImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setResource(Ljava/lang/String;I)V
    .locals 1

    if-nez p1, :cond_0

    if-gtz p2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 327
    invoke-direct {p0, p2, v0}, Lio/rong/imkit/widget/AsyncImageView;->createDisplayImageOptions(IZ)Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object p2

    .line 328
    invoke-static {}, Lio/rong/imageloader/core/ImageLoader;->getInstance()Lio/rong/imageloader/core/ImageLoader;

    move-result-object v0

    invoke-virtual {v0, p1, p0, p2}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lio/rong/imageloader/core/DisplayImageOptions;)V

    return-void
.end method
