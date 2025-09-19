.class public Lio/rong/message/utils/BitmapUtil;
.super Ljava/lang/Object;
.source "BitmapUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Util"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBase64FromBitmap(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 33
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 34
    :try_start_1
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x28

    invoke-virtual {p0, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 36
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const/4 v2, 0x2

    .line 37
    invoke-static {p0, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    const-string p0, "base64Str"

    .line 38
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 41
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_0

    :catchall_1
    move-exception p0

    move-object v1, v0

    goto :goto_1

    :catch_1
    move-exception p0

    move-object v1, v0

    .line 44
    :goto_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_2

    .line 48
    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 49
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_4

    :catch_2
    move-exception p0

    .line 52
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4

    :goto_1
    if-eqz v1, :cond_0

    .line 48
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 49
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_2

    :catch_3
    move-exception v0

    .line 52
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 53
    :cond_0
    :goto_2
    throw p0

    :cond_1
    move-object v1, v0

    :goto_3
    if-eqz v0, :cond_2

    .line 48
    :try_start_5
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 49
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    :cond_2
    :goto_4
    return-object v1
.end method

.method public static getBitmapFromBase64(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 62
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x2

    .line 66
    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    const/4 v0, 0x0

    .line 67
    array-length v1, p0

    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getResizedBitmap(Landroid/content/Context;Landroid/net/Uri;II)Landroid/graphics/Bitmap;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x5

    if-eqz v0, :cond_0

    .line 76
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_0

    .line 77
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v4, "content"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 78
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v0, "_data"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 79
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 80
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 81
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 86
    :goto_0
    new-instance v0, Landroid/media/ExifInterface;

    invoke-direct {v0, v4}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    .line 88
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v6, 0x1

    .line 89
    iput-boolean v6, v5, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 90
    invoke-static {v4, v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    const-string v7, "Orientation"

    .line 92
    invoke-virtual {v0, v7, v1}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v7, 0x7

    const/16 v8, 0x8

    const/4 v9, 0x6

    if-eq v1, v9, :cond_2

    if-eq v1, v8, :cond_2

    if-eq v1, v3, :cond_2

    if-ne v1, v7, :cond_1

    goto :goto_1

    :cond_1
    move/from16 v10, p2

    move/from16 v11, p3

    goto :goto_2

    :cond_2
    :goto_1
    move/from16 v11, p2

    move/from16 v10, p3

    .line 103
    :goto_2
    iget v0, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 104
    iget v5, v5, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    const/4 v12, 0x1

    .line 106
    :goto_3
    div-int/lit8 v0, v0, 0x2

    if-le v0, v10, :cond_3

    shl-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x1

    .line 112
    :goto_4
    div-int/lit8 v5, v5, 0x2

    if-le v5, v11, :cond_4

    shl-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 118
    :cond_4
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const v13, 0x7fffffff

    if-eq v10, v13, :cond_6

    if-ne v11, v13, :cond_5

    goto :goto_5

    .line 122
    :cond_5
    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_6

    .line 120
    :cond_6
    :goto_5
    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 124
    :goto_6
    iput v0, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 128
    :try_start_0
    invoke-static {v4, v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :goto_7
    move-object v4, v0

    goto :goto_8

    :catch_0
    move-exception v0

    move-object v12, v0

    .line 130
    invoke-virtual {v12}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 131
    iget v0, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    shl-int/2addr v0, v6

    iput v0, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 132
    invoke-static {v4, v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_7

    .line 135
    :goto_8
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    if-nez v4, :cond_7

    return-object v4

    .line 139
    :cond_7
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    .line 140
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    if-eq v1, v9, :cond_8

    if-eq v1, v8, :cond_8

    if-eq v1, v3, :cond_8

    if-ne v1, v7, :cond_9

    :cond_8
    move/from16 v19, v6

    move v6, v5

    move/from16 v5, v19

    :cond_9
    const/high16 v3, 0x43870000    # 270.0f

    const/high16 v7, 0x42b40000    # 90.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, -0x40800000    # -1.0f

    const/high16 v12, 0x40000000    # 2.0f

    packed-switch v1, :pswitch_data_0

    goto :goto_9

    :pswitch_0
    int-to-float v1, v5

    div-float/2addr v1, v12

    int-to-float v5, v6

    div-float/2addr v5, v12

    .line 158
    invoke-virtual {v0, v3, v1, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_9

    :pswitch_1
    int-to-float v1, v5

    div-float/2addr v1, v12

    int-to-float v5, v6

    div-float/2addr v5, v12

    .line 171
    invoke-virtual {v0, v3, v1, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 172
    invoke-virtual {v0, v8, v9}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_9

    :pswitch_2
    int-to-float v1, v5

    div-float/2addr v1, v12

    int-to-float v3, v6

    div-float/2addr v3, v12

    .line 152
    invoke-virtual {v0, v7, v1, v3}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_9

    :pswitch_3
    int-to-float v1, v5

    div-float/2addr v1, v12

    int-to-float v3, v6

    div-float/2addr v3, v12

    .line 167
    invoke-virtual {v0, v7, v1, v3}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 168
    invoke-virtual {v0, v8, v9}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_9

    .line 164
    :pswitch_4
    invoke-virtual {v0, v8, v9}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_9

    :pswitch_5
    const/high16 v1, 0x43340000    # 180.0f

    int-to-float v3, v5

    div-float/2addr v3, v12

    int-to-float v5, v6

    div-float/2addr v5, v12

    .line 155
    invoke-virtual {v0, v1, v3, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_9

    .line 161
    :pswitch_6
    invoke-virtual {v0, v9, v8}, Landroid/graphics/Matrix;->preScale(FF)Z

    :goto_9
    int-to-float v1, v10

    .line 175
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    int-to-float v3, v11

    .line 176
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v3, v5

    .line 178
    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-virtual {v0, v5, v6}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 180
    :try_start_1
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    const/16 v18, 0x1

    move-object v12, v4

    move-object/from16 v17, v0

    invoke-static/range {v12 .. v18}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 182
    invoke-virtual {v0}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OOMHeight:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "Width:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "matrix:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResourceCompressHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

.method public static getThumbBitmap(Landroid/content/Context;Landroid/net/Uri;II)Landroid/graphics/Bitmap;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move/from16 v1, p2

    move/from16 v2, p3

    .line 217
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v3, "file"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x0

    if-eqz v0, :cond_0

    .line 218
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto :goto_0

    .line 219
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v6, "content"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 220
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const-string v0, "_data"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v7, p1

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 221
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 222
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 223
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 228
    :goto_0
    new-instance v0, Landroid/media/ExifInterface;

    invoke-direct {v0, v6}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    .line 230
    new-instance v7, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v7}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v8, 0x1

    .line 231
    iput-boolean v8, v7, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 232
    invoke-static {v6, v7}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    const-string v9, "Orientation"

    .line 234
    invoke-virtual {v0, v9, v5}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v9

    .line 236
    iget v0, v7, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 237
    iget v7, v7, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-le v0, v7, :cond_1

    move v10, v0

    goto :goto_1

    :cond_1
    move v10, v7

    :goto_1
    if-le v0, v7, :cond_2

    move v11, v7

    goto :goto_2

    :cond_2
    move v11, v0

    :goto_2
    int-to-float v10, v10

    int-to-float v12, v11

    div-float/2addr v10, v12

    int-to-float v12, v1

    int-to-float v13, v2

    div-float v14, v12, v13

    cmpl-float v10, v10, v14

    if-lez v10, :cond_4

    const/4 v0, 0x1

    .line 245
    :goto_3
    div-int/lit8 v11, v11, 0x2

    if-le v11, v2, :cond_3

    shl-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 249
    :cond_3
    new-instance v7, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v7}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 250
    iput v0, v7, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_6

    :cond_4
    const/4 v11, 0x1

    .line 252
    :goto_4
    div-int/lit8 v0, v0, 0x2

    if-le v0, v1, :cond_5

    shl-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_5
    const/4 v0, 0x1

    .line 257
    :goto_5
    div-int/lit8 v7, v7, 0x2

    if-le v7, v1, :cond_6

    shl-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 262
    :cond_6
    new-instance v7, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v7}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 263
    invoke-static {v11, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 264
    iput v0, v7, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 268
    :goto_6
    :try_start_0
    invoke-static {v6, v7}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :goto_7
    move-object v6, v0

    goto :goto_8

    :catch_0
    move-exception v0

    move-object v11, v0

    .line 270
    invoke-virtual {v11}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 271
    iget v0, v7, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    shl-int/2addr v0, v8

    iput v0, v7, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 272
    invoke-static {v6, v7}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_7

    .line 274
    :goto_8
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    if-nez v6, :cond_7

    return-object v6

    .line 278
    :cond_7
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    .line 279
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v11, 0x6

    if-eq v9, v11, :cond_8

    const/16 v11, 0x8

    if-eq v9, v11, :cond_8

    if-eq v9, v4, :cond_8

    const/4 v4, 0x7

    if-ne v9, v4, :cond_9

    :cond_8
    move/from16 v21, v8

    move v8, v7

    move/from16 v7, v21

    :cond_9
    const/high16 v4, 0x43870000    # 270.0f

    const/high16 v11, 0x42b40000    # 90.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, -0x40800000    # -1.0f

    const/high16 v16, 0x40000000    # 2.0f

    packed-switch v9, :pswitch_data_0

    goto :goto_9

    :pswitch_0
    int-to-float v7, v7

    div-float v7, v7, v16

    int-to-float v8, v8

    div-float v8, v8, v16

    .line 297
    invoke-virtual {v0, v4, v7, v8}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_9

    :pswitch_1
    int-to-float v7, v7

    div-float v7, v7, v16

    int-to-float v8, v8

    div-float v8, v8, v16

    .line 310
    invoke-virtual {v0, v4, v7, v8}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 311
    invoke-virtual {v0, v14, v15}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_9

    :pswitch_2
    int-to-float v4, v7

    div-float v4, v4, v16

    int-to-float v7, v8

    div-float v7, v7, v16

    .line 291
    invoke-virtual {v0, v11, v4, v7}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_9

    :pswitch_3
    int-to-float v4, v7

    div-float v4, v4, v16

    int-to-float v7, v8

    div-float v7, v7, v16

    .line 306
    invoke-virtual {v0, v11, v4, v7}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 307
    invoke-virtual {v0, v14, v15}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_9

    .line 303
    :pswitch_4
    invoke-virtual {v0, v14, v15}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_9

    :pswitch_5
    const/high16 v4, 0x43340000    # 180.0f

    int-to-float v7, v7

    div-float v7, v7, v16

    int-to-float v8, v8

    div-float v8, v8, v16

    .line 294
    invoke-virtual {v0, v4, v7, v8}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_9

    .line 300
    :pswitch_6
    invoke-virtual {v0, v15, v14}, Landroid/graphics/Matrix;->preScale(FF)Z

    :goto_9
    const/4 v4, 0x0

    if-lez v10, :cond_b

    .line 318
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    if-le v7, v8, :cond_a

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    goto :goto_a

    :cond_a
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    :goto_a
    int-to-float v7, v7

    div-float v7, v13, v7

    .line 320
    invoke-virtual {v0, v7, v7}, Landroid/graphics/Matrix;->postScale(FF)Z

    move v4, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto :goto_b

    .line 322
    :cond_b
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    div-float v7, v12, v7

    .line 323
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float v8, v12, v8

    .line 324
    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v11

    invoke-virtual {v0, v9, v11}, Landroid/graphics/Matrix;->postScale(FF)Z

    :goto_b
    if-lez v10, :cond_d

    .line 329
    :try_start_1
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    if-le v9, v10, :cond_c

    .line 330
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    mul-int v1, v1, v9

    .line 331
    div-int/2addr v1, v2

    .line 332
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    sub-int/2addr v2, v1

    div-int/lit8 v2, v2, 0x2

    move/from16 v17, v1

    move v15, v2

    move/from16 v18, v9

    goto :goto_c

    .line 335
    :cond_c
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    mul-int v1, v1, v9

    .line 336
    div-int/2addr v1, v2

    .line 338
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sub-int/2addr v2, v1

    div-int/lit8 v2, v2, 0x2

    move/from16 v18, v1

    move/from16 v16, v2

    move/from16 v17, v9

    const/4 v15, 0x0

    goto :goto_d

    .line 341
    :cond_d
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 342
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    move/from16 v17, v1

    move/from16 v18, v2

    const/4 v15, 0x0

    :goto_c
    const/16 v16, 0x0

    :goto_d
    const/16 v20, 0x1

    move-object v14, v6

    move-object/from16 v19, v0

    .line 344
    invoke-static/range {v14 .. v20}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1

    .line 352
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 353
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_e
    return-object v0

    :catch_1
    move-exception v0

    .line 346
    invoke-virtual {v0}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 347
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OOMHeight:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "Width:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "matrix:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResourceCompressHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_f

    .line 349
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_f
    return-object v3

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

.method public static interceptBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 4

    .line 190
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 191
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 192
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sub-int v2, v0, p1

    .line 194
    div-int/lit8 v2, v2, 0x2

    sub-int v3, v1, p2

    .line 195
    div-int/lit8 v3, v3, 0x2

    if-lez v2, :cond_2

    if-gtz v3, :cond_0

    goto :goto_0

    .line 203
    :cond_0
    :try_start_0
    invoke-static {p0, v2, v3, p1, p2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 204
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_1

    .line 205
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object p1

    :catch_0
    const/4 p0, 0x0

    return-object p0

    .line 198
    :cond_2
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ignore intercept ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Util"

    invoke-static {p2, p1}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method
