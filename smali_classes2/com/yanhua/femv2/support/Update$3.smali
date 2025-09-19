.class Lcom/yanhua/femv2/support/Update$3;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "Update.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/Update;->checkApkOurServer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;


# direct methods
.method constructor <init>(Ljava/io/File;Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V
    .locals 0

    .line 274
    iput-object p2, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-direct {p0, p1}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Ljava/io/File;)V
    .locals 0

    .line 277
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setErrorNumber(I)V

    .line 278
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string p2, "Net request failure"

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setErrorMessage(Ljava/lang/String;)V

    .line 279
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/io/File;)V
    .locals 6

    .line 284
    invoke-static {p3}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "\r\n"

    .line 285
    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const/4 p3, 0x0

    move-object v0, p2

    move-object v1, v0

    const/4 p2, 0x0

    .line 289
    :goto_0
    :try_start_0
    array-length v2, p1

    const/4 v3, 0x1

    if-ge p2, v2, :cond_3

    .line 290
    aget-object v2, p1, p2

    const-string v4, "MainVersion"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "="

    if-eqz v2, :cond_0

    .line 291
    :try_start_1
    aget-object v0, p1, p2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v3

    .line 293
    :cond_0
    aget-object v2, p1, p2

    const-string v5, "Description"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 294
    aget-object v1, p1, p2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_1
    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    new-array p1, v3, [Ljava/lang/Object;

    aput-object v0, p1, p3

    const-string p2, "acdp-online-%s.apk"

    .line 305
    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-array p2, v3, [Ljava/lang/Object;

    aput-object p1, p2, p3

    const-string p1, "http://www.acdpmaster.com/img/ACDP_exe/version/%s"

    .line 306
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 308
    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string v2, "3.0.106"

    .line 309
    invoke-static {v2, v0}, Lcom/yanhua/femv2/utils/Util;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_4

    const/4 p3, 0x1

    .line 308
    :cond_4
    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setHaveNewVersion(Z)V

    .line 310
    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setBuildVersion(Ljava/lang/String;)V

    .line 311
    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setBuildVersionNo(Ljava/lang/String;)V

    .line 312
    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p2, v1}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setBuildUpdateDescription(Ljava/lang/String;)V

    .line 313
    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setBuildShortcutUrl(Ljava/lang/String;)V

    .line 314
    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setDownloadUrl(Ljava/lang/String;)V

    .line 315
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void

    .line 300
    :catch_0
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setErrorNumber(I)V

    .line 301
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string p2, "File data error"

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setErrorMessage(Ljava/lang/String;)V

    .line 302
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$3;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
