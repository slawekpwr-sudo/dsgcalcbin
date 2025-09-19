.class Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;
.super Ljava/lang/Object;
.source "ShopActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/ShopActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "JavaScriptInterfaceAA"
.end annotation


# static fields
.field public static final JSInterface:Ljava/lang/String; = "external"


# instance fields
.field isLogFile:Z

.field isLogTerminal:Z

.field private mShareData:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

.field final synthetic this$0:Lcom/yanhua/femv2/activity/ShopActivity;


# direct methods
.method private constructor <init>(Lcom/yanhua/femv2/activity/ShopActivity;)V
    .locals 1

    .line 491
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 489
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->isLogFile:Z

    const/4 p1, 0x0

    .line 490
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->isLogTerminal:Z

    .line 492
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->mShareData:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/activity/ShopActivity;Lcom/yanhua/femv2/activity/ShopActivity$1;)V
    .locals 0

    .line 486
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;-><init>(Lcom/yanhua/femv2/activity/ShopActivity;)V

    return-void
.end method


# virtual methods
.method public acdpAction(Ljava/lang/Object;Lwendu/dsbridge/CompletionHandler;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_0

    .line 538
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$1002(Lcom/yanhua/femv2/activity/ShopActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 539
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$1000(Lcom/yanhua/femv2/activity/ShopActivity;)Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x457

    invoke-static {p1, p2, v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$1100(Lcom/yanhua/femv2/activity/ShopActivity;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public androidShareWechat()V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    return-void
.end method

.method public callRongyunNumber(Ljava/lang/Object;Lwendu/dsbridge/CompletionHandler;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_0

    .line 668
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$1002(Lcom/yanhua/femv2/activity/ShopActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 673
    :try_start_0
    new-instance p2, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "code"

    .line 674
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, "token"

    .line 675
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const-string v0, "200"

    .line 676
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, ""

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 677
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->connectRongCloud(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 681
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public getAppInfo(Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string p1, "1.0.1"

    .line 688
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "platfrom"

    const-string v2, "android"

    .line 690
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "appName"

    const-string v2, "ACDP"

    .line 698
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "appVersion"

    .line 699
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "package"

    .line 700
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/ShopActivity;->access$1200(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/yanhua/femv2/activity/ShopActivity;->getPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "user-Agent"

    const-string v2, "com.yanhua.femv2"

    .line 701
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "webViewVersion"

    .line 702
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "language"

    const-string v1, "en"

    .line 703
    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 705
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public js_connect_rc_token(Ljava/lang/Object;Lwendu/dsbridge/CompletionHandler;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_0

    .line 598
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "token"

    .line 599
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, ""

    .line 600
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 603
    new-instance v0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$2;

    invoke-direct {v0, p0, p2}, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$2;-><init>(Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;Lwendu/dsbridge/CompletionHandler;)V

    invoke-static {p1, v0}, Lio/rong/imkit/RongIM;->connect(Ljava/lang/String;Lio/rong/imlib/RongIMClient$ConnectCallback;)Lio/rong/imkit/RongIM;

    .line 633
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/activity/ShopActivity;->myUserId:Ljava/lang/String;

    .line 636
    sget-object p1, Lcom/yanhua/femv2/activity/ShopActivity;->myUserId:Ljava/lang/String;

    new-instance p2, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$3;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$3;-><init>(Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;)V

    invoke-static {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getUserInfo(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 659
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public js_isAcdpLogin(Ljava/lang/Object;Lwendu/dsbridge/CompletionHandler;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 525
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result p1

    .line 526
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "state"

    .line 528
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 530
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 532
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lwendu/dsbridge/CompletionHandler;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method public js_login_success(Ljava/lang/Object;Lwendu/dsbridge/CompletionHandler;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_0

    .line 554
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$1002(Lcom/yanhua/femv2/activity/ShopActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 559
    :try_start_0
    new-instance p2, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "code"

    .line 560
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, "token"

    .line 561
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const-string v0, "200"

    .line 562
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, ""

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 563
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->connectRongCloud(Ljava/lang/String;)V

    .line 564
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/activity/ShopActivity;->myUserId:Ljava/lang/String;

    .line 566
    sget-object p1, Lcom/yanhua/femv2/activity/ShopActivity;->myUserId:Ljava/lang/String;

    new-instance p2, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$1;-><init>(Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;)V

    invoke-static {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getUserInfo(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 586
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public saveImage(Ljava/lang/Object;Lwendu/dsbridge/CompletionHandler;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 501
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "imageUrl"

    .line 502
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, "/"

    .line 503
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    .line 504
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 506
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-static {v2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    .line 507
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "(code "

    if-eqz p1, :cond_0

    :try_start_1
    const-string p1, "1"

    .line 509
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    const-string p1, "0"

    .line 511
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 513
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lwendu/dsbridge/CompletionHandler;->complete(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 515
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method
