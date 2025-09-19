.class public final Lcom/youdao/sdk/app/other/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/lang/Iterable;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;


# direct methods
.method public constructor <init>(Ljava/lang/Iterable;Landroid/content/Context;Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/youdao/sdk/app/other/k;->a:Ljava/lang/Iterable;

    iput-object p2, p0, Lcom/youdao/sdk/app/other/k;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/youdao/sdk/app/other/k;->c:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 129
    iget-object v0, p0, Lcom/youdao/sdk/app/other/k;->a:Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 131
    :try_start_0
    iget-object v2, p0, Lcom/youdao/sdk/app/other/k;->b:Landroid/content/Context;

    invoke-static {v1, v2}, Lcom/youdao/sdk/common/HttpClient;->initializeHttpGet(Ljava/lang/String;Landroid/content/Context;)Lorg/apache/http/client/methods/HttpGet;

    move-result-object v2

    .line 133
    new-instance v3, Lcom/youdao/sdk/common/DownloadTask;

    iget-object v4, p0, Lcom/youdao/sdk/app/other/k;->c:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;

    invoke-direct {v3, v4}, Lcom/youdao/sdk/common/DownloadTask;-><init>(Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;)V

    const/4 v4, 0x1

    new-array v4, v4, [Lorg/apache/http/client/methods/HttpUriRequest;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    invoke-static {v3, v4}, Lcom/youdao/sdk/common/util/AsyncTasks;->safeExecuteOnExecutor(Landroid/os/AsyncTask;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 136
    :catch_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to hit tracking endpoint: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method
