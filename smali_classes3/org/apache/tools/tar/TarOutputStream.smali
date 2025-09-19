.class public Lorg/apache/tools/tar/TarOutputStream;
.super Ljava/io/FilterOutputStream;
.source "TarOutputStream.java"


# static fields
.field public static final LONGFILE_ERROR:I = 0x0

.field public static final LONGFILE_GNU:I = 0x2

.field public static final LONGFILE_TRUNCATE:I = 0x1


# instance fields
.field protected assemBuf:[B

.field protected assemLen:I

.field protected buffer:Lorg/apache/tools/tar/TarBuffer;

.field private closed:Z

.field protected currBytes:J

.field protected currName:Ljava/lang/String;

.field protected currSize:J

.field protected debug:Z

.field protected longFileMode:I

.field protected oneBuf:[B

.field protected recordBuf:[B


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 2

    const/16 v0, 0x2800

    const/16 v1, 0x200

    .line 66
    invoke-direct {p0, p1, v0, v1}, Lorg/apache/tools/tar/TarOutputStream;-><init>(Ljava/io/OutputStream;II)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;I)V
    .locals 1

    const/16 v0, 0x200

    .line 75
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/tools/tar/TarOutputStream;-><init>(Ljava/io/OutputStream;II)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;II)V
    .locals 2

    .line 85
    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/4 v0, 0x0

    .line 56
    iput v0, p0, Lorg/apache/tools/tar/TarOutputStream;->longFileMode:I

    .line 59
    iput-boolean v0, p0, Lorg/apache/tools/tar/TarOutputStream;->closed:Z

    .line 87
    new-instance v1, Lorg/apache/tools/tar/TarBuffer;

    invoke-direct {v1, p1, p2, p3}, Lorg/apache/tools/tar/TarBuffer;-><init>(Ljava/io/OutputStream;II)V

    iput-object v1, p0, Lorg/apache/tools/tar/TarOutputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    .line 88
    iput-boolean v0, p0, Lorg/apache/tools/tar/TarOutputStream;->debug:Z

    .line 89
    iput v0, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    .line 90
    new-array p1, p3, [B

    iput-object p1, p0, Lorg/apache/tools/tar/TarOutputStream;->assemBuf:[B

    .line 91
    new-array p1, p3, [B

    iput-object p1, p0, Lorg/apache/tools/tar/TarOutputStream;->recordBuf:[B

    const/4 p1, 0x1

    new-array p1, p1, [B

    .line 92
    iput-object p1, p0, Lorg/apache/tools/tar/TarOutputStream;->oneBuf:[B

    return-void
.end method

.method private writeEOFRecord()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 347
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/tar/TarOutputStream;->recordBuf:[B

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 348
    aput-byte v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 351
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0, v2}, Lorg/apache/tools/tar/TarBuffer;->writeRecord([B)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    iget-boolean v0, p0, Lorg/apache/tools/tar/TarOutputStream;->closed:Z

    if-nez v0, :cond_0

    .line 145
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarOutputStream;->finish()V

    .line 146
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarBuffer;->close()V

    .line 147
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    const/4 v0, 0x1

    .line 148
    iput-boolean v0, p0, Lorg/apache/tools/tar/TarOutputStream;->closed:Z

    :cond_0
    return-void
.end method

.method public closeEntry()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    iget v0, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    if-lez v0, :cond_1

    .line 219
    :goto_0
    iget-object v1, p0, Lorg/apache/tools/tar/TarOutputStream;->assemBuf:[B

    array-length v2, v1

    const/4 v3, 0x0

    if-ge v0, v2, :cond_0

    .line 220
    aput-byte v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 223
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0, v1}, Lorg/apache/tools/tar/TarBuffer;->writeRecord([B)V

    .line 225
    iget-wide v0, p0, Lorg/apache/tools/tar/TarOutputStream;->currBytes:J

    iget v2, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    int-to-long v4, v2

    add-long/2addr v0, v4

    iput-wide v0, p0, Lorg/apache/tools/tar/TarOutputStream;->currBytes:J

    .line 226
    iput v3, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    .line 229
    :cond_1
    iget-wide v0, p0, Lorg/apache/tools/tar/TarOutputStream;->currBytes:J

    iget-wide v2, p0, Lorg/apache/tools/tar/TarOutputStream;->currSize:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    return-void

    .line 230
    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "entry \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/tar/TarOutputStream;->currName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "\' closed at \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-wide v2, p0, Lorg/apache/tools/tar/TarOutputStream;->currBytes:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v2, "\' before the \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-wide v2, p0, Lorg/apache/tools/tar/TarOutputStream;->currSize:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v2, "\' bytes specified in the header were written"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public finish()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    invoke-direct {p0}, Lorg/apache/tools/tar/TarOutputStream;->writeEOFRecord()V

    .line 134
    invoke-direct {p0}, Lorg/apache/tools/tar/TarOutputStream;->writeEOFRecord()V

    return-void
.end method

.method public getRecordSize()I
    .locals 1

    .line 158
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0}, Lorg/apache/tools/tar/TarBuffer;->getRecordSize()I

    move-result v0

    return v0
.end method

.method public putNextEntry(Lorg/apache/tools/tar/TarEntry;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 174
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x64

    if-lt v0, v1, :cond_2

    .line 176
    iget v0, p0, Lorg/apache/tools/tar/TarOutputStream;->longFileMode:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_0

    .line 179
    new-instance v0, Lorg/apache/tools/tar/TarEntry;

    const/16 v1, 0x4c

    const-string v2, "././@LongLink"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/tar/TarEntry;-><init>(Ljava/lang/String;B)V

    .line 182
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v3

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/tar/TarEntry;->setSize(J)V

    .line 183
    invoke-virtual {p0, v0}, Lorg/apache/tools/tar/TarOutputStream;->putNextEntry(Lorg/apache/tools/tar/TarEntry;)V

    .line 184
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/tar/TarOutputStream;->write([B)V

    const/4 v0, 0x0

    .line 185
    invoke-virtual {p0, v0}, Lorg/apache/tools/tar/TarOutputStream;->write(I)V

    .line 186
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarOutputStream;->closeEntry()V

    goto :goto_0

    :cond_0
    if-ne v0, v3, :cond_1

    goto :goto_0

    .line 188
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "file name \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "\' is too long ( > "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p1, " bytes)"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 194
    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->recordBuf:[B

    invoke-virtual {p1, v0}, Lorg/apache/tools/tar/TarEntry;->writeEntryHeader([B)V

    .line 195
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    iget-object v1, p0, Lorg/apache/tools/tar/TarOutputStream;->recordBuf:[B

    invoke-virtual {v0, v1}, Lorg/apache/tools/tar/TarBuffer;->writeRecord([B)V

    const-wide/16 v0, 0x0

    .line 197
    iput-wide v0, p0, Lorg/apache/tools/tar/TarOutputStream;->currBytes:J

    .line 199
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 200
    iput-wide v0, p0, Lorg/apache/tools/tar/TarOutputStream;->currSize:J

    goto :goto_1

    .line 202
    :cond_3
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getSize()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/tools/tar/TarOutputStream;->currSize:J

    .line 204
    :goto_1
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/tar/TarOutputStream;->currName:Ljava/lang/String;

    return-void
.end method

.method public setBufferDebug(Z)V
    .locals 1

    .line 122
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0, p1}, Lorg/apache/tools/tar/TarBuffer;->setDebug(Z)V

    return-void
.end method

.method public setDebug(Z)V
    .locals 0

    .line 113
    iput-boolean p1, p0, Lorg/apache/tools/tar/TarOutputStream;->debug:Z

    return-void
.end method

.method public setLongFileMode(I)V
    .locals 0

    .line 103
    iput p1, p0, Lorg/apache/tools/tar/TarOutputStream;->longFileMode:I

    return-void
.end method

.method public write(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 246
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->oneBuf:[B

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    .line 248
    invoke-virtual {p0, v0, v1, p1}, Lorg/apache/tools/tar/TarOutputStream;->write([BII)V

    return-void
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 260
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lorg/apache/tools/tar/TarOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 278
    iget-wide v0, p0, Lorg/apache/tools/tar/TarOutputStream;->currBytes:J

    int-to-long v2, p3

    add-long/2addr v0, v2

    iget-wide v2, p0, Lorg/apache/tools/tar/TarOutputStream;->currSize:J

    cmp-long v4, v0, v2

    if-gtz v4, :cond_4

    .line 293
    iget v0, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    if-lez v0, :cond_1

    add-int v1, v0, p3

    .line 294
    iget-object v2, p0, Lorg/apache/tools/tar/TarOutputStream;->recordBuf:[B

    array-length v3, v2

    if-lt v1, v3, :cond_0

    .line 295
    array-length v1, v2

    sub-int/2addr v1, v0

    .line 297
    iget-object v3, p0, Lorg/apache/tools/tar/TarOutputStream;->assemBuf:[B

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 299
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->recordBuf:[B

    iget v2, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    invoke-static {p1, p2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 301
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    iget-object v2, p0, Lorg/apache/tools/tar/TarOutputStream;->recordBuf:[B

    invoke-virtual {v0, v2}, Lorg/apache/tools/tar/TarBuffer;->writeRecord([B)V

    .line 303
    iget-wide v2, p0, Lorg/apache/tools/tar/TarOutputStream;->currBytes:J

    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->recordBuf:[B

    array-length v0, v0

    int-to-long v5, v0

    add-long/2addr v2, v5

    iput-wide v2, p0, Lorg/apache/tools/tar/TarOutputStream;->currBytes:J

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    .line 306
    iput v4, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    goto :goto_0

    .line 308
    :cond_0
    iget-object v1, p0, Lorg/apache/tools/tar/TarOutputStream;->assemBuf:[B

    invoke-static {p1, p2, v1, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, p3

    .line 312
    iget v0, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    add-int/2addr v0, p3

    iput v0, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    sub-int/2addr p3, p3

    :cond_1
    :goto_0
    if-lez p3, :cond_3

    .line 323
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->recordBuf:[B

    array-length v0, v0

    if-ge p3, v0, :cond_2

    .line 324
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->assemBuf:[B

    iget v1, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 327
    iget p1, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/apache/tools/tar/TarOutputStream;->assemLen:I

    goto :goto_1

    .line 332
    :cond_2
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->buffer:Lorg/apache/tools/tar/TarBuffer;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/tar/TarBuffer;->writeRecord([BI)V

    .line 334
    iget-object v0, p0, Lorg/apache/tools/tar/TarOutputStream;->recordBuf:[B

    array-length v0, v0

    .line 336
    iget-wide v1, p0, Lorg/apache/tools/tar/TarOutputStream;->currBytes:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lorg/apache/tools/tar/TarOutputStream;->currBytes:J

    sub-int/2addr p3, v0

    add-int/2addr p2, v0

    goto :goto_0

    :cond_3
    :goto_1
    return-void

    .line 279
    :cond_4
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "request to write \'"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p3, "\' bytes exceeds size in header of \'"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-wide v0, p0, Lorg/apache/tools/tar/TarOutputStream;->currSize:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string p3, "\' bytes for entry \'"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p3, p0, Lorg/apache/tools/tar/TarOutputStream;->currName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p3, "\'"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
