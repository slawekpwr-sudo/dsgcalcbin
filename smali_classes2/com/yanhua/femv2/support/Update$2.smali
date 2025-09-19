.class Lcom/yanhua/femv2/support/Update$2;
.super Lcom/loopj/android/http/AsyncHttpResponseHandler;
.source "Update.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/Update;->checkApk()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-direct {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    .line 255
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setErrorNumber(I)V

    .line 256
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string p2, "Net request failure"

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setErrorMessage(Ljava/lang/String;)V

    .line 257
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 0

    .line 236
    :try_start_0
    new-instance p1, Ljava/lang/String;

    const-string p2, "utf-8"

    invoke-direct {p1, p3, p2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 237
    new-instance p2, Lorg/json/JSONObject;

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "data"

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 238
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string p3, "buildVersion"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setBuildVersion(Ljava/lang/String;)V

    .line 239
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string p3, "buildVersionNo"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setBuildVersionNo(Ljava/lang/String;)V

    .line 240
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string p3, "buildUpdateDescription"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setBuildUpdateDescription(Ljava/lang/String;)V

    .line 241
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string p3, "buildShortcutUrl"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setBuildShortcutUrl(Ljava/lang/String;)V

    .line 242
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string p3, "downloadURL"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setDownloadUrl(Ljava/lang/String;)V

    .line 243
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string p2, "3.0.106"

    iget-object p3, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    .line 244
    invoke-virtual {p3}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->getBuildVersion()Ljava/lang/String;

    move-result-object p3

    .line 243
    invoke-static {p2, p3}, Lcom/yanhua/femv2/utils/Util;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    if-gez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setHaveNewVersion(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 246
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 247
    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const/4 p3, -0x1

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setErrorNumber(I)V

    .line 248
    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setErrorMessage(Ljava/lang/String;)V

    .line 250
    :goto_1
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$2;->val$updateCheckApkInfo:Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
