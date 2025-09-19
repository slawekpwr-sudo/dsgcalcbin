.class Lcom/yanhua/femv2/support/InitResource$1;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "InitResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/InitResource;->initResGo(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Ljava/io/File;Lcom/yanhua/femv2/support/InitResource$Callback;Landroid/content/Context;)V
    .locals 0

    .line 41
    iput-object p2, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    iput-object p3, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$context:Landroid/content/Context;

    invoke-direct {p0, p1}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Ljava/io/File;)V
    .locals 0

    .line 44
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "initResGo()-onFailure()------>>>"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource;->access$200()Z

    move-result p1

    const-string p2, "initResGo()-onFailure()<<<------"

    if-eqz p1, :cond_0

    .line 46
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p3, "initResGo()-onFailure():\u5df2\u7ecf\u6709\u9519\u8bef\u53d1\u751f."

    invoke-static {p1, p3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 50
    :cond_0
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p3, "initResGo()-onFailure():\u6709\u9519\u8bef\u53d1\u751f."

    invoke-static {p1, p3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    iget-object p1, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    iget-object p3, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$context:Landroid/content/Context;

    const p4, 0x7f100144

    invoke-virtual {p3, p4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Lcom/yanhua/femv2/support/InitResource$Callback;->error(Ljava/lang/String;)V

    .line 52
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onProgress(JJ)V
    .locals 10

    .line 75
    const-class v0, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "initResGo()-onProgress()------>>>"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "initResGo()-onProgress()<<<------"

    const-wide/16 v1, 0x1

    cmp-long v3, p3, v1

    if-gez v3, :cond_0

    .line 77
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "initResGo()-onProgress(), \u53d1\u751f\u9519\u8bef:totalSize < 1"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 79
    invoke-static {p1}, Lcom/yanhua/femv2/support/InitResource;->access$202(Z)Z

    .line 80
    iget-object p1, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    iget-object p2, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$context:Landroid/content/Context;

    const p3, 0x7f100144

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/support/InitResource$Callback;->error(Ljava/lang/String;)V

    .line 81
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    long-to-double v1, p1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    mul-double v1, v1, v3

    long-to-double p3, p3

    div-double/2addr v1, p3

    const-wide/high16 p3, 0x4059000000000000L    # 100.0

    mul-double v1, v1, p3

    const-wide/high16 p3, 0x3fe0000000000000L    # 0.5

    add-double/2addr v1, p3

    double-to-int v6, v1

    .line 85
    const-class p3, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initResGo()-onProgress(), percentage:"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    iget-object v3, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    const/4 v7, 0x1

    const/4 v8, 0x1

    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$100()Ljava/lang/String;

    move-result-object v9

    move-wide v4, p1

    invoke-interface/range {v3 .. v9}, Lcom/yanhua/femv2/support/InitResource$Callback;->progress(JIIILjava/lang/String;)V

    .line 89
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 9

    .line 94
    const-class v0, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "initResGo()-onStart()------>>>"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    const-class v0, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initResGo()-onStart(), Args.fetchUrl:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$000()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "initResGo()-onStart(), Args.storagePath:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$100()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 95
    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    iget-object v2, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v8, ""

    invoke-interface/range {v2 .. v8}, Lcom/yanhua/femv2/support/InitResource$Callback;->progress(JIIILjava/lang/String;)V

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$000()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$100()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/yanhua/femv2/support/InitResource$Callback;->startDownload(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    const-class v0, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "initResGo()-onStart()<<<------"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/io/File;)V
    .locals 8

    .line 57
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "initResGo()-onSuccess()------>>>"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource;->access$200()Z

    move-result p1

    const-string p2, "initResGo()-onSuccess()<<<------"

    if-eqz p1, :cond_0

    .line 59
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p3, "initResGo()-onSuccess():\u5df2\u7ecf\u6709\u9519\u8bef\u53d1\u751f."

    invoke-static {p1, p3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 63
    :cond_0
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p3, "initResGo()-onSuccess():\u4e0b\u8f7d\u6210\u529f."

    invoke-static {p1, p3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    iget-object p1, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$100()Ljava/lang/String;

    move-result-object p3

    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$300()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p3, v0}, Lcom/yanhua/femv2/support/InitResource$Callback;->startUnzip(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    iget-object v1, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, ""

    invoke-interface/range {v1 .. v7}, Lcom/yanhua/femv2/support/InitResource$Callback;->progress(JIIILjava/lang/String;)V

    .line 68
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p3, "initResGo()-onSuccess():\u5f00\u59cb\u89e3\u538b."

    invoke-static {p1, p3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    iget-object p1, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$context:Landroid/content/Context;

    iget-object p3, p0, Lcom/yanhua/femv2/support/InitResource$1;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    invoke-static {p1, p3}, Lcom/yanhua/femv2/support/InitResource;->unzipGo(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V

    .line 70
    const-class p1, Lcom/yanhua/femv2/support/InitResource;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
