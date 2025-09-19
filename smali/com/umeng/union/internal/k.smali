.class public Lcom/umeng/union/internal/k;
.super Ljava/lang/Object;
.source "UMUnionCloud.java"


# static fields
.field private static final a:Ljava/lang/String; = "Net"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 11

    const-string v0, "material download consume:"

    const-string v1, "Net"

    .line 129
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    .line 131
    :try_start_0
    new-instance v8, Ljava/net/URL;

    invoke-direct {v8, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v8}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v8, 0x7530

    .line 134
    :try_start_1
    invoke-virtual {p1, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 135
    invoke-virtual {p1, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 136
    new-instance v8, Ljava/io/BufferedInputStream;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 137
    invoke-static {v8}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 138
    invoke-static {v8}, Lcom/umeng/union/internal/k;->a(Ljava/io/Closeable;)V

    if-eqz v9, :cond_1

    .line 141
    invoke-static {p0}, Lcom/umeng/union/internal/x0;->a(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object p0

    .line 142
    iget v8, p0, Landroid/graphics/Point;->x:I

    iget p0, p0, Landroid/graphics/Point;->y:I

    invoke-static {v8, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 143
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    if-le v8, p0, :cond_0

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    if-lez v8, :cond_0

    .line 144
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    mul-int v8, v8, p0

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    div-int/2addr v8, v10

    .line 145
    invoke-static {v9, p0, v8, v7}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 146
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    move-object p0, v9

    goto :goto_0

    :cond_1
    move-object p0, v4

    .line 153
    :goto_0
    :try_start_2
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    new-array p1, v5, [Ljava/lang/Object;

    aput-object v0, p1, v6

    .line 158
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, p1, v7

    invoke-static {v1, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    :catchall_0
    move-exception p0

    .line 159
    :try_start_3
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 160
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    :try_start_4
    new-array p1, v7, [Ljava/lang/Object;

    .line 162
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    aput-object p0, p1, v6

    invoke-static {v1, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    new-array p0, v5, [Ljava/lang/Object;

    aput-object v0, p0, v6

    .line 164
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v2

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, p0, v7

    invoke-static {v1, p0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v4

    :catchall_2
    move-exception p0

    new-array p1, v5, [Ljava/lang/Object;

    aput-object v0, p1, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, p1, v7

    invoke-static {v1, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 165
    throw p0
.end method

.method public static a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 3
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 4
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-static {v2, v1}, Lcom/umeng/union/internal/k;->b([BLjava/io/ByteArrayOutputStream;)V

    .line 7
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    invoke-static {v2, v0}, Lcom/umeng/union/internal/k;->a([B[B)[B

    move-result-object v2

    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 12
    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 13
    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const-string v6, "POST"

    .line 14
    invoke-virtual {p1, v6}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const v6, 0xea60

    .line 15
    invoke-virtual {p1, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 16
    invoke-virtual {p1, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const-string v6, "Content-Type"

    const-string v7, "application/octet-stream"

    .line 17
    invoke-virtual {p1, v6, v7}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "appkey"

    .line 18
    invoke-virtual {p1, v6, p2}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    array-length p2, v2

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    const/4 p2, 0x1

    .line 20
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 21
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    .line 22
    invoke-virtual {v6, v2}, Ljava/io/OutputStream;->write([B)V

    .line 23
    invoke-static {v6}, Lcom/umeng/union/internal/k;->a(Ljava/io/Closeable;)V

    .line 24
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v6, 0x190

    if-ge v2, v6, :cond_0

    .line 27
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    goto :goto_0

    .line 29
    :cond_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v6

    .line 31
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->reset()V

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    const/16 v8, 0x4000

    new-array v8, v8, [B

    .line 35
    :goto_1
    invoke-virtual {v6, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_1

    .line 36
    invoke-virtual {v1, v8, v7, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 38
    :cond_1
    invoke-static {v6}, Lcom/umeng/union/internal/k;->a(Ljava/io/Closeable;)V

    .line 41
    :cond_2
    :try_start_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    :goto_2
    const/16 p1, 0xc8

    if-ne v2, p1, :cond_3

    .line 45
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    invoke-static {v6, v0}, Lcom/umeng/union/internal/k;->a([B[B)[B

    move-result-object v0

    .line 46
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 47
    invoke-static {v0, v1}, Lcom/umeng/union/internal/k;->a([BLjava/io/ByteArrayOutputStream;)V

    .line 49
    :cond_3
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    .line 50
    invoke-static {}, Lcom/umeng/union/common/UMUnionLog;->isEnable()Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x4

    new-array v6, v1, [Ljava/lang/Object;

    const-string v8, "request url: "

    aput-object v8, v6, v7

    aput-object v5, v6, p2

    const/4 v5, 0x2

    const-string v8, "\n"

    aput-object v8, v6, v5

    const/4 v8, 0x3

    aput-object p0, v6, v8

    const-string p0, "Net"

    .line 51
    invoke-static {p0, v6}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-ne v2, p1, :cond_4

    .line 54
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v9, "imp"

    .line 56
    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v9, "clk"

    .line 57
    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 59
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_4
    move-object v6, v0

    :goto_3
    new-array v1, v1, [Ljava/lang/Object;

    const-string v9, "response:\n"

    aput-object v9, v1, v7

    aput-object v6, v1, p2

    const-string p2, "\nconsume:"

    aput-object p2, v1, v5

    .line 61
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, v1, v8

    invoke-static {p0, v1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    if-ne v2, p1, :cond_6

    .line 64
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 66
    :cond_6
    new-instance p0, Ljava/lang/Exception;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "response code "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(Ljava/io/Closeable;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 166
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static a([BLjava/io/ByteArrayOutputStream;)V
    .locals 3

    .line 67
    :try_start_0
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 p0, 0x400

    new-array p0, p0, [B

    .line 70
    :goto_0
    invoke-virtual {v0, p0}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    .line 71
    invoke-virtual {p1, p0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {v0}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static a(ZLcom/umeng/union/internal/p;Ljava/lang/String;)Z
    .locals 23

    move-object/from16 v1, p1

    const-string v2, " consume:"

    const-string v3, "host:"

    const-string v4, "click "

    const-string v5, "show "

    const-string v6, "Net"

    .line 79
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v7, 0x1

    if-eqz v0, :cond_0

    return v7

    .line 82
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-string/jumbo v11, "unknown"

    const/4 v14, 0x3

    const/4 v15, 0x2

    const/4 v10, 0x6

    const/16 v17, 0x0

    .line 86
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    const-wide/16 v20, 0x3e8

    div-long v18, v18, v20
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v0, "__TS__"

    .line 87
    :try_start_1
    invoke-static/range {v18 .. v19}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v13, p2

    invoke-virtual {v13, v0, v12}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 88
    new-instance v12, Ljava/net/URL;

    invoke-direct {v12, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 89
    invoke-virtual {v12}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v11

    .line 90
    invoke-virtual {v12}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const-string v12, "GET"

    .line 91
    invoke-virtual {v0, v12}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v12, 0x7530

    .line 92
    invoke-virtual {v0, v12}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 93
    invoke-virtual {v0, v12}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 94
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v13, 0x190

    if-ge v12, v13, :cond_1

    .line 96
    :try_start_2
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v13

    invoke-static {v13}, Lcom/umeng/union/internal/k;->a(Ljava/io/Closeable;)V

    goto :goto_0

    .line 98
    :cond_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v13

    invoke-static {v13}, Lcom/umeng/union/internal/k;->a(Ljava/io/Closeable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 101
    :goto_0
    :try_start_3
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    :try_start_4
    new-array v0, v10, [Ljava/lang/Object;

    if-eqz p0, :cond_2

    move-object v13, v4

    goto :goto_1

    :cond_2
    move-object v13, v5

    :goto_1
    aput-object v13, v0, v17

    .line 104
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v0, v7

    const-string v13, " code:"

    aput-object v13, v0, v15

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v0, v14

    const/4 v13, 0x4

    aput-object v2, v0, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v21

    sub-long v21, v21, v8

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    const/16 v16, 0x5

    aput-object v13, v0, v16

    invoke-static {v6, v0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/16 v2, 0xc8

    if-ne v12, v2, :cond_5

    if-eq v12, v2, :cond_4

    if-eqz p0, :cond_3

    .line 113
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    invoke-virtual {v0, v1, v11, v12}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/internal/p;Ljava/lang/String;I)V

    goto :goto_2

    .line 115
    :cond_3
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    invoke-virtual {v0, v1, v11, v12}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;Ljava/lang/String;I)V

    :cond_4
    :goto_2
    return v7

    :cond_5
    if-eq v12, v2, :cond_8

    if-eqz p0, :cond_7

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_3

    :catchall_2
    move-exception v0

    const/4 v12, -0x1

    :goto_3
    :try_start_5
    new-array v10, v10, [Ljava/lang/Object;

    if-eqz p0, :cond_6

    goto :goto_4

    :cond_6
    move-object v4, v5

    :goto_4
    aput-object v4, v10, v17

    .line 116
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v10, v7

    const-string v3, " error:"

    aput-object v3, v10, v15

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v10, v14

    const/4 v3, 0x4

    aput-object v2, v10, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v8

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v2, 0x5

    aput-object v0, v10, v2

    invoke-static {v6, v10}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    const/16 v2, 0xc8

    if-eq v12, v2, :cond_8

    if-eqz p0, :cond_7

    .line 120
    :goto_5
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    invoke-virtual {v0, v1, v11, v12}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/internal/p;Ljava/lang/String;I)V

    goto :goto_6

    .line 122
    :cond_7
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    invoke-virtual {v0, v1, v11, v12}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;Ljava/lang/String;I)V

    :cond_8
    :goto_6
    return v17

    :catchall_3
    move-exception v0

    const/16 v2, 0xc8

    if-eq v12, v2, :cond_a

    if-eqz p0, :cond_9

    .line 123
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v2

    invoke-virtual {v2, v1, v11, v12}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/internal/p;Ljava/lang/String;I)V

    goto :goto_7

    .line 125
    :cond_9
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v2

    invoke-virtual {v2, v1, v11, v12}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;Ljava/lang/String;I)V

    .line 128
    :cond_a
    :goto_7
    throw v0
.end method

.method private static a([B[B)[B
    .locals 3

    if-eqz p0, :cond_1

    .line 74
    array-length v0, p0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 77
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 78
    aget-byte v1, p0, v0

    array-length v2, p1

    rem-int v2, v0, v2

    aget-byte v2, p1, v2

    xor-int/2addr v1, v2

    and-int/lit16 v2, v0, 0xff

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object p0
.end method

.method private static b([BLjava/io/ByteArrayOutputStream;)V
    .locals 1

    .line 1
    :try_start_0
    new-instance v0, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v0, p1}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 2
    invoke-virtual {v0, p0}, Ljava/util/zip/GZIPOutputStream;->write([B)V

    .line 3
    invoke-virtual {v0}, Ljava/util/zip/GZIPOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
