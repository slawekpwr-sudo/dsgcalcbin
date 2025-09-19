.class public Lorg/apache/tools/tar/TarBuffer;
.super Ljava/lang/Object;
.source "TarBuffer.java"


# static fields
.field public static final DEFAULT_BLKSIZE:I = 0x2800

.field public static final DEFAULT_RCDSIZE:I = 0x200


# instance fields
.field private blockBuffer:[B

.field private blockSize:I

.field private currBlkIdx:I

.field private currRecIdx:I

.field private debug:Z

.field private inStream:Ljava/io/InputStream;

.field private outStream:Ljava/io/OutputStream;

.field private recordSize:I

.field private recsPerBlock:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    const/16 v0, 0x2800

    .line 67
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/tar/TarBuffer;-><init>(Ljava/io/InputStream;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;I)V
    .locals 1

    const/16 v0, 0x200

    .line 76
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/tools/tar/TarBuffer;-><init>(Ljava/io/InputStream;II)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;II)V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lorg/apache/tools/tar/TarBuffer;->inStream:Ljava/io/InputStream;

    const/4 p1, 0x0

    .line 87
    iput-object p1, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    .line 89
    invoke-direct {p0, p2, p3}, Lorg/apache/tools/tar/TarBuffer;->initialize(II)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    const/16 v0, 0x2800

    .line 97
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/tar/TarBuffer;-><init>(Ljava/io/OutputStream;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;I)V
    .locals 1

    const/16 v0, 0x200

    .line 106
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/tools/tar/TarBuffer;-><init>(Ljava/io/OutputStream;II)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;II)V
    .locals 1

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 116
    iput-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->inStream:Ljava/io/InputStream;

    .line 117
    iput-object p1, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    .line 119
    invoke-direct {p0, p2, p3}, Lorg/apache/tools/tar/TarBuffer;->initialize(II)V

    return-void
.end method

