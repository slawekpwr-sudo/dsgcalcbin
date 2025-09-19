.class public Lcom/youdao/sdk/ydofflinetranslate/other/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static e:Ljava/util/zip/Inflater;


# instance fields
.field a:Ljava/io/RandomAccessFile;

.field b:Landroid/content/Context;

.field c:Z

.field private f:Ljava/lang/String;

.field private g:Ljava/io/DataInput;

.field private h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

.field private i:Ljava/lang/String;

.field private j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const-string v0, "gongjian"

    const-string v1, "laowch"

    const-string v2, "chenhu"

    const-string v3, "luolx"

    const-string v4, "Bones"

    const-string v5, "\u738b\u9e4f"

    const-string v6, "\u60e0\u60e0"

    const-string v7, "\u725b\u903c"

    const-string v8, "\u5510\u4e03\u516c\u5b50"

    const-string v9, "\u534e\u80e5\u5f15"

    .line 26
    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->d:Ljava/util/List;

    .line 29
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    sput-object v0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->e:Ljava/util/zip/Inflater;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;

    .line 32
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    .line 34
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    .line 42
    iput-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    .line 43
    new-instance p1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    invoke-direct {p1}, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;-><init>()V

    iput-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    .line 44
    iput-object p2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->i:Ljava/lang/String;

    .line 45
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f()V

    .line 46
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->i()V

    .line 47
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j()V

    .line 48
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Z)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;

    .line 32
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    .line 34
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    .line 52
    iput-object p3, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->b:Landroid/content/Context;

    .line 53
    iput-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    .line 54
    new-instance p1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    invoke-direct {p1}, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;-><init>()V

    iput-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    .line 55
    iput-object p2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->i:Ljava/lang/String;

    .line 56
    iput-boolean p4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->c:Z

    .line 57
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f()V

    .line 58
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->i()V

    .line 59
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j()V

    .line 60
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g()V

    return-void
.end method

.method private a(I)I
    .locals 4

    .line 195
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-wide v0, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->a:J

    int-to-long v2, p1

    and-long/2addr v0, v2

    long-to-int p1, v0

    return p1
.end method

