.class public Lcom/yanhua/femv2/net/http/HTTPClient;
.super Ljava/lang/Object;
.source "HTTPClient.java"


# static fields
.field public static final TIMEOUT_10:I = 0x2710

.field public static final TIMEOUT_60:I = 0xea60

.field private static client:Lcom/loopj/android/http/AsyncHttpClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    new-instance v0, Lcom/loopj/android/http/AsyncHttpClient;

    invoke-direct {v0}, Lcom/loopj/android/http/AsyncHttpClient;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    .line 22
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, Lcom/loopj/android/http/AsyncHttpClient;->setConnectTimeout(I)V

    .line 23
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    const v1, 0xea60

    invoke-virtual {v0, v1}, Lcom/loopj/android/http/AsyncHttpClient;->setResponseTimeout(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 1

    const v0, 0xea60

    .line 36
    invoke-static {p0, p1, v0}, Lcom/yanhua/femv2/net/http/HTTPClient;->get(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;I)V

    return-void
.end method

.method public static get(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;I)V
    .locals 1

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 29
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p2}, Lcom/loopj/android/http/AsyncHttpClient;->setResponseTimeout(I)V

    .line 31
    :cond_0
    sget-object p2, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {p2, p0, p1}, Lcom/loopj/android/http/AsyncHttpClient;->get(Ljava/lang/String;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static get(Ljava/lang/String;Lcom/loopj/android/http/BinaryHttpResponseHandler;)V
    .locals 1

    .line 64
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p0, p1}, Lcom/loopj/android/http/AsyncHttpClient;->get(Ljava/lang/String;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static get(Ljava/lang/String;Lcom/loopj/android/http/JsonHttpResponseHandler;)V
    .locals 1

    .line 54
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p0, p1}, Lcom/loopj/android/http/AsyncHttpClient;->get(Ljava/lang/String;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static get(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 1

    .line 41
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p0, p1, p2}, Lcom/loopj/android/http/AsyncHttpClient;->get(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static get(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;I)V
    .locals 1

    const/4 v0, -0x1

    if-eq p3, v0, :cond_0

    .line 46
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p3}, Lcom/loopj/android/http/AsyncHttpClient;->setResponseTimeout(I)V

    .line 48
    :cond_0
    sget-object p3, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {p3, p0, p1, p2}, Lcom/loopj/android/http/AsyncHttpClient;->get(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static get(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/JsonHttpResponseHandler;)V
    .locals 1

    .line 59
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p0, p1, p2}, Lcom/loopj/android/http/AsyncHttpClient;->get(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static getClient()Lcom/loopj/android/http/AsyncHttpClient;
    .locals 1

    .line 94
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    return-object v0
.end method

.method public static post(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 1

    .line 70
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p0, p1}, Lcom/loopj/android/http/AsyncHttpClient;->post(Ljava/lang/String;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static post(Ljava/lang/String;Lcom/loopj/android/http/BinaryHttpResponseHandler;)V
    .locals 1

    .line 90
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p0, p1}, Lcom/loopj/android/http/AsyncHttpClient;->post(Ljava/lang/String;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static post(Ljava/lang/String;Lcom/loopj/android/http/JsonHttpResponseHandler;)V
    .locals 1

    .line 80
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p0, p1}, Lcom/loopj/android/http/AsyncHttpClient;->post(Ljava/lang/String;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 1

    .line 75
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p0, p1, p2}, Lcom/loopj/android/http/AsyncHttpClient;->post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method

.method public static post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/JsonHttpResponseHandler;)V
    .locals 1

    .line 85
    sget-object v0, Lcom/yanhua/femv2/net/http/HTTPClient;->client:Lcom/loopj/android/http/AsyncHttpClient;

    invoke-virtual {v0, p0, p1, p2}, Lcom/loopj/android/http/AsyncHttpClient;->post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/ResponseHandlerInterface;)Lcom/loopj/android/http/RequestHandle;

    return-void
.end method
