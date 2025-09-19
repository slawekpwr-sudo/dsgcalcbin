.class public Lorg/apache/tools/tar/TarInputStream;
.super Ljava/io/FilterInputStream;
.source "TarInputStream.java"


# static fields
.field private static final BUFFER_SIZE:I = 0x2000

.field private static final BYTE_MASK:I = 0xff

.field private static final LARGE_BUFFER_SIZE:I = 0x8000

.field private static final SMALL_BUFFER_SIZE:I = 0x100


# instance fields
.field protected buffer:Lorg/apache/tools/tar/TarBuffer;

.field protected currEntry:Lorg/apache/tools/tar/TarEntry;

.field protected debug:Z

.field protected entryOffset:J

.field protected entrySize:J

.field protected hasHitEOF:Z

.field protected oneBuf:[B

.field protected readBuf:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 2

    const/16 v0, 0x2800

    const/16 v1, 0x200

    .line 67
    invoke-direct {p0, p1, v0, v1}, Lorg/apache/tools/tar/TarInputStream;-><init>(Ljava/io/InputStream;II)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;I)V
    .locals 1

    const/16 v0, 0x200

    .line 76
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/tools/tar/TarInputStream;-><init>(Ljava/io/InputStream;II)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;II)V
    .locals 1

    .line 86
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 88
    new-instance v0, Lorg/apache/tools/tar/TarBuffer;

    invoke-direct {v0, p1, p2, p3}, Lorg/apache/tools/tar/TarBuffer;-><init>(Ljava/io/InputStream;II)V

    iput-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    const/4 p1, 0x0

    .line 89
    iput-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    const/4 p1, 0x1

    new-array p1, p1, [B

    .line 90
    iput-object p1, p0, Lorg/apache/tools/tar/TarInputStream;->oneBuf:[B

    const/4 p1, 0x0

    .line 91
    iput-boolean p1, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    .line 92
    iput-boolean p1, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    return-void
.end method


# virtual methods
.method public available()I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    iget-wide v0, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    iget-wide v2, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    sub-long v4, v0, v2

    const-wide/32 v6, 0x7fffffff

    cmp-long v8, v4, v6

    if-lez v8, :cond_0

    const v0, 0x7fffffff

    return v0

    :cond_0
    sub-long/2addr v0, v2

    long-to-int v1, v0

    return v1
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarBuffer;->close()V

    return-void
.end method

.method public copyEntryContents(Ljava/io/OutputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x8000

    new-array v0, v0, [B

    .line 388
    :goto_0
    array-length v1, v0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lorg/apache/tools/tar/TarInputStream;->read([BII)I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_0

    return-void

    .line 394
    :cond_0
    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0
.end method

.method public getNextEntry()Lorg/apache/tools/tar/TarEntry;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 210
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_3

    .line 211
    iget-wide v4, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    iget-wide v6, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    sub-long/2addr v4, v6

    .line 213
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    if-eqz v0, :cond_1

    .line 214
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    const-string v7, "TarInputStream: SKIP currENTRY \'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v7, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v7}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v7, "\' SZ "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-wide v7, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v7, " OFF "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-wide v7, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v7, "  skipping "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v7, " bytes"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_1
    cmp-long v0, v4, v2

    if-lez v0, :cond_2

    .line 222
    invoke-virtual {p0, v4, v5}, Lorg/apache/tools/tar/TarInputStream;->skip(J)J

    .line 225
    :cond_2
    iput-object v1, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    .line 228
    :cond_3
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarBuffer;->readRecord()[B

    move-result-object v0

    const/4 v4, 0x1

    if-nez v0, :cond_5

    .line 231
    iget-boolean v5, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    if-eqz v5, :cond_4

    .line 232
    sget-object v5, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v6, "READ NULL RECORD"

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 234
    :cond_4
    iput-boolean v4, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    goto :goto_0

    .line 235
    :cond_5
    iget-object v5, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v5, v0}, Lorg/apache/tools/tar/TarBuffer;->isEOFRecord([B)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 236
    iget-boolean v5, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    if-eqz v5, :cond_6

    .line 237
    sget-object v5, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v6, "READ EOF RECORD"

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 239
    :cond_6
    iput-boolean v4, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    .line 242
    :cond_7
    :goto_0
    iget-boolean v5, p0, Lorg/apache/tools/tar/TarInputStream;->hasHitEOF:Z

    if-eqz v5, :cond_8

    .line 243
    iput-object v1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    goto :goto_1

    .line 245
    :cond_8
    new-instance v5, Lorg/apache/tools/tar/TarEntry;

    invoke-direct {v5, v0}, Lorg/apache/tools/tar/TarEntry;-><init>([B)V

    iput-object v5, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    .line 247
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    if-eqz v0, :cond_9

    .line 248
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "TarInputStream: SET CURRENTRY \'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v6, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v6}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v6, "\' size = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v6, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v6}, Lorg/apache/tools/tar/TarEntry;->getSize()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 254
    :cond_9
    iput-wide v2, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    .line 256
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->getSize()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    .line 259
    :goto_1
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->isGNULongNameEntry()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 261
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v2, 0x100

    new-array v2, v2, [B

    .line 264
    :goto_2
    invoke-virtual {p0, v2}, Lorg/apache/tools/tar/TarInputStream;->read([B)I

    move-result v3

    if-ltz v3, :cond_a

    .line 265
    new-instance v5, Ljava/lang/String;

    const/4 v6, 0x0

    invoke-direct {v5, v2, v6, v3}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    .line 267
    :cond_a
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarInputStream;->getNextEntry()Lorg/apache/tools/tar/TarEntry;

    .line 268
    iget-object v2, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    if-nez v2, :cond_b

    return-object v1

    .line 274
    :cond_b
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    if-lez v1, :cond_c

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    sub-int/2addr v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v1

    if-nez v1, :cond_c

    .line 276
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    sub-int/2addr v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 278
    :cond_c
    iget-object v1, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/apache/tools/tar/TarEntry;->setName(Ljava/lang/String;)V

    .line 281
    :cond_d
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->currEntry:Lorg/apache/tools/tar/TarEntry;

    return-object v0
.end method

.method public getRecordSize()I
    .locals 1

    .line 119
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarBuffer;->getRecordSize()I

    move-result v0

    return v0
.end method

.method public mark(I)V
    .locals 0

    return-void
.end method

.method public markSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 293
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->oneBuf:[B

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/apache/tools/tar/TarInputStream;->read([BII)I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 294
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->oneBuf:[B

    aget-byte v0, v0, v1

    and-int/lit16 v2, v0, 0xff

    :goto_0
    return v2
.end method

.method public read([BII)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 313
    iget-wide v0, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    iget-wide v2, p0, Lorg/apache/tools/tar/TarInputStream;->entrySize:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    int-to-long v4, p3

    add-long/2addr v4, v0

    cmp-long v6, v4, v2

    if-lez v6, :cond_1

    sub-long/2addr v2, v0

    long-to-int p3, v2

    .line 321
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 322
    array-length v2, v0

    if-le p3, v2, :cond_2

    array-length v0, v0

    goto :goto_0

    :cond_2
    move v0, p3

    .line 325
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    invoke-static {v2, v1, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 327
    iget-object v2, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    array-length v3, v2

    if-lt v0, v3, :cond_3

    const/4 v2, 0x0

    .line 328
    iput-object v2, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    goto :goto_1

    .line 330
    :cond_3
    array-length v3, v2

    sub-int/2addr v3, v0

    .line 331
    new-array v4, v3, [B

    .line 333
    invoke-static {v2, v0, v4, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 335
    iput-object v4, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    :goto_1
    add-int/lit8 v2, v0, 0x0

    sub-int/2addr p3, v0

    add-int/2addr p2, v0

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_2
    if-lez p3, :cond_7

    .line 344
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarBuffer;->readRecord()[B

    move-result-object v0

    if-eqz v0, :cond_6

    .line 353
    array-length v3, v0

    if-le v3, p3, :cond_5

    .line 356
    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr v3, p3

    .line 358
    new-array v4, v3, [B

    iput-object v4, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    .line 360
    iget-object v4, p0, Lorg/apache/tools/tar/TarInputStream;->readBuf:[B

    invoke-static {v0, p3, v4, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v3, p3

    goto :goto_3

    .line 364
    :cond_5
    invoke-static {v0, v1, p1, p2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_3
    add-int/2addr v2, v3

    sub-int/2addr p3, v3

    add-int/2addr p2, v3

    goto :goto_2

    .line 348
    :cond_6
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "unexpected EOF with "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p3, " bytes unread"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 372
    :cond_7
    iget-wide p1, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    int-to-long v0, v2

    add-long/2addr p1, v0

    iput-wide p1, p0, Lorg/apache/tools/tar/TarInputStream;->entryOffset:J

    return v2
.end method

.method public reset()V
    .locals 0

    return-void
.end method

.method public setDebug(Z)V
    .locals 1

    .line 101
    iput-boolean p1, p0, Lorg/apache/tools/tar/TarInputStream;->debug:Z

    .line 102
    iget-object v0, p0, Lorg/apache/tools/tar/TarInputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0, p1}, Lorg/apache/tools/tar/TarBuffer;->setDebug(Z)V

    return-void
.end method

.method public skip(J)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2000

    new-array v0, v0, [B

    move-wide v1, p1

    :goto_0
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_2

    .line 159
    array-length v3, v0

    int-to-long v3, v3

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    array-length v3, v0

    int-to-long v3, v3

    goto :goto_1

    :cond_0
    move-wide v3, v1

    :goto_1
    long-to-int v4, v3

    const/4 v3, 0x0

    .line 160
    invoke-virtual {p0, v0, v3, v4}, Lorg/apache/tools/tar/TarInputStream;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    goto :goto_2

    :cond_1
    int-to-long v3, v3

    sub-long/2addr v1, v3

    goto :goto_0

    :cond_2
    :goto_2
    sub-long/2addr p1, v1

    return-wide p1
.end method
