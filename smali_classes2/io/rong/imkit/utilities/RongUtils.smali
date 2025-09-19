.class public Lio/rong/imkit/utilities/RongUtils;
.super Ljava/lang/Object;
.source "RongUtils.java"


# static fields
.field private static RATIO:D = 0.85

.field private static final TAG:Ljava/lang/String; = "ScreenUtil"

.field public static density:F

.field public static densityDpi:I

.field public static dialogWidth:I

.field public static navbarheight:I

.field public static scaleDensity:F

.field public static screenHeight:I

.field public static screenMax:I

.field public static screenMin:I

.field public static screenWidth:I

.field public static statusbarheight:I

.field public static xdpi:F

.field public static ydpi:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static GetInfo(Landroid/content/Context;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 82
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 83
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v1, Lio/rong/imkit/utilities/RongUtils;->screenWidth:I

    .line 84
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sput v1, Lio/rong/imkit/utilities/RongUtils;->screenHeight:I

    .line 85
    sget v1, Lio/rong/imkit/utilities/RongUtils;->screenWidth:I

    sget v2, Lio/rong/imkit/utilities/RongUtils;->screenHeight:I

    if-le v1, v2, :cond_1

    move v1, v2

    :cond_1
    sput v1, Lio/rong/imkit/utilities/RongUtils;->screenMin:I

    .line 86
    sget v1, Lio/rong/imkit/utilities/RongUtils;->screenWidth:I

    sget v2, Lio/rong/imkit/utilities/RongUtils;->screenHeight:I

    if-ge v1, v2, :cond_2

    move v1, v2

    :cond_2
    sput v1, Lio/rong/imkit/utilities/RongUtils;->screenMax:I

    .line 87
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    sput v1, Lio/rong/imkit/utilities/RongUtils;->density:F

    .line 88
    iget v1, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    sput v1, Lio/rong/imkit/utilities/RongUtils;->scaleDensity:F

    .line 89
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    sput v1, Lio/rong/imkit/utilities/RongUtils;->xdpi:F

    .line 90
    iget v1, v0, Landroid/util/DisplayMetrics;->ydpi:F

    sput v1, Lio/rong/imkit/utilities/RongUtils;->ydpi:F

    .line 91
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    sput v0, Lio/rong/imkit/utilities/RongUtils;->densityDpi:I

    .line 92
    invoke-static {p0}, Lio/rong/imkit/utilities/RongUtils;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v0

    sput v0, Lio/rong/imkit/utilities/RongUtils;->statusbarheight:I

    .line 93
    invoke-static {p0}, Lio/rong/imkit/utilities/RongUtils;->getNavBarHeight(Landroid/content/Context;)I

    move-result p0

    sput p0, Lio/rong/imkit/utilities/RongUtils;->navbarheight:I

    .line 94
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "screenWidth="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lio/rong/imkit/utilities/RongUtils;->screenWidth:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " screenHeight="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lio/rong/imkit/utilities/RongUtils;->screenHeight:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " density="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lio/rong/imkit/utilities/RongUtils;->density:F

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ScreenUtil"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static dip2px(F)I
    .locals 1

    .line 51
    sget v0, Lio/rong/imkit/utilities/RongUtils;->density:F

    mul-float p0, p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method public static getDialogWidth()I
    .locals 4

    .line 59
    sget v0, Lio/rong/imkit/utilities/RongUtils;->screenMin:I

    int-to-double v0, v0

    sget-wide v2, Lio/rong/imkit/utilities/RongUtils;->RATIO:D

    mul-double v0, v0, v2

    double-to-int v0, v0

    sput v0, Lio/rong/imkit/utilities/RongUtils;->dialogWidth:I

    .line 60
    sget v0, Lio/rong/imkit/utilities/RongUtils;->dialogWidth:I

    return v0
.end method

.method public static getDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4

    const/4 v0, 0x0

    .line 130
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 131
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/16 v3, 0xf0

    .line 132
    iput v3, v2, Landroid/graphics/BitmapFactory$Options;->inDensity:I

    .line 133
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->densityDpi:I

    iput v3, v2, Landroid/graphics/BitmapFactory$Options;->inScreenDensity:I

    .line 134
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    iput v1, v2, Landroid/graphics/BitmapFactory$Options;->inTargetDensity:I

    .line 135
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    :try_start_1
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-static {p1, v1, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 137
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v2, p0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p1, :cond_0

    .line 143
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 145
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v2

    :catch_1
    move-exception p0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_3

    :catch_2
    move-exception p0

    move-object p1, v0

    .line 139
    :goto_1
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p1, :cond_1

    .line 143
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_2

    :catch_3
    move-exception p0

    .line 145
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_2
    return-object v0

    :catchall_1
    move-exception p0

    move-object v0, p1

    :goto_3
    if-eqz v0, :cond_2

    .line 143
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_4

    :catch_4
    move-exception p1

    .line 145
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 146
    :cond_2
    :goto_4
    throw p0
.end method

.method public static getHorizontalThinLine(Landroid/content/Context;)Landroid/view/View;
    .locals 3

    .line 153
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 154
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lio/rong/imkit/R$color;->rc_divider_line:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 155
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 156
    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static getNavBarHeight(Landroid/content/Context;)I
    .locals 3

    .line 119
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "navigation_bar_height"

    const-string v1, "dimen"

    const-string v2, "android"

    .line 120
    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 122
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static getResizedBitmap(Landroid/content/Context;Landroid/net/Uri;II)Landroid/graphics/Bitmap;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 174
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto :goto_0

    .line 175
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v3, "content"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 176
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v0, "_data"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p1

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 177
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 178
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 179
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 184
    :goto_0
    new-instance v0, Landroid/media/ExifInterface;

    invoke-direct {v0, v3}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    .line 186
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v5, 0x1

    .line 187
    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 188
    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    const-string v6, "Orientation"

    .line 190
    invoke-virtual {v0, v6, v1}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v6, 0x7

    const/4 v7, 0x5

    const/16 v8, 0x8

    const/4 v9, 0x6

    if-eq v1, v9, :cond_2

    if-eq v1, v8, :cond_2

    if-eq v1, v7, :cond_2

    if-ne v1, v6, :cond_1

    goto :goto_1

    :cond_1
    move/from16 v10, p2

    move/from16 v11, p3

    goto :goto_2

    :cond_2
    :goto_1
    move/from16 v11, p2

    move/from16 v10, p3

    .line 201
    :goto_2
    iget v0, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 202
    iget v4, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    const/4 v12, 0x1

    .line 204
    :goto_3
    div-int/lit8 v0, v0, 0x2

    if-le v0, v10, :cond_3

    shl-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x1

    .line 210
    :goto_4
    div-int/lit8 v4, v4, 0x2

    if-le v4, v11, :cond_4

    shl-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 216
    :cond_4
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const v13, 0x7fffffff

    if-eq v10, v13, :cond_6

    if-ne v11, v13, :cond_5

    goto :goto_5

    .line 220
    :cond_5
    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_6

    .line 218
    :cond_6
    :goto_5
    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 222
    :goto_6
    iput v0, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 226
    :try_start_0
    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :goto_7
    move-object v3, v0

    goto :goto_8

    :catch_0
    move-exception v0

    move-object v12, v0

    .line 228
    invoke-virtual {v12}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 229
    iget v0, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    shl-int/2addr v0, v5

    iput v0, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 230
    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_7

    .line 233
    :goto_8
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    if-nez v3, :cond_7

    return-object v3

    .line 237
    :cond_7
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    .line 238
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-eq v1, v9, :cond_8

    if-eq v1, v8, :cond_8

    if-eq v1, v7, :cond_8

    if-ne v1, v6, :cond_9

    :cond_8
    move/from16 v19, v5

    move v5, v4

    move/from16 v4, v19

    :cond_9
    const/high16 v6, 0x43870000    # 270.0f

    const/high16 v7, 0x42b40000    # 90.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, -0x40800000    # -1.0f

    const/high16 v12, 0x40000000    # 2.0f

    packed-switch v1, :pswitch_data_0

    goto :goto_9

    :pswitch_0
    int-to-float v1, v4

    div-float/2addr v1, v12

    int-to-float v4, v5

    div-float/2addr v4, v12

    .line 256
    invoke-virtual {v0, v6, v1, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_9

    :pswitch_1
    int-to-float v1, v4

    div-float/2addr v1, v12

    int-to-float v4, v5

    div-float/2addr v4, v12

    .line 269
    invoke-virtual {v0, v6, v1, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 270
    invoke-virtual {v0, v8, v9}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_9

    :pswitch_2
    int-to-float v1, v4

    div-float/2addr v1, v12

    int-to-float v4, v5

    div-float/2addr v4, v12

    .line 250
    invoke-virtual {v0, v7, v1, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_9

    :pswitch_3
    int-to-float v1, v4

    div-float/2addr v1, v12

    int-to-float v4, v5

    div-float/2addr v4, v12

    .line 265
    invoke-virtual {v0, v7, v1, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 266
    invoke-virtual {v0, v8, v9}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_9

    .line 262
    :pswitch_4
    invoke-virtual {v0, v8, v9}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_9

    :pswitch_5
    const/high16 v1, 0x43340000    # 180.0f

    int-to-float v4, v4

    div-float/2addr v4, v12

    int-to-float v5, v5

    div-float/2addr v5, v12

    .line 253
    invoke-virtual {v0, v1, v4, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_9

    .line 259
    :pswitch_6
    invoke-virtual {v0, v9, v8}, Landroid/graphics/Matrix;->preScale(FF)Z

    :goto_9
    int-to-float v1, v10

    .line 273
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v1, v4

    int-to-float v4, v11

    .line 274
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 276
    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-virtual {v0, v5, v6}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 278
    :try_start_1
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    const/16 v18, 0x1

    move-object v12, v3

    move-object/from16 v17, v0

    invoke-static/range {v12 .. v18}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 280
    invoke-virtual {v0}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OOMHeight:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "Width:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "matrix:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResourceCompressHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    return-object v2

    nop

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

.method public static getScreenWidth()I
    .locals 1

    .line 115
    sget v0, Lio/rong/imkit/utilities/RongUtils;->screenWidth:I

    return v0
.end method

.method public static getStatusBarHeight(Landroid/content/Context;)I
    .locals 3

    :try_start_0
    const-string v0, "com.android.internal.R$dimen"

    .line 103
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "status_bar_height"

    .line 105
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 106
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 107
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 109
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static getVerticalThinLine(Landroid/content/Context;)Landroid/view/View;
    .locals 3

    .line 161
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 162
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lio/rong/imkit/R$color;->rc_divider_line:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 163
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x1

    const/4 v2, -0x1

    invoke-direct {p0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 164
    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 67
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 68
    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v0, Lio/rong/imkit/utilities/RongUtils;->screenWidth:I

    .line 69
    iget v0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    sput v0, Lio/rong/imkit/utilities/RongUtils;->screenHeight:I

    .line 70
    sget v0, Lio/rong/imkit/utilities/RongUtils;->screenWidth:I

    sget v1, Lio/rong/imkit/utilities/RongUtils;->screenHeight:I

    if-le v0, v1, :cond_1

    move v0, v1

    :cond_1
    sput v0, Lio/rong/imkit/utilities/RongUtils;->screenMin:I

    .line 71
    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    sput v0, Lio/rong/imkit/utilities/RongUtils;->density:F

    .line 72
    iget v0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    sput v0, Lio/rong/imkit/utilities/RongUtils;->scaleDensity:F

    .line 73
    iget v0, p0, Landroid/util/DisplayMetrics;->xdpi:F

    sput v0, Lio/rong/imkit/utilities/RongUtils;->xdpi:F

    .line 74
    iget v0, p0, Landroid/util/DisplayMetrics;->ydpi:F

    sput v0, Lio/rong/imkit/utilities/RongUtils;->ydpi:F

    .line 75
    iget p0, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    sput p0, Lio/rong/imkit/utilities/RongUtils;->densityDpi:I

    return-void
.end method

.method public static md5(Ljava/lang/Object;)Ljava/lang/String;
    .locals 5

    :try_start_0
    const-string v0, "MD5"

    .line 293
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-static {p0}, Lio/rong/imkit/utilities/RongUtils;->toByteArray(Ljava/lang/Object;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 299
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x10

    if-ge v3, v4, :cond_0

    const-string v4, "0"

    .line 300
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    :cond_0
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 303
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    .line 295
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Huh, MD5 should be supported?"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static px2dip(F)I
    .locals 1

    .line 55
    sget v0, Lio/rong/imkit/utilities/RongUtils;->density:F

    div-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private static toByteArray(Ljava/lang/Object;)[B
    .locals 3

    .line 308
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x0

    .line 310
    :try_start_0
    new-instance v2, Ljava/io/ObjectOutputStream;

    invoke-direct {v2, v0}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 311
    invoke-virtual {v2, p0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 312
    invoke-virtual {v2}, Ljava/io/ObjectOutputStream;->flush()V

    .line 313
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 314
    invoke-virtual {v2}, Ljava/io/ObjectOutputStream;->close()V

    .line 315
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 317
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-object v1
.end method
