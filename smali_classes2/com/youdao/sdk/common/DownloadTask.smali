.class public Lcom/youdao/sdk/common/DownloadTask;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lorg/apache/http/client/methods/HttpUriRequest;",
        "Ljava/lang/Void;",
        "Lcom/youdao/sdk/common/DownloadResponse;",
        ">;"
    }
.end annotation


# instance fields
.field private final mDownloadTaskListener:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;

.field private mUrl:Ljava/lang/String;

.field private timeout:I


# direct methods
.method public constructor <init>(Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/16 v0, 0x2710

    .line 16
    iput v0, p0, Lcom/youdao/sdk/common/DownloadTask;->timeout:I

    if-eqz p1, :cond_0

    .line 27
    iput-object p1, p0, Lcom/youdao/sdk/common/DownloadTask;->mDownloadTaskListener:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;

    return-void

    .line 24
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "DownloadTaskListener must not be null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;I)V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/16 v0, 0x2710

    .line 16
    iput v0, p0, Lcom/youdao/sdk/common/DownloadTask;->timeout:I

    if-eqz p1, :cond_0

    .line 34
    iput p2, p0, Lcom/youdao/sdk/common/DownloadTask;->timeout:I

    .line 35
    iput-object p1, p0, Lcom/youdao/sdk/common/DownloadTask;->mDownloadTaskListener:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;

    return-void

    .line 32
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "DownloadTaskListener must not be null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method protected varargs doInBackground([Lorg/apache/http/client/methods/HttpUriRequest;)Lcom/youdao/sdk/common/DownloadResponse;
    .locals 5

    const-string v0, "Download task threw an internal exception"

    const/4 v1, 0x0

    if-eqz p1, :cond_6

    .line 40
    array-length v2, p1

    if-eqz v2, :cond_6

    const/4 v2, 0x0

    aget-object v3, p1, v2

    if-nez v3, :cond_0

    goto :goto_4

    .line 45
    :cond_0
    aget-object p1, p1, v2

    .line 46
    invoke-interface {p1}, Lorg/apache/http/client/methods/HttpUriRequest;->getURI()Ljava/net/URI;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/youdao/sdk/common/DownloadTask;->mUrl:Ljava/lang/String;

    const/4 v2, 0x1

    .line 50
    :try_start_0
    iget v3, p0, Lcom/youdao/sdk/common/DownloadTask;->timeout:I

    invoke-static {v3}, Lcom/youdao/sdk/common/HttpClient;->getHttpClient(I)Landroid/net/http/AndroidHttpClient;

    move-result-object v3
    :try_end_0
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 51
    :try_start_1
    invoke-virtual {v3, p1}, Landroid/net/http/AndroidHttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object p1

    .line 52
    new-instance v4, Lcom/youdao/sdk/common/DownloadResponse;

    invoke-direct {v4, p1}, Lcom/youdao/sdk/common/DownloadResponse;-><init>(Lorg/apache/http/HttpResponse;)V
    :try_end_1
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    .line 67
    invoke-virtual {v3}, Landroid/net/http/AndroidHttpClient;->close()V

    :cond_1
    return-object v4

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object v3, v1

    goto :goto_3

    :catch_3
    move-exception p1

    move-object v3, v1

    .line 62
    :goto_0
    :try_start_2
    invoke-static {v0, p1}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 63
    invoke-virtual {p0, v2}, Lcom/youdao/sdk/common/DownloadTask;->cancel(Z)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v3, :cond_2

    .line 67
    invoke-virtual {v3}, Landroid/net/http/AndroidHttpClient;->close()V

    :cond_2
    return-object v1

    :catch_4
    move-exception p1

    move-object v3, v1

    .line 58
    :goto_1
    :try_start_3
    invoke-static {v0, p1}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 59
    invoke-virtual {p0, v2}, Lcom/youdao/sdk/common/DownloadTask;->cancel(Z)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v3, :cond_3

    .line 67
    invoke-virtual {v3}, Landroid/net/http/AndroidHttpClient;->close()V

    :cond_3
    return-object v1

    :catch_5
    move-exception p1

    move-object v3, v1

    .line 54
    :goto_2
    :try_start_4
    invoke-static {v0, p1}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 55
    invoke-virtual {p0, v2}, Lcom/youdao/sdk/common/DownloadTask;->cancel(Z)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v3, :cond_4

    .line 67
    invoke-virtual {v3}, Landroid/net/http/AndroidHttpClient;->close()V

    :cond_4
    return-object v1

    :goto_3
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroid/net/http/AndroidHttpClient;->close()V

    :cond_5
    throw p1

    :cond_6
    :goto_4
    const-string p1, "Download task tried to execute null or empty url"

    .line 41
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    return-object v1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 13
    check-cast p1, [Lorg/apache/http/client/methods/HttpUriRequest;

    invoke-virtual {p0, p1}, Lcom/youdao/sdk/common/DownloadTask;->doInBackground([Lorg/apache/http/client/methods/HttpUriRequest;)Lcom/youdao/sdk/common/DownloadResponse;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/youdao/sdk/common/DownloadTask;->mDownloadTaskListener:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;

    iget-object v1, p0, Lcom/youdao/sdk/common/DownloadTask;->mUrl:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;->onComplete(Ljava/lang/String;Lcom/youdao/sdk/common/DownloadResponse;)V

    return-void
.end method

.method protected onPostExecute(Lcom/youdao/sdk/common/DownloadResponse;)V
    .locals 2

    .line 74
    invoke-virtual {p0}, Lcom/youdao/sdk/common/DownloadTask;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    invoke-virtual {p0}, Lcom/youdao/sdk/common/DownloadTask;->onCancelled()V

    return-void

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/youdao/sdk/common/DownloadTask;->mDownloadTaskListener:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;

    iget-object v1, p0, Lcom/youdao/sdk/common/DownloadTask;->mUrl:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;->onComplete(Ljava/lang/String;Lcom/youdao/sdk/common/DownloadResponse;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 13
    check-cast p1, Lcom/youdao/sdk/common/DownloadResponse;

    invoke-virtual {p0, p1}, Lcom/youdao/sdk/common/DownloadTask;->onPostExecute(Lcom/youdao/sdk/common/DownloadResponse;)V

    return-void
.end method
