.class public Lcom/yanhua/femv2/utils/ZipFiles;
.super Ljava/lang/Object;
.source "ZipFiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String;

.field private static bufSize:I


# instance fields
.field private buf:[B

.field private currentIndex:I

.field private mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

.field private percentage:I

.field private readBytes:I

.field private totalCount:I

.field private unZipCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private zipEntry:Lorg/apache/tools/zip/ZipEntry;

.field private zipFile:Lorg/apache/tools/zip/ZipFile;

.field private zipOut:Lorg/apache/tools/zip/ZipOutputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const-class v0, Lcom/yanhua/femv2/utils/ZipFiles;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/utils/ZipFiles;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x200

    .line 41
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/utils/ZipFiles;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    sput p1, Lcom/yanhua/femv2/utils/ZipFiles;->bufSize:I

    .line 46
    sget p1, Lcom/yanhua/femv2/utils/ZipFiles;->bufSize:I

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/yanhua/femv2/utils/ZipFiles;->buf:[B

    .line 47
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lcom/yanhua/femv2/utils/ZipFiles;->unZipCount:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private getTotalFileCount(Ljava/util/Enumeration;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 276
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 278
    invoke-interface {p1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return v0
.end method


# virtual methods
.method public setCallback(Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    return-void
.end method

.method public unZip(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 120
    :try_start_0
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    const v7, 0x7f1000f7

    if-nez v6, :cond_1

    .line 123
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    move-result v6

    if-nez v6, :cond_1

    .line 124
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v2

    invoke-virtual {v2, v7}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 126
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    .line 125
    invoke-interface {v0, v2, v5}, Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return v3

    .line 131
    :cond_1
    new-instance v5, Lorg/apache/tools/zip/ZipFile;

    invoke-direct {v5, v0}, Lorg/apache/tools/zip/ZipFile;-><init>(Ljava/lang/String;)V

    iput-object v5, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipFile:Lorg/apache/tools/zip/ZipFile;

    .line 132
    iget-object v5, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipFile:Lorg/apache/tools/zip/ZipFile;

    invoke-virtual {v5}, Lorg/apache/tools/zip/ZipFile;->getEntries()Ljava/util/Enumeration;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/yanhua/femv2/utils/ZipFiles;->getTotalFileCount(Ljava/util/Enumeration;)I

    move-result v5

    .line 133
    sget-object v6, Lcom/yanhua/femv2/utils/ZipFiles;->TAG:Ljava/lang/String;

    const-string v8, "Total files: %d"

    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v3

    invoke-static {v8, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 136
    iget-object v6, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipFile:Lorg/apache/tools/zip/ZipFile;

    invoke-virtual {v6}, Lorg/apache/tools/zip/ZipFile;->getEntries()Ljava/util/Enumeration;

    move-result-object v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4

    move-object v8, v4

    const/4 v4, 0x0

    :goto_0
    :try_start_1
    invoke-interface {v6}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v12

    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    if-eqz v12, :cond_10

    .line 137
    invoke-interface {v6}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/apache/tools/zip/ZipEntry;

    iput-object v12, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipEntry:Lorg/apache/tools/zip/ZipEntry;

    add-int/2addr v4, v9

    .line 141
    new-instance v12, Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipEntry:Lorg/apache/tools/zip/ZipEntry;

    invoke-virtual {v9}, Lorg/apache/tools/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v12, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    .line 142
    :try_start_2
    sget-object v8, Lcom/yanhua/femv2/utils/ZipFiles;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u89e3\u538b\u540e\u5b58\u653e\u6587\u4ef6\uff1a"

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object v8, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipEntry:Lorg/apache/tools/zip/ZipEntry;

    invoke-virtual {v8}, Lorg/apache/tools/zip/ZipEntry;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_5

    .line 144
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_3

    :cond_2
    move v7, v4

    goto/16 :goto_3

    .line 146
    :cond_3
    invoke-virtual {v12}, Ljava/io/File;->mkdirs()Z

    move-result v8

    if-nez v8, :cond_2

    .line 147
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    if-eqz v0, :cond_4

    .line 148
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v2

    invoke-virtual {v2, v7}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 149
    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    .line 148
    invoke-interface {v0, v2, v4}, Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return v3

    .line 166
    :cond_5
    invoke-virtual {v12}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    .line 167
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_7

    .line 168
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    move-result v9

    if-nez v9, :cond_7

    .line 169
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    if-eqz v0, :cond_6

    .line 170
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v2

    invoke-virtual {v2, v7}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 171
    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    .line 170
    invoke-interface {v0, v2, v4}, Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return v3

    .line 176
    :cond_7
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_9

    .line 177
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    move-result v8

    if-nez v8, :cond_9

    .line 178
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    if-eqz v0, :cond_8

    .line 179
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v2

    const v4, 0x7f100118

    invoke-virtual {v2, v4}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 180
    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    .line 179
    invoke-interface {v0, v2, v4}, Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    return v3

    .line 184
    :cond_9
    iget-object v8, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipFile:Lorg/apache/tools/zip/ZipFile;

    iget-object v9, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipEntry:Lorg/apache/tools/zip/ZipEntry;

    invoke-virtual {v8, v9}, Lorg/apache/tools/zip/ZipFile;->getInputStream(Lorg/apache/tools/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v8
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 219
    :try_start_3
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 232
    :goto_1
    :try_start_4
    iget-object v15, v1, Lcom/yanhua/femv2/utils/ZipFiles;->buf:[B

    invoke-virtual {v8, v15}, Ljava/io/InputStream;->read([B)I

    move-result v15

    iput v15, v1, Lcom/yanhua/femv2/utils/ZipFiles;->readBytes:I

    if-lez v15, :cond_a

    .line 233
    iget-object v15, v1, Lcom/yanhua/femv2/utils/ZipFiles;->buf:[B

    iget v7, v1, Lcom/yanhua/femv2/utils/ZipFiles;->readBytes:I

    invoke-virtual {v9, v15, v3, v7}, Ljava/io/FileOutputStream;->write([BII)V

    const v7, 0x7f1000f7

    goto :goto_1

    .line 235
    :cond_a
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V

    .line 236
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    int-to-double v7, v4

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    mul-double v7, v7, v16

    move v15, v4

    int-to-double v3, v5

    div-double/2addr v7, v3

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    mul-double v7, v7, v3

    add-double/2addr v7, v13

    double-to-int v3, v7

    .line 243
    iget-object v4, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    if-eqz v4, :cond_d

    iget v4, v1, Lcom/yanhua/femv2/utils/ZipFiles;->percentage:I

    if-ne v4, v3, :cond_b

    iget v4, v1, Lcom/yanhua/femv2/utils/ZipFiles;->currentIndex:I

    move v7, v15

    if-ne v4, v7, :cond_c

    iget v4, v1, Lcom/yanhua/femv2/utils/ZipFiles;->totalCount:I

    if-eq v4, v5, :cond_e

    goto :goto_2

    :cond_b
    move v7, v15

    .line 245
    :cond_c
    :goto_2
    iget-object v4, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    invoke-interface {v4, v3, v7, v5, v0}, Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;->status(IIILjava/lang/String;)V

    .line 246
    iput v3, v1, Lcom/yanhua/femv2/utils/ZipFiles;->percentage:I

    .line 247
    iput v7, v1, Lcom/yanhua/femv2/utils/ZipFiles;->currentIndex:I

    .line 248
    iput v5, v1, Lcom/yanhua/femv2/utils/ZipFiles;->totalCount:I

    goto :goto_3

    :cond_d
    move v7, v15

    :cond_e
    :goto_3
    move v4, v7

    move-object v8, v12

    const/4 v3, 0x0

    const v7, 0x7f1000f7

    const/4 v9, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception v0

    move-object v2, v0

    .line 221
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 223
    :try_start_5
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipFile:Lorg/apache/tools/zip/ZipFile;

    invoke-virtual {v0}, Lorg/apache/tools/zip/ZipFile;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    .line 225
    :try_start_6
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 227
    :goto_4
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    if-eqz v0, :cond_f

    .line 228
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;->error(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2

    :cond_f
    const/4 v2, 0x0

    return v2

    :catch_2
    move-exception v0

    move-object v2, v0

    goto :goto_5

    .line 252
    :cond_10
    :try_start_7
    iget-object v2, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipFile:Lorg/apache/tools/zip/ZipFile;

    invoke-virtual {v2}, Lorg/apache/tools/zip/ZipFile;->close()V

    .line 253
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 254
    sget-object v4, Lcom/yanhua/femv2/utils/ZipFiles;->TAG:Ljava/lang/String;

    const-string v5, "used time(ms):%d\r\nSeconds:%d"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    sub-long/2addr v2, v10

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/4 v9, 0x0

    aput-object v7, v6, v9

    long-to-double v2, v2

    const-wide v10, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v10

    add-double/2addr v2, v13

    double-to-int v2, v2

    .line 255
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v6, v3

    .line 254
    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    iget-object v2, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    if-eqz v2, :cond_11

    .line 257
    iget-object v2, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    invoke-interface {v2, v0}, Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;->success(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    :cond_11
    const/4 v0, 0x1

    return v0

    :catch_3
    move-exception v0

    move-object v2, v0

    move-object v12, v8

    goto :goto_5

    :catch_4
    move-exception v0

    move-object v2, v0

    move-object v12, v4

    .line 259
    :goto_5
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 261
    :try_start_8
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->zipFile:Lorg/apache/tools/zip/ZipFile;

    invoke-virtual {v0}, Lorg/apache/tools/zip/ZipFile;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5

    goto :goto_6

    :catch_5
    move-exception v0

    .line 263
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 265
    :goto_6
    iget-object v0, v1, Lcom/yanhua/femv2/utils/ZipFiles;->mCallback:Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;

    if-eqz v0, :cond_13

    .line 266
    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v12, :cond_12

    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    :cond_12
    const-string v3, "FilePath is null."

    :goto_7
    invoke-interface {v0, v2, v3}, Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    const/4 v2, 0x0

    return v2
.end method
