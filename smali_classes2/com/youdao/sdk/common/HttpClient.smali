.class public Lcom/youdao/sdk/common/HttpClient;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final CONNECTION_TIMEOUT:I = 0x2710

.field private static final SOCKET_TIMEOUT:I = 0x2710

.field private static sWebViewUserAgent:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getHttpClient()Landroid/net/http/AndroidHttpClient;
    .locals 3

    .line 35
    invoke-static {}, Lcom/youdao/sdk/app/other/w;->a()Ljava/lang/String;

    move-result-object v0

    .line 37
    invoke-static {v0}, Landroid/net/http/AndroidHttpClient;->newInstance(Ljava/lang/String;)Landroid/net/http/AndroidHttpClient;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Landroid/net/http/AndroidHttpClient;->getParams()Lorg/apache/http/params/HttpParams;

    move-result-object v1

    const/16 v2, 0x2710

    .line 40
    invoke-static {v1, v2}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 41
    invoke-static {v1, v2}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    const/4 v2, 0x1

    .line 42
    invoke-static {v1, v2}, Lorg/apache/http/client/params/HttpClientParams;->setRedirecting(Lorg/apache/http/params/HttpParams;Z)V

    return-object v0
.end method

.method public static getHttpClient(I)Landroid/net/http/AndroidHttpClient;
    .locals 2

    .line 48
    invoke-static {}, Lcom/youdao/sdk/app/other/w;->a()Ljava/lang/String;

    move-result-object v0

    .line 50
    invoke-static {v0}, Landroid/net/http/AndroidHttpClient;->newInstance(Ljava/lang/String;)Landroid/net/http/AndroidHttpClient;

    move-result-object v0

    .line 52
    invoke-virtual {v0}, Landroid/net/http/AndroidHttpClient;->getParams()Lorg/apache/http/params/HttpParams;

    move-result-object v1

    .line 53
    invoke-static {v1, p0}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 54
    invoke-static {v1, p0}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    const/4 p0, 0x1

    .line 55
    invoke-static {v1, p0}, Lorg/apache/http/client/params/HttpClientParams;->setRedirecting(Lorg/apache/http/params/HttpParams;Z)V

    return-object v0
.end method

.method public static declared-synchronized getWebViewUserAgent()Ljava/lang/String;
    .locals 2

    const-class v0, Lcom/youdao/sdk/common/HttpClient;

    monitor-enter v0

    .line 252
    :try_start_0
    sget-object v1, Lcom/youdao/sdk/common/HttpClient;->sWebViewUserAgent:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static initializeHttpGet(Ljava/lang/String;Landroid/content/Context;)Lorg/apache/http/client/methods/HttpGet;
    .locals 1

    .line 62
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v0, p0}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    .line 64
    invoke-static {}, Lcom/youdao/sdk/common/HttpClient;->getWebViewUserAgent()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    if-eqz p1, :cond_0

    .line 66
    new-instance p0, Landroid/webkit/WebView;

    invoke-direct {p0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    .line 67
    invoke-virtual {p0}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object p0

    .line 66
    invoke-static {p0}, Lcom/youdao/sdk/common/HttpClient;->setWebViewUserAgent(Ljava/lang/String;)V

    .line 70
    :cond_0
    invoke-static {}, Lcom/youdao/sdk/common/HttpClient;->getWebViewUserAgent()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 72
    sget-object p1, Lcom/youdao/sdk/app/other/x;->USER_AGENT:Lcom/youdao/sdk/app/other/x;

    invoke-virtual {p1}, Lcom/youdao/sdk/app/other/x;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method public static initializeHttpPost(Ljava/lang/String;Landroid/content/Context;)Lorg/apache/http/client/methods/HttpPost;
    .locals 1

    .line 80
    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v0, p0}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 82
    invoke-static {}, Lcom/youdao/sdk/common/HttpClient;->getWebViewUserAgent()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    if-eqz p1, :cond_0

    .line 84
    new-instance p0, Landroid/webkit/WebView;

    invoke-direct {p0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    .line 85
    invoke-virtual {p0}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object p0

    .line 84
    invoke-static {p0}, Lcom/youdao/sdk/common/HttpClient;->setWebViewUserAgent(Ljava/lang/String;)V

    .line 88
    :cond_0
    invoke-static {}, Lcom/youdao/sdk/common/HttpClient;->getWebViewUserAgent()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 90
    sget-object p1, Lcom/youdao/sdk/app/other/x;->USER_AGENT:Lcom/youdao/sdk/app/other/x;

    invoke-virtual {p1}, Lcom/youdao/sdk/app/other/x;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Lorg/apache/http/client/methods/HttpPost;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method public static makeOffLineBrandTrackingHttpRequestByPost(Ljava/lang/String;Landroid/content/Context;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 207
    :cond_0
    new-instance v0, Lcom/youdao/sdk/app/other/n;

    invoke-direct {v0}, Lcom/youdao/sdk/app/other/n;-><init>()V

    .line 230
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 231
    new-instance v1, Lcom/youdao/sdk/app/other/o;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/youdao/sdk/app/other/o;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/util/Map;Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;)V

    .line 248
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static makeTrackingHttpRequest(Ljava/lang/Iterable;Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 102
    :cond_0
    new-instance v0, Lcom/youdao/sdk/app/other/j;

    invoke-direct {v0}, Lcom/youdao/sdk/app/other/j;-><init>()V

    .line 125
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 126
    new-instance v1, Lcom/youdao/sdk/app/other/k;

    invoke-direct {v1, p0, p1, v0}, Lcom/youdao/sdk/app/other/k;-><init>(Ljava/lang/Iterable;Landroid/content/Context;Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;)V

    .line 142
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static makeTrackingHttpRequest(Ljava/lang/String;Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 147
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/youdao/sdk/common/HttpClient;->makeTrackingHttpRequest(Ljava/lang/Iterable;Landroid/content/Context;)V

    return-void
.end method

.method public static makeTrackingHttpRequestByPost(Ljava/lang/String;Landroid/content/Context;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 156
    :cond_0
    new-instance v0, Lcom/youdao/sdk/app/other/l;

    invoke-direct {v0}, Lcom/youdao/sdk/app/other/l;-><init>()V

    .line 179
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 180
    new-instance v1, Lcom/youdao/sdk/app/other/m;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/youdao/sdk/app/other/m;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/util/Map;Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;)V

    .line 197
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static declared-synchronized setWebViewUserAgent(Ljava/lang/String;)V
    .locals 1

    const-class v0, Lcom/youdao/sdk/common/HttpClient;

    monitor-enter v0

    .line 256
    :try_start_0
    sput-object p0, Lcom/youdao/sdk/common/HttpClient;->sWebViewUserAgent:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 257
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
