.class Lcom/yanhua/femv2/support/Update$5;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "Update.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/Update;->updateApkOurServer(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;


# direct methods
.method constructor <init>(Ljava/io/File;Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;)V
    .locals 0

    .line 369
    iput-object p2, p0, Lcom/yanhua/femv2/support/Update$5;->val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    invoke-direct {p0, p1}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Ljava/io/File;)V
    .locals 0

    .line 372
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$5;->val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->setErrorNumber(I)V

    .line 374
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$5;->val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public onProgress(JJ)V
    .locals 3

    const-wide/16 v0, 0x1

    cmp-long v2, p3, v0

    if-gez v2, :cond_0

    .line 389
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$5;->val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->setErrorNumber(I)V

    goto :goto_0

    .line 391
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$5;->val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    long-to-float p1, p1

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p1, p1, p2

    long-to-float p2, p3

    div-float/2addr p1, p2

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->setPercent(I)V

    .line 392
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$5;->val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/io/File;)V
    .locals 0

    .line 379
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$5;->val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->getErrorNumber()I

    move-result p1

    const/4 p2, -0x1

    if-ne p2, p1, :cond_0

    .line 380
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$5;->val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/FileUtils;->readFromFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->setErrorMessage(Ljava/lang/String;)V

    .line 382
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$5;->val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->setFinished(Z)V

    .line 383
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$5;->val$downloadInfo:Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
