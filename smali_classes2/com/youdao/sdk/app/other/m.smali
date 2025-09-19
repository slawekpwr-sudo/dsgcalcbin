.class public final Lcom/youdao/sdk/app/other/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Ljava/util/Map;

.field final synthetic d:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Ljava/util/Map;Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/youdao/sdk/app/other/m;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/youdao/sdk/app/other/m;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/youdao/sdk/app/other/m;->c:Ljava/util/Map;

    iput-object p4, p0, Lcom/youdao/sdk/app/other/m;->d:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 184
    :try_start_0
    iget-object v0, p0, Lcom/youdao/sdk/app/other/m;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/youdao/sdk/app/other/m;->b:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/youdao/sdk/common/HttpClient;->initializeHttpPost(Ljava/lang/String;Landroid/content/Context;)Lorg/apache/http/client/methods/HttpPost;

    move-result-object v0

    .line 186
    iget-object v1, p0, Lcom/youdao/sdk/app/other/m;->c:Ljava/util/Map;

    .line 187
    invoke-static {v1}, Lcom/youdao/sdk/app/other/q;->a(Ljava/util/Map;)Ljava/util/List;

    move-result-object v1

    .line 188
    new-instance v2, Lorg/apache/http/client/entity/UrlEncodedFormEntity;

    invoke-direct {v2, v1}, Lorg/apache/http/client/entity/UrlEncodedFormEntity;-><init>(Ljava/util/List;)V

    invoke-virtual {v0, v2}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 189
    new-instance v1, Lcom/youdao/sdk/common/DownloadTask;

    iget-object v2, p0, Lcom/youdao/sdk/app/other/m;->d:Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;

    invoke-direct {v1, v2}, Lcom/youdao/sdk/common/DownloadTask;-><init>(Lcom/youdao/sdk/common/DownloadTask$DownloadTaskListener;)V

    const/4 v2, 0x1

    new-array v2, v2, [Lorg/apache/http/client/methods/HttpUriRequest;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Lcom/youdao/sdk/common/util/AsyncTasks;->safeExecuteOnExecutor(Landroid/os/AsyncTask;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 192
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to hit tracking endpoint: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/app/other/m;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
