.class public Lorg/apache/tools/ant/util/ReaderInputStream;
.super Ljava/io/InputStream;
.source "ReaderInputStream.java"


# static fields
.field private static final BYTE_MASK:I = 0xff


# instance fields
.field private begin:I

.field private encoding:Ljava/lang/String;

.field private in:Ljava/io/Reader;

.field private slack:[B


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const-string v0, "file.encoding"

    .line 35
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->encoding:Ljava/lang/String;

    .line 48
    iput-object p1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Ljava/lang/String;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/util/ReaderInputStream;-><init>(Ljava/io/Reader;)V

    if-eqz p2, :cond_0

    .line 64
    iput-object p2, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->encoding:Ljava/lang/String;

    return-void

    .line 62
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "encoding must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public declared-synchronized available()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 160
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;

    if-eqz v0, :cond_2

    .line 163
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    array-length v0, v0

    iget v1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-int/2addr v0, v1

    monitor-exit p0

    return v0

    .line 166
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->ready()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 167
    monitor-exit p0

    return v0

    :cond_1
    const/4 v0, 0x0

    .line 169
    monitor-exit p0

    return v0

    .line 161
    :cond_2
    :try_start_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Stream Closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 198
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    const/4 v0, 0x0

    .line 200
    iput-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    .line 201
    iput-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 203
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized mark(I)V
    .locals 1

    monitor-enter p0

    .line 148
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1}, Ljava/io/Reader;->mark(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 150
    :try_start_1
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    throw p1
.end method

.method public markSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public declared-synchronized read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 76
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;

    if-eqz v0, :cond_3

    .line 81
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I

    iget-object v2, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    array-length v2, v2

    if-ge v0, v2, :cond_0

    .line 82
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    iget v2, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I

    aget-byte v0, v0, v2

    .line 83
    iget v2, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I

    iget-object v1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    array-length v1, v1

    if-ne v2, v1, :cond_2

    const/4 v1, 0x0

    .line 84
    iput-object v1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    goto :goto_0

    :cond_0
    new-array v0, v1, [B

    const/4 v2, 0x0

    .line 88
    invoke-virtual {p0, v0, v2, v1}, Lorg/apache/tools/ant/util/ReaderInputStream;->read([BII)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gtz v1, :cond_1

    const/4 v0, -0x1

    .line 89
    monitor-exit p0

    return v0

    .line 91
    :cond_1
    :try_start_1
    aget-byte v0, v0, v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    :goto_0
    and-int/lit16 v0, v0, 0xff

    .line 94
    monitor-exit p0

    return v0

    .line 77
    :cond_3
    :try_start_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Stream Closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized read([BII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 109
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    if-nez p3, :cond_0

    .line 113
    monitor-exit p0

    return v0

    .line 115
    :cond_0
    :goto_0
    :try_start_1
    iget-object v1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    if-nez v1, :cond_2

    .line 116
    new-array v1, p3, [C

    .line 117
    iget-object v2, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;

    invoke-virtual {v2, v1}, Ljava/io/Reader;->read([C)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    .line 119
    monitor-exit p0

    return v3

    :cond_1
    if-lez v2, :cond_0

    .line 122
    :try_start_2
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1, v0, v2}, Ljava/lang/String;-><init>([CII)V

    iget-object v1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->encoding:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    .line 123
    iput v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I

    goto :goto_0

    .line 127
    :cond_2
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    array-length v0, v0

    iget v1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I

    sub-int/2addr v0, v1

    if-le p3, v0, :cond_3

    .line 128
    iget-object p3, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    array-length p3, p3

    iget v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I

    sub-int/2addr p3, v0

    .line 131
    :cond_3
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    iget v1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 133
    iget p1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->begin:I

    iget-object p2, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    array-length p2, p2

    if-lt p1, p2, :cond_4

    const/4 p1, 0x0

    .line 134
    iput-object p1, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 137
    :cond_4
    monitor-exit p0

    return p3

    .line 110
    :cond_5
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Stream Closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized reset()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 185
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 188
    iput-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->slack:[B

    .line 189
    iget-object v0, p0, Lorg/apache/tools/ant/util/ReaderInputStream;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    monitor-exit p0

    return-void

    .line 186
    :cond_0
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Stream Closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
