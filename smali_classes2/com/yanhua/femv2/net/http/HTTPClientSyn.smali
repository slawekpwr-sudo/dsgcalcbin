.class public Lcom/yanhua/femv2/net/http/HTTPClientSyn;
.super Ljava/lang/Object;
.source "HTTPClientSyn.java"


# static fields
.field private static config:Lcz/msebera/android/httpclient/client/config/RequestConfig;

.field private static httpClient:Lcz/msebera/android/httpclient/client/HttpClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    invoke-static {}, Lcz/msebera/android/httpclient/client/config/RequestConfig;->custom()Lcz/msebera/android/httpclient/client/config/RequestConfig$Builder;

    move-result-object v0

    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, Lcz/msebera/android/httpclient/client/config/RequestConfig$Builder;->setConnectTimeout(I)Lcz/msebera/android/httpclient/client/config/RequestConfig$Builder;

    move-result-object v0

    const/16 v1, 0x7530

    invoke-virtual {v0, v1}, Lcz/msebera/android/httpclient/client/config/RequestConfig$Builder;->setSocketTimeout(I)Lcz/msebera/android/httpclient/client/config/RequestConfig$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcz/msebera/android/httpclient/client/config/RequestConfig$Builder;->build()Lcz/msebera/android/httpclient/client/config/RequestConfig;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/net/http/HTTPClientSyn;->config:Lcz/msebera/android/httpclient/client/config/RequestConfig;

    .line 30
    invoke-static {}, Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;->create()Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;

    move-result-object v0

    sget-object v1, Lcom/yanhua/femv2/net/http/HTTPClientSyn;->config:Lcz/msebera/android/httpclient/client/config/RequestConfig;

    invoke-virtual {v0, v1}, Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;->setDefaultRequestConfig(Lcz/msebera/android/httpclient/client/config/RequestConfig;)Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;->build()Lcz/msebera/android/httpclient/impl/client/CloseableHttpClient;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/net/http/HTTPClientSyn;->httpClient:Lcz/msebera/android/httpclient/client/HttpClient;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getRetBytes(Ljava/lang/String;)[B
    .locals 6

    .line 45
    invoke-static {p0}, Lcom/yanhua/femv2/net/http/HTTPClientSyn;->getRetEntity(Ljava/lang/String;)Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object p0

    const/4 v0, 0x0

    .line 48
    :try_start_0
    invoke-interface {p0}, Lcz/msebera/android/httpclient/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v2, 0x400

    :try_start_1
    new-array v2, v2, [B

    .line 51
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 52
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    const/4 v5, 0x0

    .line 53
    invoke-virtual {v3, v2, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 56
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 57
    invoke-static {p0}, Lcz/msebera/android/httpclient/util/EntityUtils;->consume(Lcz/msebera/android/httpclient/HttpEntity;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v2

    :catch_0
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    move-object v1, v0

    .line 60
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    if-eqz v1, :cond_1

    .line 63
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception p0

    .line 65
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_2
    return-object v0
.end method

.method public static getRetEntity(Ljava/lang/String;)Lcz/msebera/android/httpclient/HttpEntity;
    .locals 3

    .line 33
    new-instance v0, Lcom/loopj/android/http/HttpGet;

    invoke-direct {v0, p0}, Lcom/loopj/android/http/HttpGet;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 35
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/net/http/HTTPClientSyn;->httpClient:Lcz/msebera/android/httpclient/client/HttpClient;

    invoke-interface {v1, v0}, Lcz/msebera/android/httpclient/client/HttpClient;->execute(Lcz/msebera/android/httpclient/client/methods/HttpUriRequest;)Lcz/msebera/android/httpclient/HttpResponse;

    move-result-object v0

    const/16 v1, 0xc8

    .line 36
    invoke-interface {v0}, Lcz/msebera/android/httpclient/HttpResponse;->getStatusLine()Lcz/msebera/android/httpclient/StatusLine;

    move-result-object v2

    invoke-interface {v2}, Lcz/msebera/android/httpclient/StatusLine;->getStatusCode()I

    move-result v2

    if-ne v1, v2, :cond_0

    .line 37
    invoke-interface {v0}, Lcz/msebera/android/httpclient/HttpResponse;->getEntity()Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object p0

    :catch_0
    move-exception v0

    .line 39
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-object p0
.end method

.method public static getRetString(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static postRetEntity(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;)Lcz/msebera/android/httpclient/HttpEntity;
    .locals 1

    .line 76
    new-instance v0, Lcz/msebera/android/httpclient/client/methods/HttpPost;

    invoke-direct {v0, p0}, Lcz/msebera/android/httpclient/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 77
    invoke-virtual {v0, p1}, Lcz/msebera/android/httpclient/client/methods/HttpPost;->setEntity(Lcz/msebera/android/httpclient/HttpEntity;)V

    .line 79
    :try_start_0
    sget-object p0, Lcom/yanhua/femv2/net/http/HTTPClientSyn;->httpClient:Lcz/msebera/android/httpclient/client/HttpClient;

    invoke-interface {p0, v0}, Lcz/msebera/android/httpclient/client/HttpClient;->execute(Lcz/msebera/android/httpclient/client/methods/HttpUriRequest;)Lcz/msebera/android/httpclient/HttpResponse;

    move-result-object p0

    const/16 p1, 0xc8

    .line 80
    invoke-interface {p0}, Lcz/msebera/android/httpclient/HttpResponse;->getStatusLine()Lcz/msebera/android/httpclient/StatusLine;

    move-result-object v0

    invoke-interface {v0}, Lcz/msebera/android/httpclient/StatusLine;->getStatusCode()I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 81
    invoke-interface {p0}, Lcz/msebera/android/httpclient/HttpResponse;->getEntity()Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 84
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static postRetString(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 89
    invoke-static {p0, p1}, Lcom/yanhua/femv2/net/http/HTTPClientSyn;->postRetEntity(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;)Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    if-nez p2, :cond_1

    const-string p2, "utf-8"

    .line 94
    :cond_1
    :try_start_0
    invoke-static {p0, p2}, Lcz/msebera/android/httpclient/util/EntityUtils;->toString(Lcz/msebera/android/httpclient/HttpEntity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 95
    invoke-static {p0}, Lcz/msebera/android/httpclient/util/EntityUtils;->consume(Lcz/msebera/android/httpclient/HttpEntity;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p0

    .line 98
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    return-object p1
.end method
