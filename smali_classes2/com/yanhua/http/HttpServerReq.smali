.class public Lcom/yanhua/http/HttpServerReq;
.super Ljava/lang/Object;
.source "HttpServerReq.java"


# static fields
.field private static instance:Lcom/yanhua/http/HttpServerReq;


# instance fields
.field private hostName:Ljava/lang/String;

.field private isHttps:Z

.field private port:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 29
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/yanhua/http/HttpServerReq;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZ)V
    .locals 0

    .line 32
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/http/HttpServerReq;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/http/HttpServerReq;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lcom/yanhua/http/HttpServerReq;->isHttps:Z

    .line 36
    iput-object p1, p0, Lcom/yanhua/http/HttpServerReq;->hostName:Ljava/lang/String;

    .line 37
    iput-object p2, p0, Lcom/yanhua/http/HttpServerReq;->port:Ljava/lang/String;

    .line 38
    iput-boolean p3, p0, Lcom/yanhua/http/HttpServerReq;->isHttps:Z

    return-void
.end method

.method public static getInstance()Lcom/yanhua/http/HttpServerReq;
    .locals 1

    .line 42
    sget-object v0, Lcom/yanhua/http/HttpServerReq;->instance:Lcom/yanhua/http/HttpServerReq;

    return-object v0
.end method

.method public static init(Ljava/lang/String;I)V
    .locals 1

    .line 48
    new-instance v0, Lcom/yanhua/http/HttpServerReq;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/http/HttpServerReq;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/http/HttpServerReq;->instance:Lcom/yanhua/http/HttpServerReq;

    return-void
.end method

.method public static init(Ljava/lang/String;IZ)V
    .locals 1

    .line 54
    new-instance v0, Lcom/yanhua/http/HttpServerReq;

    invoke-direct {v0, p0, p1, p2}, Lcom/yanhua/http/HttpServerReq;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/yanhua/http/HttpServerReq;->instance:Lcom/yanhua/http/HttpServerReq;

    return-void
.end method

.method public static init(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 45
    new-instance v0, Lcom/yanhua/http/HttpServerReq;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/http/HttpServerReq;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yanhua/http/HttpServerReq;->instance:Lcom/yanhua/http/HttpServerReq;

    return-void
.end method

.method public static init(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 51
    new-instance v0, Lcom/yanhua/http/HttpServerReq;

    invoke-direct {v0, p0, p1, p2}, Lcom/yanhua/http/HttpServerReq;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lcom/yanhua/http/HttpServerReq;->instance:Lcom/yanhua/http/HttpServerReq;

    return-void
.end method

.method private makeReqUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "http"

    if-eqz p1, :cond_0

    .line 117
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p1

    :cond_0
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 119
    iget-boolean v3, p0, Lcom/yanhua/http/HttpServerReq;->isHttps:Z

    if-eqz v3, :cond_1

    const-string v0, "https"

    :cond_1
    aput-object v0, v1, v2

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/yanhua/http/HttpServerReq;->hostName:Ljava/lang/String;

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/yanhua/http/HttpServerReq;->port:Ljava/lang/String;

    aput-object v2, v1, v0

    const/4 v0, 0x3

    const-string v2, ""

    if-eqz p1, :cond_2

    .line 120
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    .line 121
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    :cond_2
    aput-object v2, v1, v0

    const-string p1, "%s://%s:%s/%s"

    .line 119
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public cancelReq(Z)V
    .locals 0

    .line 107
    invoke-static {p1}, Lcom/yanhua/http/HttpReq;->cancel(Z)V

    return-void
.end method

.method public getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 1

    const/4 v0, 0x0

    .line 83
    invoke-virtual {p0, p1, v0, p2}, Lcom/yanhua/http/HttpServerReq;->getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method public getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V
    .locals 1

    const/4 v0, 0x0

    .line 87
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/yanhua/http/HttpServerReq;->getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V

    return-void
.end method

.method public getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 1

    const/4 v0, 0x0

    .line 91
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/yanhua/http/HttpServerReq;->getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V

    return-void
.end method

.method public getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lcom/yanhua/http/HttpServerReq;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2, p3, p4}, Lcom/yanhua/http/HttpReq;->getAsyncHttp(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V

    return-void
.end method

.method public getReqSyn(Ljava/lang/String;)[B
    .locals 1

    const/4 v0, 0x0

    .line 58
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/http/HttpServerReq;->getReqSyn(Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)[B

    move-result-object p1

    return-object p1
.end method

.method public getReqSyn(Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)[B
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/yanhua/http/HttpServerReq;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/yanhua/http/HttpReq;->getSyncHttp(Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)[B

    move-result-object p1

    return-object p1
.end method

.method public postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 1

    const/4 v0, 0x0

    .line 99
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/yanhua/http/HttpServerReq;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V

    return-void
.end method

.method public postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V
    .locals 0

    .line 103
    invoke-direct {p0, p1}, Lcom/yanhua/http/HttpServerReq;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2, p3, p4}, Lcom/yanhua/http/HttpReq;->postAsyncHttp(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V

    return-void
.end method

.method public postReqSyn(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;)[B
    .locals 1

    const/4 v0, 0x0

    .line 64
    invoke-virtual {p0, p1, p2, v0}, Lcom/yanhua/http/HttpServerReq;->postReqSyn(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

.method public postReqSyn(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;)[B
    .locals 0

    const/4 p3, 0x0

    .line 67
    invoke-virtual {p0, p1, p2, p3, p3}, Lcom/yanhua/http/HttpServerReq;->postReqSyn(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)[B

    move-result-object p1

    return-object p1
.end method

.method public postReqSyn(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)[B
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/yanhua/http/HttpServerReq;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2, p3, p4}, Lcom/yanhua/http/HttpReq;->postSyncHttp(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)[B

    move-result-object p1

    return-object p1
.end method

.method public postReqSynStr(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 73
    invoke-virtual {p0, p1, p2, v0}, Lcom/yanhua/http/HttpServerReq;->postReqSynStr(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public postReqSynStr(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p3, 0x0

    .line 76
    invoke-virtual {p0, p1, p2, p3, p3}, Lcom/yanhua/http/HttpServerReq;->postReqSynStr(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public postReqSynStr(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)Ljava/lang/String;
    .locals 0

    .line 79
    invoke-direct {p0, p1}, Lcom/yanhua/http/HttpServerReq;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2, p3, p4}, Lcom/yanhua/http/HttpReq;->postSyncHttpStr(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;Lcom/yanhua/http/HttpConfig;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
