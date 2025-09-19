.class public Lcom/youdao/sdk/common/DownloadResponse;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final headers:Lorg/json/JSONObject;

.field private mBytes:[B

.field private final mContentLength:J

.field private final mHeaders:[Lorg/apache/http/Header;

.field private final mStatusCode:I


# direct methods
.method public constructor <init>(Lorg/apache/http/HttpResponse;)V
    .locals 5

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    .line 17
    iput-object v1, p0, Lcom/youdao/sdk/common/DownloadResponse;->mBytes:[B

    .line 25
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v2, 0x0

    .line 28
    :try_start_0
    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v4

    invoke-interface {v4}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 29
    :try_start_1
    invoke-static {v3, v1}, Lcom/youdao/sdk/common/util/Streams;->copyContent(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 30
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, p0, Lcom/youdao/sdk/common/DownloadResponse;->mBytes:[B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 32
    invoke-static {v3}, Lcom/youdao/sdk/common/util/Streams;->closeStream(Ljava/io/Closeable;)V

    .line 33
    invoke-static {v1}, Lcom/youdao/sdk/common/util/Streams;->closeStream(Ljava/io/Closeable;)V

    .line 35
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 36
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v0

    iput v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mStatusCode:I

    goto :goto_0

    .line 38
    :cond_0
    iput v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mStatusCode:I

    .line 40
    :goto_0
    iget-object v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mBytes:[B

    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mContentLength:J

    .line 41
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getAllHeaders()[Lorg/apache/http/Header;

    move-result-object p1

    iput-object p1, p0, Lcom/youdao/sdk/common/DownloadResponse;->mHeaders:[Lorg/apache/http/Header;

    .line 42
    iput-object v2, p0, Lcom/youdao/sdk/common/DownloadResponse;->headers:Lorg/json/JSONObject;

    return-void

    :catchall_0
    move-exception p1

    move-object v2, v3

    goto :goto_1

    :catchall_1
    move-exception p1

    .line 32
    :goto_1
    invoke-static {v2}, Lcom/youdao/sdk/common/util/Streams;->closeStream(Ljava/io/Closeable;)V

    .line 33
    invoke-static {v1}, Lcom/youdao/sdk/common/util/Streams;->closeStream(Ljava/io/Closeable;)V

    throw p1
.end method

.method public constructor <init>(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 17
    iput-object v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mBytes:[B

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mHeaders:[Lorg/apache/http/Header;

    .line 47
    iput-object p1, p0, Lcom/youdao/sdk/common/DownloadResponse;->headers:Lorg/json/JSONObject;

    :try_start_0
    const-string p1, "UTF-8"

    .line 49
    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/youdao/sdk/common/DownloadResponse;->mBytes:[B
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 52
    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 54
    :goto_0
    iget-object p1, p0, Lcom/youdao/sdk/common/DownloadResponse;->mBytes:[B

    array-length p1, p1

    int-to-long p1, p1

    iput-wide p1, p0, Lcom/youdao/sdk/common/DownloadResponse;->mContentLength:J

    const/16 p1, 0xc8

    .line 56
    iput p1, p0, Lcom/youdao/sdk/common/DownloadResponse;->mStatusCode:I

    return-void
.end method


# virtual methods
.method public getByteArray()[B
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mBytes:[B

    return-object v0
.end method

.method public getContentLength()J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mContentLength:J

    return-wide v0
.end method

.method public getFirstHeader(Lcom/youdao/sdk/app/other/x;)Ljava/lang/String;
    .locals 6

    .line 84
    iget-object v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mHeaders:[Lorg/apache/http/Header;

    if-eqz v0, :cond_1

    .line 85
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 86
    invoke-interface {v3}, Lorg/apache/http/Header;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/youdao/sdk/app/other/x;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 87
    invoke-interface {v3}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 91
    :cond_1
    iget-object v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->headers:Lorg/json/JSONObject;

    if-eqz v0, :cond_2

    .line 93
    :try_start_0
    invoke-virtual {p1}, Lcom/youdao/sdk/app/other/x;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string v0, "json error occured"

    .line 96
    invoke-static {v0, p1}, Lcom/youdao/sdk/common/YouDaoLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public getHeaders()Lorg/json/JSONObject;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->headers:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getStatusCode()I
    .locals 1

    .line 64
    iget v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mStatusCode:I

    return v0
.end method

.method public getmHeaders()[Lorg/apache/http/Header;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/youdao/sdk/common/DownloadResponse;->mHeaders:[Lorg/apache/http/Header;

    return-object v0
.end method
