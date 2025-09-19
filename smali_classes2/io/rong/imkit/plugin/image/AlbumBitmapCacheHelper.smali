.class public Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;
.super Ljava/lang/Object;
.source "AlbumBitmapCacheHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$ILoadImageCallback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AlbumBitmapCacheHelper"

.field private static cacheSize:I

.field private static volatile instance:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;


# instance fields
.field private cache:Landroid/support/v4/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private currentShowString:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field tpe:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 8

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    new-instance v7, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v1, 0x2

    const/4 v2, 0x5

    const-wide/16 v3, 0xa

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v7, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->tpe:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 51
    new-instance v0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$1;

    sget v1, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cacheSize:I

    invoke-direct {v0, p0, v1}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$1;-><init>(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;I)V

    iput-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cache:Landroid/support/v4/util/LruCache;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->currentShowString:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;)Ljava/util/ArrayList;
    .locals 0

    .line 35
    iget-object p0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->currentShowString:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;)Landroid/support/v4/util/LruCache;
    .locals 0

    .line 35
    iget-object p0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cache:Landroid/support/v4/util/LruCache;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;)Landroid/content/Context;
    .locals 0

    .line 35
    iget-object p0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static calculateMemoryCacheSize(Landroid/content/Context;)I
    .locals 4

    const-string v0, "activity"

    .line 406
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 407
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v1, 0x100000

    and-int/2addr p0, v1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 408
    :goto_0
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getMemoryClass()I

    move-result v1

    if-eqz p0, :cond_1

    .line 410
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getLargeMemoryClass()I

    move-result v1

    :cond_1
    const-wide/32 v2, 0x100000

    int-to-long v0, v1

    mul-long v0, v0, v2

    const-wide/16 v2, 0x8

    .line 413
    div-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method public static centerSquareScaleBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 2

    if-eqz p0, :cond_3

    if-gtz p1, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 244
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sub-int/2addr v0, p1

    .line 247
    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v1, p1

    .line 248
    div-int/lit8 v1, v1, 0x2

    if-nez v0, :cond_1

    if-nez v1, :cond_1

    return-object p0

    .line 253
    :cond_1
    :try_start_0
    invoke-static {p0, v0, v1, p1, p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 254
    :try_start_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 255
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1

    :cond_2
    return-object p1

    :catch_0
    move-object p1, p0

    :catch_1
    return-object p1

    :cond_3
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private clearCache()V
    .locals 1

    .line 92
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cache:Landroid/support/v4/util/LruCache;

    invoke-virtual {v0}, Landroid/support/v4/util/LruCache;->evictAll()V

    const/4 v0, 0x0

    .line 93
    iput-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cache:Landroid/support/v4/util/LruCache;

    .line 94
    iput-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->tpe:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 95
    sput-object v0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->instance:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    return-void
.end method

.method private computeScale(Landroid/graphics/BitmapFactory$Options;II)I
    .locals 2

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 268
    :cond_0
    iget v1, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-float v1, v1

    int-to-float p2, p2

    div-float/2addr v1, p2

    float-to-int p2, v1

    .line 269
    iget p1, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-float p1, p1

    int-to-float p3, p3

    div-float/2addr p1, p3

    float-to-int p1, p1

    if-le p2, p1, :cond_1

    move p1, p2

    :cond_1
    if-ge p1, v0, :cond_2

    const/4 p1, 0x1

    :cond_2
    return p1
.end method

.method private varargs decodeBitmapFromPath(Ljava/lang/String;IILio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$ILoadImageCallback;[Ljava/lang/Object;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    .line 152
    new-instance v5, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$2;

    invoke-direct {v5, p0, p4, p1, p5}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$2;-><init>(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$ILoadImageCallback;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 160
    iget-object p4, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->tpe:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance p5, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;

    move-object v0, p5

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$3;-><init>(Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;Ljava/lang/String;IILandroid/os/Handler;)V

    invoke-virtual {p4, p5}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private getBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "window"

    .line 313
    :try_start_0
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v5, 0x1

    .line 314
    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 315
    sget-object v6, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v6, v4, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 316
    invoke-static {v2, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 318
    new-instance v6, Landroid/media/ExifInterface;

    invoke-direct {v6, v2}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    const-string v7, "Orientation"

    const/4 v8, 0x0

    .line 319
    invoke-virtual {v6, v7, v8}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_4

    const-string v7, "sampleSize:"

    const/4 v9, 0x7

    const-string v10, "AlbumBitmapCacheHelper"

    const/4 v11, 0x5

    const/16 v12, 0x8

    const/4 v13, 0x6

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    .line 322
    :try_start_1
    iget-object v14, v1, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v14, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/view/WindowManager;

    check-cast v14, Landroid/view/WindowManager;

    invoke-interface {v14}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v14

    invoke-virtual {v14}, Landroid/view/Display;->getWidth()I

    move-result v14

    iget-object v15, v1, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->mContext:Landroid/content/Context;

    .line 323
    invoke-virtual {v15, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    .line 322
    invoke-direct {v1, v4, v14, v0}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->computeScale(Landroid/graphics/BitmapFactory$Options;II)I

    move-result v0

    .line 324
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v10, v7}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    move/from16 v3, p2

    move/from16 v14, p3

    move v15, v0

    goto :goto_2

    :cond_0
    if-eq v6, v13, :cond_2

    if-eq v6, v12, :cond_2

    if-eq v6, v11, :cond_2

    if-ne v6, v9, :cond_1

    goto :goto_0

    :cond_1
    move/from16 v0, p2

    move/from16 v14, p3

    goto :goto_1

    :cond_2
    :goto_0
    move/from16 v14, p2

    move/from16 v0, p3

    .line 335
    :goto_1
    invoke-direct {v1, v4, v0, v14}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->computeScale(Landroid/graphics/BitmapFactory$Options;II)I

    move-result v15

    .line 336
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_4

    move v3, v0

    .line 339
    :goto_2
    :try_start_2
    new-instance v7, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v7}, Landroid/graphics/BitmapFactory$Options;-><init>()V
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_4

    .line 340
    :try_start_3
    iput-boolean v8, v7, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 341
    iput v15, v7, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 342
    invoke-static {v2, v7}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_4

    :goto_3
    move-object v2, v0

    goto :goto_5

    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v7, v4

    .line 344
    :goto_4
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 345
    iget v0, v7, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    shl-int/2addr v0, v5

    iput v0, v7, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 346
    invoke-static {v2, v7}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_3

    .line 348
    :goto_5
    :try_start_5
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    if-eqz v2, :cond_7

    .line 350
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    .line 351
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-eq v6, v13, :cond_3

    if-eq v6, v12, :cond_3

    if-eq v6, v11, :cond_3

    if-ne v6, v9, :cond_4

    :cond_3
    move/from16 v22, v5

    move v5, v4

    move/from16 v4, v22

    :cond_4
    const/high16 v7, 0x43870000    # 270.0f

    const/high16 v8, 0x42b40000    # 90.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, 0x40000000    # 2.0f

    packed-switch v6, :pswitch_data_0

    goto :goto_6

    :pswitch_0
    int-to-float v4, v4

    div-float/2addr v4, v11

    int-to-float v5, v5

    div-float/2addr v5, v11

    .line 369
    invoke-virtual {v0, v7, v4, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_6

    :pswitch_1
    int-to-float v4, v4

    div-float/2addr v4, v11

    int-to-float v5, v5

    div-float/2addr v5, v11

    .line 382
    invoke-virtual {v0, v7, v4, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 383
    invoke-virtual {v0, v9, v10}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_6

    :pswitch_2
    int-to-float v4, v4

    div-float/2addr v4, v11

    int-to-float v5, v5

    div-float/2addr v5, v11

    .line 363
    invoke-virtual {v0, v8, v4, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_6

    :pswitch_3
    int-to-float v4, v4

    div-float/2addr v4, v11

    int-to-float v5, v5

    div-float/2addr v5, v11

    .line 378
    invoke-virtual {v0, v8, v4, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 379
    invoke-virtual {v0, v9, v10}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_6

    .line 375
    :pswitch_4
    invoke-virtual {v0, v9, v10}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_6

    :pswitch_5
    const/high16 v6, 0x43340000    # 180.0f

    int-to-float v4, v4

    div-float/2addr v4, v11

    int-to-float v5, v5

    div-float/2addr v5, v11

    .line 366
    invoke-virtual {v0, v6, v4, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_6

    .line 372
    :pswitch_6
    invoke-virtual {v0, v10, v9}, Landroid/graphics/Matrix;->preScale(FF)Z

    :goto_6
    if-eqz v3, :cond_6

    if-nez v14, :cond_5

    goto :goto_7

    :cond_5
    int-to-float v3, v3

    .line 389
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    int-to-float v4, v14

    .line 390
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 391
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v0, v5, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    :cond_6
    :goto_7
    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 393
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v18

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v19

    const/16 v21, 0x1

    move-object v15, v2

    move-object/from16 v20, v0

    invoke-static/range {v15 .. v21}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_a

    :catch_2
    move-exception v0

    goto :goto_8

    :catch_3
    move-exception v0

    goto :goto_9

    :catch_4
    move-exception v0

    const/4 v2, 0x0

    .line 398
    :goto_8
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_a

    :catch_5
    move-exception v0

    const/4 v2, 0x0

    .line 396
    :goto_9
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_7
    :goto_a
    return-object v2

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getBitmapFromCache(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 2

    .line 285
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cache:Landroid/support/v4/util/LruCache;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/support/v4/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method public static getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;
    .locals 2

    .line 99
    sget-object v0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->instance:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    if-nez v0, :cond_1

    .line 100
    const-class v0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    monitor-enter v0

    .line 101
    :try_start_0
    sget-object v1, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->instance:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    if-nez v1, :cond_0

    .line 102
    new-instance v1, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    invoke-direct {v1}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;-><init>()V

    sput-object v1, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->instance:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    .line 104
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 106
    :cond_1
    :goto_0
    sget-object v0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->instance:Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 2

    const-string v0, "AlbumBitmapCacheHelper"

    const-string v1, "init"

    .line 112
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    invoke-static {p0}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->calculateMemoryCacheSize(Landroid/content/Context;)I

    move-result v0

    sput v0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cacheSize:I

    .line 114
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object v0

    .line 115
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    iput-object p0, v0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public addPathToShowlist(Ljava/lang/String;)V
    .locals 1

    .line 292
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->currentShowString:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public varargs getBitmap(Ljava/lang/String;IILio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$ILoadImageCallback;[Ljava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 1

    .line 134
    invoke-direct {p0, p1, p2, p3}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getBitmapFromCache(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string p1, "AlbumBitmapCacheHelper"

    const-string p2, "getBitmap from cache"

    .line 137
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 139
    :cond_0
    invoke-direct/range {p0 .. p5}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->decodeBitmapFromPath(Ljava/lang/String;IILio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$ILoadImageCallback;[Ljava/lang/Object;)V

    :goto_0
    return-object v0
.end method

.method public releaseAllSizeCache()V
    .locals 2

    .line 76
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cache:Landroid/support/v4/util/LruCache;

    invoke-virtual {v0}, Landroid/support/v4/util/LruCache;->evictAll()V

    .line 77
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cache:Landroid/support/v4/util/LruCache;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/util/LruCache;->resize(I)V

    return-void
.end method

.method public releaseHalfSizeCache()V
    .locals 5

    .line 81
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cache:Landroid/support/v4/util/LruCache;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v1

    const-wide/16 v3, 0x400

    div-long/2addr v1, v3

    const-wide/16 v3, 0x8

    div-long/2addr v1, v3

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Landroid/support/v4/util/LruCache;->resize(I)V

    return-void
.end method

.method public removePathFromShowlist(Ljava/lang/String;)V
    .locals 1

    .line 299
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->currentShowString:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public resizeCache()V
    .locals 5

    .line 85
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->cache:Landroid/support/v4/util/LruCache;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v1

    const-wide/16 v3, 0x400

    div-long/2addr v1, v3

    const-wide/16 v3, 0x4

    div-long/2addr v1, v3

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Landroid/support/v4/util/LruCache;->resize(I)V

    return-void
.end method

.method public uninit()V
    .locals 2

    const-string v0, "AlbumBitmapCacheHelper"

    const-string v1, "uninit"

    .line 119
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object v0, p0, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->tpe:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 121
    invoke-direct {p0}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->clearCache()V

    return-void
.end method