.method private flushBlock()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 421
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    if-eqz v0, :cond_0

    .line 422
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "TarBuffer.flushBlock() called."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 425
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    if-eqz v0, :cond_2

    .line 429
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    if-lez v0, :cond_1

    .line 430
    invoke-direct {p0}, Lorg/apache/tools/tar/TarBuffer;->writeBlock()V

    :cond_1
    return-void

    .line 426
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "writing to an input buffer"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private initialize(II)V
    .locals 1

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    .line 127
    iput p1, p0, Lorg/apache/tools/tar/TarBuffer;->blockSize:I

    .line 128
    iput p2, p0, Lorg/apache/tools/tar/TarBuffer;->recordSize:I

    .line 129
    iget p1, p0, Lorg/apache/tools/tar/TarBuffer;->blockSize:I

    iget p2, p0, Lorg/apache/tools/tar/TarBuffer;->recordSize:I

    div-int p2, p1, p2

    iput p2, p0, Lorg/apache/tools/tar/TarBuffer;->recsPerBlock:I

    .line 130
    new-array p1, p1, [B

    iput-object p1, p0, Lorg/apache/tools/tar/TarBuffer;->blockBuffer:[B

    .line 132
    iget-object p1, p0, Lorg/apache/tools/tar/TarBuffer;->inStream:Ljava/io/InputStream;

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    .line 133
    iput p1, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    .line 134
    iget p1, p0, Lorg/apache/tools/tar/TarBuffer;->recsPerBlock:I

    iput p1, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    goto :goto_0

    .line 136
    :cond_0
    iput v0, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    .line 137
    iput v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    :goto_0
    return-void
.end method

.method private readBlock()Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 243
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    if-eqz v0, :cond_0

    .line 244
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "ReadBlock: blkIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 247
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->inStream:Ljava/io/InputStream;

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    .line 251
    iput v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    .line 254
    iget v1, p0, Lorg/apache/tools/tar/TarBuffer;->blockSize:I

    const/4 v2, 0x0

    :cond_1
    :goto_0
    if-lez v1, :cond_4

    .line 257
    iget-object v3, p0, Lorg/apache/tools/tar/TarBuffer;->inStream:Ljava/io/InputStream;

    iget-object v4, p0, Lorg/apache/tools/tar/TarBuffer;->blockBuffer:[B

    invoke-virtual {v3, v4, v2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-nez v7, :cond_3

    if-nez v2, :cond_2

    return v0

    .line 286
    :cond_2
    iget-object v3, p0, Lorg/apache/tools/tar/TarBuffer;->blockBuffer:[B

    add-int/2addr v1, v2

    invoke-static {v3, v2, v1, v0}, Ljava/util/Arrays;->fill([BIIB)V

    goto :goto_1

    :cond_3
    int-to-long v5, v2

    add-long/2addr v5, v3

    long-to-int v2, v5

    int-to-long v5, v1

    sub-long/2addr v5, v3

    long-to-int v1, v5

    .line 294
    iget v5, p0, Lorg/apache/tools/tar/TarBuffer;->blockSize:I

    int-to-long v5, v5

    cmp-long v7, v3, v5

    if-eqz v7, :cond_1

    .line 295
    iget-boolean v5, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    if-eqz v5, :cond_1

    .line 296
    sget-object v5, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    const-string v7, "ReadBlock: INCOMPLETE READ "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v3, " of "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v3, p0, Lorg/apache/tools/tar/TarBuffer;->blockSize:I

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v3, " bytes read."

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 303
    :cond_4
    :goto_1
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    return v1

    .line 248
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "reading from an output buffer"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private writeBlock()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 402
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    if-eqz v0, :cond_0

    .line 403
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "WriteBlock: blkIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 406
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    if-eqz v0, :cond_1

    .line 410
    iget-object v1, p0, Lorg/apache/tools/tar/TarBuffer;->blockBuffer:[B

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->blockSize:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 411
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 413
    iput v3, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    .line 414
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    return-void

    .line 407
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "writing to an input buffer"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 440
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    if-eqz v0, :cond_0

    .line 441
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "TarBuffer.closeBuffer()."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 444
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 445
    invoke-direct {p0}, Lorg/apache/tools/tar/TarBuffer;->flushBlock()V

    .line 447
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    if-eq v0, v2, :cond_2

    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    if-eq v0, v2, :cond_2

    .line 449
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 451
    iput-object v1, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    goto :goto_0

    .line 453
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->inStream:Ljava/io/InputStream;

    if-eqz v0, :cond_2

    .line 454
    sget-object v2, Ljava/lang/System;->in:Ljava/io/InputStream;

    if-eq v0, v2, :cond_2

    .line 455
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->inStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 457
    iput-object v1, p0, Lorg/apache/tools/tar/TarBuffer;->inStream:Ljava/io/InputStream;

    :cond_2
    :goto_0
    return-void
.end method

.method public getBlockSize()I
    .locals 1

    .line 146
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->blockSize:I

    return v0
.end method

.method public getCurrentBlockNum()I
    .locals 1

    .line 314
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    return v0
.end method

.method public getCurrentRecordNum()I
    .locals 1

    .line 324
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public getRecordSize()I
    .locals 1

    .line 154
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->recordSize:I

    return v0
.end method

.method public isEOFRecord([B)Z
    .locals 4

    .line 174
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarBuffer;->getRecordSize()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 175
    aget-byte v3, p1, v2

    if-eqz v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public readRecord()[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 213
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    if-eqz v0, :cond_0

    .line 214
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "ReadRecord: recIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v2, " blkIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 218
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->inStream:Ljava/io/InputStream;

    if-eqz v0, :cond_2

    .line 222
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    iget v1, p0, Lorg/apache/tools/tar/TarBuffer;->recsPerBlock:I

    if-lt v0, v1, :cond_1

    .line 223
    invoke-direct {p0}, Lorg/apache/tools/tar/TarBuffer;->readBlock()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 228
    :cond_1
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->recordSize:I

    new-array v1, v0, [B

    .line 230
    iget-object v2, p0, Lorg/apache/tools/tar/TarBuffer;->blockBuffer:[B

    iget v3, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    mul-int v3, v3, v0

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 234
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    return-object v1

    .line 219
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "reading from an output buffer"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setDebug(Z)V
    .locals 0

    .line 163
    iput-boolean p1, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    return-void
.end method

.method public skipRecord()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    if-eqz v0, :cond_0

    .line 189
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "SkipRecord: recIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v2, " blkIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 193
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->inStream:Ljava/io/InputStream;

    if-eqz v0, :cond_2

    .line 197
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    iget v1, p0, Lorg/apache/tools/tar/TarBuffer;->recsPerBlock:I

    if-lt v0, v1, :cond_1

    .line 198
    invoke-direct {p0}, Lorg/apache/tools/tar/TarBuffer;->readBlock()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 203
    :cond_1
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    return-void

    .line 194
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "reading (via skip) from an output buffer"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeRecord([B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 334
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    if-eqz v0, :cond_0

    .line 335
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "WriteRecord: recIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v2, " blkIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 339
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    if-eqz v0, :cond_3

    .line 343
    array-length v0, p1

    iget v1, p0, Lorg/apache/tools/tar/TarBuffer;->recordSize:I

    if-ne v0, v1, :cond_2

    .line 350
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    iget v1, p0, Lorg/apache/tools/tar/TarBuffer;->recsPerBlock:I

    if-lt v0, v1, :cond_1

    .line 351
    invoke-direct {p0}, Lorg/apache/tools/tar/TarBuffer;->writeBlock()V

    :cond_1
    const/4 v0, 0x0

    .line 354
    iget-object v1, p0, Lorg/apache/tools/tar/TarBuffer;->blockBuffer:[B

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    iget v3, p0, Lorg/apache/tools/tar/TarBuffer;->recordSize:I

    mul-int v2, v2, v3

    invoke-static {p1, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 358
    iget p1, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    return-void

    .line 344
    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "record to write has length \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p1, "\' which is not the record size of \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget p1, p0, Lorg/apache/tools/tar/TarBuffer;->recordSize:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p1, "\'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 340
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "writing to an input buffer"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeRecord([BI)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 371
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarBuffer;->debug:Z

    if-eqz v0, :cond_0

    .line 372
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "WriteRecord: recIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v2, " blkIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->currBlkIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 376
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->outStream:Ljava/io/OutputStream;

    if-eqz v0, :cond_3

    .line 380
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->recordSize:I

    add-int/2addr v0, p2

    array-length v1, p1

    if-gt v0, v1, :cond_2

    .line 387
    iget v0, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    iget v1, p0, Lorg/apache/tools/tar/TarBuffer;->recsPerBlock:I

    if-lt v0, v1, :cond_1

    .line 388
    invoke-direct {p0}, Lorg/apache/tools/tar/TarBuffer;->writeBlock()V

    .line 391
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/tar/TarBuffer;->blockBuffer:[B

    iget v1, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    iget v2, p0, Lorg/apache/tools/tar/TarBuffer;->recordSize:I

    mul-int v1, v1, v2

    invoke-static {p1, p2, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 395
    iget p1, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/tools/tar/TarBuffer;->currRecIdx:I

    return-void

    .line 381
    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "record has length \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p1, "\' with offset \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p1, "\' which is less than the record size of \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget p1, p0, Lorg/apache/tools/tar/TarBuffer;->recordSize:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p1, "\'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 377
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "writing to an input buffer"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
