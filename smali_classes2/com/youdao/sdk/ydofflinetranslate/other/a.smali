.class public Lcom/youdao/sdk/ydofflinetranslate/other/a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/sdk/ydofflinetranslate/other/a$c;,
        Lcom/youdao/sdk/ydofflinetranslate/other/a$b;,
        Lcom/youdao/sdk/ydofflinetranslate/other/a$a;
    }
.end annotation


# static fields
.field private static a:Ljava/lang/String; = "utf-8"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(Ljava/io/DataInput;I[B)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 94
    invoke-interface {p0, p2, v0, p1}, Ljava/io/DataInput;->readFully([BII)V

    .line 95
    new-instance p0, Ljava/lang/String;

    sget-object v1, Lcom/youdao/sdk/ydofflinetranslate/other/a;->a:Ljava/lang/String;

    invoke-direct {p0, p2, v0, p1, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object p0
.end method

.method public static a(Ljava/io/DataInput;[B)Ljava/lang/String;
    .locals 1

    .line 77
    invoke-interface {p0}, Ljava/io/DataInput;->readByte()B

    move-result v0

    .line 78
    invoke-static {p0, v0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->a(Ljava/io/DataInput;I[B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a([BII)Ljava/lang/String;
    .locals 2

    .line 46
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lcom/youdao/sdk/ydofflinetranslate/other/a;->a:Ljava/lang/String;

    invoke-direct {v0, p0, p1, p2, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v0
.end method

.method public static a(Ljava/io/DataInput;)[B
    .locals 3

    .line 23
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 24
    invoke-interface {p0}, Ljava/io/DataInput;->readByte()B

    move-result v1

    :goto_0
    const/16 v2, 0x9

    if-eq v1, v2, :cond_0

    .line 26
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 27
    invoke-interface {p0}, Ljava/io/DataInput;->readByte()B

    move-result v1

    goto :goto_0

    .line 29
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static a([BI)[B
    .locals 4

    add-int/lit8 v0, p1, 0x1

    .line 34
    aget-byte p1, p0, p1

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x9

    if-eq p1, v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p1, v0, 0x1

    .line 37
    aget-byte v0, p0, v0

    move v3, v0

    move v0, p1

    move p1, v3

    goto :goto_0

    .line 39
    :cond_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, v1

    .line 40
    invoke-virtual {p1, p0, v0, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 41
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static b([BI)J
    .locals 3

    add-int/lit8 v0, p1, 0x1

    .line 52
    aget-byte p1, p0, p1

    add-int/lit8 v1, v0, 0x1

    .line 53
    aget-byte v0, p0, v0

    add-int/lit8 v2, v1, 0x1

    .line 54
    aget-byte v1, p0, v1

    .line 55
    aget-byte p0, p0, v2

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p1, v0

    and-int/lit16 v0, v1, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p1, v0

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, p1

    int-to-long p0, p0

    return-wide p0
.end method

.method public static b([BII)J
    .locals 7

    const/4 v0, 0x4

    if-le p2, v0, :cond_0

    const-wide/16 p0, -0x1

    return-wide p0

    :cond_0
    sub-int/2addr v0, p2

    mul-int/lit8 v0, v0, 0x8

    rsub-int/lit8 v0, v0, 0x18

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p2, :cond_2

    add-int/lit8 v4, p1, 0x1

    .line 67
    aget-byte p1, p0, p1

    if-nez v3, :cond_1

    and-int/lit8 p1, p1, 0x3f

    :cond_1
    and-int/lit16 p1, p1, 0xff

    shl-int/2addr p1, v0

    int-to-long v5, p1

    or-long/2addr v1, v5

    add-int/lit8 v0, v0, -0x8

    add-int/lit8 v3, v3, 0x1

    move p1, v4

    goto :goto_0

    :cond_2
    return-wide v1
.end method

.method public static b(Ljava/io/DataInput;)Ljava/lang/String;
    .locals 2

    .line 101
    :try_start_0
    invoke-static {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->c(Ljava/io/DataInput;)J

    move-result-wide v0

    long-to-int v1, v0

    .line 102
    new-array v0, v1, [B

    .line 103
    invoke-static {p0, v1, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->a(Ljava/io/DataInput;I[B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 105
    throw p0
.end method

.method public static c(Ljava/io/DataInput;)J
    .locals 4

    const/4 v0, 0x4

    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 112
    invoke-interface {p0, v1, v2, v0}, Ljava/io/DataInput;->readFully([BII)V

    const/4 p0, 0x3

    .line 114
    aget-byte p0, v1, p0

    const/4 v0, 0x2

    .line 115
    aget-byte v0, v1, v0

    const/4 v3, 0x1

    .line 116
    aget-byte v3, v1, v3

    .line 117
    aget-byte v1, v1, v2

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p0, v0

    and-int/lit16 v0, v3, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p0, v0

    and-int/lit16 v0, v1, 0xff

    or-int/2addr p0, v0

    int-to-long v0, p0

    return-wide v0
.end method

.method public static d(Ljava/io/DataInput;)J
    .locals 11

    const/16 v0, 0x8

    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 130
    invoke-interface {p0, v1, v2, v0}, Ljava/io/DataInput;->readFully([BII)V

    const/4 p0, 0x7

    .line 132
    aget-byte p0, v1, p0

    const/4 v3, 0x6

    .line 133
    aget-byte v3, v1, v3

    const/4 v4, 0x5

    .line 134
    aget-byte v4, v1, v4

    const/4 v5, 0x4

    .line 135
    aget-byte v5, v1, v5

    const/4 v6, 0x3

    .line 136
    aget-byte v6, v1, v6

    const/4 v7, 0x2

    .line 137
    aget-byte v7, v1, v7

    const/4 v8, 0x1

    .line 138
    aget-byte v8, v1, v8

    .line 139
    aget-byte v1, v1, v2

    and-int/lit16 p0, p0, 0xff

    int-to-long v9, p0

    const/16 p0, 0x38

    shl-long/2addr v9, p0

    and-int/lit16 p0, v3, 0xff

    int-to-long v2, p0

    const/16 p0, 0x30

    shl-long/2addr v2, p0

    or-long/2addr v2, v9

    and-int/lit16 p0, v4, 0xff

    int-to-long v9, p0

    const/16 p0, 0x28

    shl-long/2addr v9, p0

    or-long/2addr v2, v9

    and-int/lit16 p0, v5, 0xff

    int-to-long v4, p0

    const/16 p0, 0x20

    shl-long/2addr v4, p0

    or-long/2addr v2, v4

    and-int/lit16 p0, v6, 0xff

    int-to-long v4, p0

    const/16 p0, 0x18

    shl-long/2addr v4, p0

    or-long/2addr v2, v4

    and-int/lit16 p0, v7, 0xff

    int-to-long v4, p0

    const/16 p0, 0x10

    shl-long/2addr v4, p0

    or-long/2addr v2, v4

    and-int/lit16 p0, v8, 0xff

    int-to-long v4, p0

    shl-long/2addr v4, v0

    or-long/2addr v2, v4

    and-int/lit16 p0, v1, 0xff

    int-to-long v0, p0

    or-long/2addr v0, v2

    return-wide v0
.end method
