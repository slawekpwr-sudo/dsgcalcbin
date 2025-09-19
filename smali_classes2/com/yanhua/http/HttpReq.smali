.class public Lcom/yanhua/http/HttpReq;
.super Ljava/lang/Object;
.source "HttpReq.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static asyncHttpClient:Lcom/loopj/android/http/AsyncHttpClient;

.field private static requestHandle:Lcom/loopj/android/http/RequestHandle;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lcom/yanhua/http/HttpReq;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/http/HttpReq;->TAG:Ljava/lang/String;

    .line 41
    new-instance v0, Lcom/loopj/android/http/AsyncHttpClient;

    invoke-direct {v0}, Lcom/loopj/android/http/AsyncHttpClient;-><init>()V

    sput-object v0, Lcom/yanhua/http/HttpReq;->asyncHttpClient:Lcom/loopj/android/http/AsyncHttpClient;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addHeaderParams(Lcom/yanhua/http/HttpConfig;)V
    .locals 3

    if-eqz p0, :cond_0

    .line 169
    sget-object v0, Lcom/yanhua/http/HttpReq;->asyncHttpClient:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {p0}, Lcom/yanhua/http/HttpConfig;->isEncodeEnable()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/loopj/android/http/AsyncHttpClient;->setURLEncodingEnabled(Z)V

    .line 170
    invoke-virtual {p0}, Lcom/yanhua/http/HttpConfig;->getHeaderParams()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 171
    invoke-virtual {p0}, Lcom/yanhua/http/HttpConfig;->getHeaderParams()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    .line 172
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 173
    sget-object v1, Lcom/yanhua/http/HttpReq;->asyncHttpClient:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/loopj/android/http/AsyncHttpClient;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static cancel(Z)V
    .locals 1

    .line 139
    sget-object v0, Lcom/yanhua/http/HttpReq;->requestHandle:Lcom/loopj/android/http/RequestHandle;

    if-eqz v0, :cond_0

    .line 141
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/loopj/android/http/RequestHandle;->cancel(Z)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 143
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public static getAsyncHttp(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 123
    sget-object v0, Lcom/yanhua/http/HttpReq;->asyncHttpClient:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {p3}, Lcom/yanhua/http/HttpConfig;->isEncodeEnable()Z

    move-result p3

    invoke-virtual {v0, p3}, Lcom/loopj/android/http/AsyncHttpClient;->setURLEncodingEnabled(Z)V

    .line 125
    :cond_0
    sget-object p3, Lcom/yanhua/http/HttpReq;->asyncHttpClient:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {p3, p0, p1, p2}, Lcom/loopj/android/http/AsyncHttpClient;->get(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    move-result-object p0

    sput-object p0, Lcom/yanhua/http/HttpReq;->requestHandle:Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static getSyncHttp(Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)[B
    .locals 5

    const/4 p1, 0x0

    .line 50
    :try_start_0
    new-instance v0, Lcom/loopj/android/http/HttpGet;

    invoke-direct {v0, p0}, Lcom/loopj/android/http/HttpGet;-><init>(Ljava/lang/String;)V

    .line 51
    invoke-static {}, Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;->create()Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;

    move-result-object p0

    invoke-virtual {p0}, Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;->build()Lcz/msebera/android/httpclient/impl/client/CloseableHttpClient;

    move-result-object p0

    .line 52
    invoke-interface {p0, v0}, Lcz/msebera/android/httpclient/client/HttpClient;->execute(Lcz/msebera/android/httpclient/client/methods/HttpUriRequest;)Lcz/msebera/android/httpclient/HttpResponse;

    move-result-object p0

    const/16 v0, 0xc8

    .line 53
    invoke-interface {p0}, Lcz/msebera/android/httpclient/HttpResponse;->getStatusLine()Lcz/msebera/android/httpclient/StatusLine;

    move-result-object v1

    invoke-interface {v1}, Lcz/msebera/android/httpclient/StatusLine;->getStatusCode()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 54
    invoke-interface {p0}, Lcz/msebera/android/httpclient/HttpResponse;->getEntity()Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    .line 57
    :try_start_1
    invoke-interface {p0}, Lcz/msebera/android/httpclient/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    const/16 v1, 0x400

    :try_start_2
    new-array v1, v1, [B

    .line 60
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 61
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/4 v4, 0x0

    .line 62
    invoke-virtual {v2, v1, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 64
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 65
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 66
    invoke-static {p0}, Lcz/msebera/android/httpclient/util/EntityUtils;->consume(Lcz/msebera/android/httpclient/HttpEntity;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    return-object v1

    :catch_0
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    move-object v0, p1

    .line 69
    :goto_1
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    if-eqz v0, :cond_1

    .line 72
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_2
    move-exception p0

    .line 74
    :try_start_5
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_2

    :catch_3
    move-exception p0

    .line 79
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_2
    return-object p1
.end method

.method public static postAsyncHttp(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V
    .locals 0

    .line 133
    invoke-static {p3}, Lcom/yanhua/http/HttpReq;->addHeaderParams(Lcom/yanhua/http/HttpConfig;)V

    .line 134
    sget-object p3, Lcom/yanhua/http/HttpReq;->asyncHttpClient:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {p3, p0, p1, p2}, Lcom/loopj/android/http/AsyncHttpClient;->post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method private static postReq(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)Lcz/msebera/android/httpclient/HttpEntity;
    .locals 0

    .line 153
    new-instance p2, Lcz/msebera/android/httpclient/client/methods/HttpPost;

    invoke-direct {p2, p0}, Lcz/msebera/android/httpclient/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 154
    invoke-virtual {p2, p1}, Lcz/msebera/android/httpclient/client/methods/HttpPost;->setEntity(Lcz/msebera/android/httpclient/HttpEntity;)V

    .line 156
    :try_start_0
    invoke-static {}, Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;->create()Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;

    move-result-object p0

    invoke-virtual {p0}, Lcz/msebera/android/httpclient/impl/client/HttpClientBuilder;->build()Lcz/msebera/android/httpclient/impl/client/CloseableHttpClient;

    move-result-object p0

    .line 157
    invoke-interface {p0, p2}, Lcz/msebera/android/httpclient/client/HttpClient;->execute(Lcz/msebera/android/httpclient/client/methods/HttpUriRequest;)Lcz/msebera/android/httpclient/HttpResponse;

    move-result-object p0

    const/16 p1, 0xc8

    .line 158
    invoke-interface {p0}, Lcz/msebera/android/httpclient/HttpResponse;->getStatusLine()Lcz/msebera/android/httpclient/StatusLine;

    move-result-object p2

    invoke-interface {p2}, Lcz/msebera/android/httpclient/StatusLine;->getStatusCode()I

    move-result p2

    if-ne p1, p2, :cond_0

    .line 159
    invoke-interface {p0}, Lcz/msebera/android/httpclient/HttpResponse;->getEntity()Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 162
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static postSyncHttp(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)[B
    .locals 0

    .line 88
    invoke-static {p0, p1, p2, p3}, Lcom/yanhua/http/HttpReq;->postReq(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    .line 92
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcz/msebera/android/httpclient/util/EntityUtils;->toByteArray(Lcz/msebera/android/httpclient/HttpEntity;)[B

    move-result-object p2

    .line 93
    invoke-static {p0}, Lcz/msebera/android/httpclient/util/EntityUtils;->consume(Lcz/msebera/android/httpclient/HttpEntity;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p0

    .line 96
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    return-object p1
.end method

.method public static postSyncHttpStr(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)Ljava/lang/String;
    .locals 0

    .line 105
    invoke-static {p0, p1, p2, p3}, Lcom/yanhua/http/HttpReq;->postReq(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    if-nez p2, :cond_1

    const-string p2, "utf-8"

    .line 110
    :cond_1
    :try_start_0
    invoke-static {p0, p2}, Lcz/msebera/android/httpclient/util/EntityUtils;->toString(Lcz/msebera/android/httpclient/HttpEntity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 111
    invoke-static {p0}, Lcz/msebera/android/httpclient/util/EntityUtils;->consume(Lcz/msebera/android/httpclient/HttpEntity;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p0

    .line 114
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    return-object p1
.end method
