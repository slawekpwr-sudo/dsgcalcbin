.class public final Lcom/youdao/sdk/app/other/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/util/Map;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;


# direct methods
.method public constructor <init>(Ljava/util/Map;Ljava/lang/String;ILcom/youdao/sdk/app/HttpHelper$HttpJsonListener;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/youdao/sdk/app/other/c;->a:Ljava/util/Map;

    iput-object p2, p0, Lcom/youdao/sdk/app/other/c;->b:Ljava/lang/String;

    iput p3, p0, Lcom/youdao/sdk/app/other/c;->c:I

    iput-object p4, p0, Lcom/youdao/sdk/app/other/c;->d:Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 47
    iget-object v1, p0, Lcom/youdao/sdk/app/other/c;->a:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 48
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 49
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 50
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 51
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 53
    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    invoke-direct {v4, v3, v2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 56
    :cond_1
    new-instance v1, Lorg/apache/http/client/methods/HttpPost;

    iget-object v2, p0, Lcom/youdao/sdk/app/other/c;->b:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    const-string v2, "Content-Type"

    const-string v3, "application/x-www-form-urlencoded; charset=utf-8"

    .line 57
    invoke-virtual {v1, v2, v3}, Lorg/apache/http/client/methods/HttpPost;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 62
    :try_start_0
    new-instance v3, Lorg/apache/http/client/entity/UrlEncodedFormEntity;

    const-string v4, "utf-8"

    invoke-direct {v3, v0, v4}, Lorg/apache/http/client/entity/UrlEncodedFormEntity;-><init>(Ljava/util/List;Ljava/lang/String;)V

    .line 64
    invoke-virtual {v1, v3}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 65
    iget v0, p0, Lcom/youdao/sdk/app/other/c;->c:I

    invoke-static {v0}, Lcom/youdao/sdk/common/HttpClient;->getHttpClient(I)Landroid/net/http/AndroidHttpClient;

    move-result-object v2

    .line 66
    invoke-virtual {v2, v1}, Landroid/net/http/AndroidHttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v0

    .line 67
    new-instance v1, Lcom/youdao/sdk/common/DownloadResponse;

    invoke-direct {v1, v0}, Lcom/youdao/sdk/common/DownloadResponse;-><init>(Lorg/apache/http/HttpResponse;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_2

    .line 74
    invoke-virtual {v2}, Landroid/net/http/AndroidHttpClient;->close()V

    .line 80
    :cond_2
    iget-object v0, p0, Lcom/youdao/sdk/app/other/c;->d:Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;

    .line 81
    invoke-static {v1}, Lcom/youdao/sdk/common/HttpResponses;->asResponseString(Lcom/youdao/sdk/common/DownloadResponse;)Ljava/lang/String;

    move-result-object v1

    .line 80
    invoke-interface {v0, v1}, Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;->onResult(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_1
    const-string v1, "Download task threw an internal exception"

    .line 69
    invoke-static {v1, v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 70
    iget-object v0, p0, Lcom/youdao/sdk/app/other/c;->d:Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;

    sget-object v1, Lcom/youdao/sdk/app/HttpErrorCode;->REQUEST_ERROR:Lcom/youdao/sdk/app/HttpErrorCode;

    invoke-interface {v0, v1}, Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;->onError(Lcom/youdao/sdk/app/HttpErrorCode;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_3

    .line 74
    invoke-virtual {v2}, Landroid/net/http/AndroidHttpClient;->close()V

    :cond_3
    return-void

    :goto_1
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/net/http/AndroidHttpClient;->close()V

    :cond_4
    throw v0
.end method