.method private a(Ljava/io/InputStream;)Ljava/io/File;
    .locals 6

    const-string v0, "/"

    .line 326
    :try_start_0
    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 327
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "aaaa"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 328
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->b:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".dat"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 329
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 330
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 333
    :cond_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 336
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    const/4 v4, 0x0

    .line 338
    invoke-virtual {v0, v1, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 340
    :cond_1
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 341
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 342
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception p1

    .line 345
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method private a(II)Ljava/lang/String;
    .locals 5

    .line 580
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f()V

    .line 581
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v0, v0, p1

    iget v0, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->e:I

    .line 582
    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object p1, v1, p1

    iget p1, p1, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->f:I

    .line 586
    new-array v1, p1, [B

    .line 589
    :try_start_0
    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;

    int-to-long v3, v0

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 590
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Ljava/io/RandomAccessFile;->read([BII)I

    .line 591
    invoke-virtual {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 592
    invoke-static {v1, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a([BI)V

    .line 594
    :cond_0
    invoke-static {v1}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a([B)[B

    move-result-object p1

    .line 595
    invoke-direct {p0, p1, p2}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->b([BI)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 599
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const-string p1, ""

    .line 601
    :goto_0
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g()V

    return-object p1
.end method

.method private a(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 457
    invoke-direct {p0, p2}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->c(I)V

    .line 459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 461
    invoke-static {}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a()Lcom/youdao/sdk/ydofflinetranslate/other/b;

    move-result-object v1

    .line 462
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->d()Z

    move-result v2

    .line 461
    invoke-virtual {v1, v0, p1, v2}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 468
    :cond_0
    invoke-direct {p0, p2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static a([BI)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 97
    aget-byte v1, p0, v0

    mul-int/lit8 v2, v0, 0x3

    mul-int v2, v2, v0

    mul-int/lit8 v3, v0, 0x7

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x6

    const v3, 0xf6f3

    rem-int/2addr v2, v3

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static a([B)[B
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [B

    .line 126
    sget-object v2, Lcom/youdao/sdk/ydofflinetranslate/other/c;->e:Ljava/util/zip/Inflater;

    invoke-virtual {v2}, Ljava/util/zip/Inflater;->reset()V

    .line 127
    sget-object v2, Lcom/youdao/sdk/ydofflinetranslate/other/c;->e:Ljava/util/zip/Inflater;

    invoke-virtual {v2, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 128
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    invoke-direct {v2, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 p0, 0x400

    :try_start_0
    new-array p0, p0, [B

    .line 132
    :goto_0
    sget-object v3, Lcom/youdao/sdk/ydofflinetranslate/other/c;->e:Ljava/util/zip/Inflater;

    invoke-virtual {v3}, Ljava/util/zip/Inflater;->finished()Z

    move-result v3

    if-nez v3, :cond_0

    .line 133
    sget-object v3, Lcom/youdao/sdk/ydofflinetranslate/other/c;->e:Ljava/util/zip/Inflater;

    invoke-virtual {v3, p0}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v3

    .line 134
    invoke-virtual {v2, p0, v0, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 136
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    :try_start_1
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 143
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_1
    move-exception p0

    .line 138
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 141
    :try_start_3
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :goto_1
    return-object v1

    :goto_2
    :try_start_4
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    .line 143
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 144
    :goto_3
    throw p0
.end method

.method private b(I)I
    .locals 1

    if-eqz p1, :cond_3

    const/16 v0, 0x40

    if-eq p1, v0, :cond_2

    const/16 v0, 0x80

    if-eq p1, v0, :cond_1

    const/16 v0, 0xc0

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    goto :goto_0

    :cond_1
    const/4 p1, 0x3

    goto :goto_0

    :cond_2
    const/4 p1, 0x2

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method private b(Ljava/lang/String;)I
    .locals 5

    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 745
    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    :cond_1
    :goto_0
    if-gt v1, v2, :cond_4

    sub-int v3, v2, v1

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v3, v1

    .line 749
    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v4, v4, v3

    iget-object v4, v4, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->a:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_2

    return v3

    :cond_2
    if-gez v4, :cond_3

    add-int/lit8 v1, v3, 0x1

    goto :goto_0

    :cond_3
    if-lez v4, :cond_1

    add-int/lit8 v2, v3, -0x1

    goto :goto_0

    :cond_4
    add-int/2addr v1, v0

    if-gez v1, :cond_5

    return v0

    .line 762
    :cond_5
    iget-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    array-length p1, p1

    if-ge v1, p1, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method private b([BI)Ljava/lang/String;
    .locals 4

    .line 646
    array-length v0, p1

    const-string v1, ""

    if-le p2, v0, :cond_0

    return-object v1

    .line 648
    :cond_0
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xc0

    .line 649
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->b(I)I

    move-result v0

    .line 650
    invoke-static {p1, p2, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->b([BII)J

    move-result-wide v2

    long-to-int v3, v2

    add-int/2addr p2, v0

    .line 653
    :try_start_0
    invoke-static {p1, p2, v3}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->a([BII)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 655
    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    :catch_1
    :goto_0
    return-object v1
.end method

.method private c(I)V
    .locals 9

    .line 679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 680
    invoke-static {}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a()Lcom/youdao/sdk/ydofflinetranslate/other/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 683
    :cond_0
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f()V

    .line 684
    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v1, v1, p1

    iget v1, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->c:I

    new-array v1, v1, [Lcom/youdao/sdk/ydofflinetranslate/other/a$c;

    .line 685
    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v2, v2, p1

    iget v2, v2, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->b:I

    iget-object v3, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v3, v3, p1

    iget v3, v3, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->d:I

    .line 686
    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object p1, v4, p1

    iget p1, p1, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->c:I

    .line 687
    new-array v4, v3, [B

    .line 690
    :try_start_0
    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;

    int-to-long v6, v2

    invoke-virtual {v5, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 691
    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5, v3}, Ljava/io/RandomAccessFile;->read([BII)I

    .line 692
    invoke-virtual {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->c()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 693
    invoke-static {v4, v3}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a([BI)V

    .line 695
    :cond_1
    invoke-static {v4}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a([B)[B

    move-result-object v2

    .line 697
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->e()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    :goto_0
    if-ge v5, p1, :cond_2

    .line 699
    new-instance v6, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;

    invoke-direct {v6}, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;-><init>()V

    aput-object v6, v1, v5

    .line 700
    invoke-static {v2, v4}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->a([BI)[B

    move-result-object v6

    .line 702
    aget-object v7, v1, v5

    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v6, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object v8, v7, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;->a:Ljava/lang/String;

    .line 703
    array-length v6, v6

    add-int/lit8 v6, v6, 0x1

    add-int/2addr v4, v6

    .line 704
    aget-object v6, v1, v5

    invoke-static {v2, v4}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->b([BI)J

    move-result-wide v7

    long-to-int v8, v7

    iput v8, v6, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;->b:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x4

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 710
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 712
    :cond_2
    invoke-static {}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a()Lcom/youdao/sdk/ydofflinetranslate/other/b;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a(Ljava/lang/String;[Lcom/youdao/sdk/ydofflinetranslate/other/a$c;)V

    .line 713
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g()V

    return-void
.end method

.method private d()Z
    .locals 2

    .line 250
    invoke-virtual {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private e()Ljava/lang/String;
    .locals 2

    .line 264
    invoke-virtual {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->b()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "US-ASCII"

    return-object v0

    :cond_1
    :goto_0
    const-string v0, "utf-8"

    return-object v0
.end method

.method private f()V
    .locals 6

    const-string v0, "/"

    .line 305
    :try_start_0
    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->b:Landroid/content/Context;

    if-nez v1, :cond_0

    .line 306
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_1

    .line 308
    :cond_0
    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 309
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "aaaa"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 310
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->b:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".dat"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 311
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->c:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v2

    goto :goto_1

    .line 312
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 313
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a(Ljava/io/InputStream;)Ljava/io/File;

    move-result-object v1

    .line 314
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    move-object v0, v1

    .line 317
    :goto_1
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    .line 318
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 320
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method private g()V
    .locals 1

    .line 351
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_0

    return-void

    .line 354
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    const/4 v0, 0x0

    .line 355
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private h()V
    .locals 5

    .line 362
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    if-nez v0, :cond_0

    return-void

    .line 364
    :cond_0
    iget-wide v0, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->b:J

    const-wide/16 v2, 0x9

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 365
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    const-string v1, "\u73b0\u4ee3\u6c49\u8bed\u5927\u8bcd\u5178"

    iput-object v1, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->f:Ljava/lang/String;

    goto :goto_0

    .line 366
    :cond_1
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-wide v0, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->b:J

    const-wide/16 v2, 0xd

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    .line 367
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    const-string v1, "\u8c6a\u534e\u7248\u82f1\u6c49\u8bcd\u5e93"

    iput-object v1, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->f:Ljava/lang/String;

    goto :goto_0

    .line 368
    :cond_2
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-wide v0, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->b:J

    const-wide/16 v2, 0xe

    cmp-long v4, v0, v2

    if-nez v4, :cond_3

    .line 369
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    const-string v1, "\u8c6a\u534e\u7248\u6c49\u82f1\u8bcd\u5e93"

    iput-object v1, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->f:Ljava/lang/String;

    :cond_3
    :goto_0
    return-void
.end method

.method private i()V
    .locals 4

    const/16 v0, 0x100

    new-array v0, v0, [B

    .line 376
    :try_start_0
    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v2}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->d(Ljava/io/DataInput;)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->a:J

    .line 377
    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v2}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->d(Ljava/io/DataInput;)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->b:J

    .line 378
    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v2, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->a(Ljava/io/DataInput;[B)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->f:Ljava/lang/String;

    .line 379
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v1}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->d(Ljava/io/DataInput;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->c:J

    .line 380
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v1}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->d(Ljava/io/DataInput;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->d:J

    .line 381
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v1}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->c(Ljava/io/DataInput;)J

    move-result-wide v1

    long-to-int v2, v1

    iput v2, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->e:I

    .line 382
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v1}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->b(Ljava/io/DataInput;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->g:Ljava/lang/String;

    .line 385
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h()V

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mBasicinfo.type = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-wide v1, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\nmBasicinfo.id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-wide v1, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\nmBasicinfo.title = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-object v1, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nmBasicinfo.content = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-wide v1, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\nmBasicinfo.num = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-wide v1, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\nmBasicinfo.size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget v1, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\nmBasicinfo.more = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-object v1, v1, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 394
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 398
    :try_start_1
    iget-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v1

    .line 400
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const/4 v1, 0x0

    .line 402
    iput-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a:Ljava/io/RandomAccessFile;

    .line 403
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->f:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 404
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 405
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 407
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private j()V
    .locals 7

    .line 419
    :try_start_0
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v0}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->c(Ljava/io/DataInput;)J

    move-result-wide v0

    long-to-int v1, v0

    .line 420
    new-array v0, v1, [Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    .line 422
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->e()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 424
    iget-object v3, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    new-instance v4, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    invoke-direct {v4}, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;-><init>()V

    aput-object v4, v3, v2

    .line 425
    iget-object v3, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v3}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->a(Ljava/io/DataInput;)[B

    move-result-object v3

    .line 426
    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v4, v4, v2

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v3, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object v5, v4, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->a:Ljava/lang/String;

    .line 429
    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v4, v4, v2

    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v5}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->c(Ljava/io/DataInput;)J

    move-result-wide v5

    long-to-int v6, v5

    iput v6, v4, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->b:I

    .line 430
    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v4, v4, v2

    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v5}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->c(Ljava/io/DataInput;)J

    move-result-wide v5

    long-to-int v6, v5

    iput v6, v4, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->c:I

    .line 431
    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v4, v4, v2

    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v5}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->c(Ljava/io/DataInput;)J

    move-result-wide v5

    long-to-int v6, v5

    iput v6, v4, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->d:I

    .line 432
    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v4, v4, v2

    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v5}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->c(Ljava/io/DataInput;)J

    move-result-wide v5

    long-to-int v6, v5

    iput v6, v4, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->e:I

    .line 433
    iget-object v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->j:[Lcom/youdao/sdk/ydofflinetranslate/other/a$b;

    aget-object v4, v4, v2

    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->g:Ljava/io/DataInput;

    invoke-static {v5}, Lcom/youdao/sdk/ydofflinetranslate/other/a;->c(Ljava/io/DataInput;)J

    move-result-wide v5

    long-to-int v6, v5

    iput v6, v4, Lcom/youdao/sdk/ydofflinetranslate/other/a$b;->f:I

    .line 434
    array-length v3, v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 437
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-void
.end method


# virtual methods
.method public a()I
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/c;->h:Lcom/youdao/sdk/ydofflinetranslate/other/a$a;

    iget-wide v0, v0, Lcom/youdao/sdk/ydofflinetranslate/other/a$a;->b:J

    long-to-int v1, v0

    return v1
.end method

.method public a(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 443
    invoke-direct {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->b(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 447
    :cond_0
    invoke-direct {p0, p1, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public b()I
    .locals 1

    const/16 v0, 0x700

    .line 231
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a(I)I

    move-result v0

    shr-int/lit8 v0, v0, 0x8

    return v0
.end method

.method public c()Z
    .locals 1

    const/16 v0, 0x1000

    .line 245
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a(I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
