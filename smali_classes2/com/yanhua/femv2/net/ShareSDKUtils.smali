.class public Lcom/yanhua/femv2/net/ShareSDKUtils;
.super Lcom/tencent/smtt/sdk/WebViewClient;
.source "ShareSDKUtils.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field private static final API_AUTHORIZE:Ljava/lang/String; = "authorize"

.field private static final API_CANCEL_AUTHORIZE:Ljava/lang/String; = "cancelAuthorize"

.field private static final API_CLOSE_SSO:Ljava/lang/String; = "closeSSOWhenAuthorize"

.field private static final API_FOLLOW_FRIEND:Ljava/lang/String; = "addFriend"

.field private static final API_GET_AUTH_INFO:Ljava/lang/String; = "getAuthInfo"

.field private static final API_GET_FRIEND_LIST:Ljava/lang/String; = "getFriendList"

.field private static final API_GET_USER_INFO:Ljava/lang/String; = "getUserInfo"

.field private static final API_INIT_SDK_AND_SET_PLATFORM_CONFIG:Ljava/lang/String; = "initSDKAndSetPlatfromConfig"

.field private static final API_IS_AUTH_VALID:Ljava/lang/String; = "isAuthorizedValid"

.field private static final API_IS_CLIENT_VALID:Ljava/lang/String; = "isClientValid"

.field private static final API_MULTI_SHARE:Ljava/lang/String; = "oneKeyShareContent"

.field private static final API_SHARE_CONTENT:Ljava/lang/String; = "shareContent"

.field private static final API_SHOW_SHARE_MENU:Ljava/lang/String; = "showShareMenu"

.field private static final API_SHOW_SHARE_VIEW:Ljava/lang/String; = "showShareView"

.field public static final MSG_JS_CALL:I = 0x2

.field public static final MSG_LOAD_URL:I = 0x1


# instance fields
.field private context:Landroid/content/Context;

.field private disableSSO:Z

.field private hashon:Lcom/mob/tools/utils/Hashon;

.field private webview:Lcom/tencent/smtt/sdk/WebView;

.field private wvClient:Lcom/yanhua/femv2/net/SSDKWebViewClient;


# direct methods
.method private constructor <init>(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/sdk/WebViewClient;)V
    .locals 1

    .line 60
    invoke-direct {p0}, Lcom/tencent/smtt/sdk/WebViewClient;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->disableSSO:Z

    .line 61
    new-instance v0, Lcom/mob/tools/utils/Hashon;

    invoke-direct {v0}, Lcom/mob/tools/utils/Hashon;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->hashon:Lcom/mob/tools/utils/Hashon;

    .line 63
    iput-object p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->webview:Lcom/tencent/smtt/sdk/WebView;

    .line 64
    iget-object v0, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->webview:Lcom/tencent/smtt/sdk/WebView;

    invoke-virtual {v0}, Lcom/tencent/smtt/sdk/WebView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->context:Landroid/content/Context;

    .line 65
    new-instance v0, Lcom/yanhua/femv2/net/SSDKWebViewClient;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/net/SSDKWebViewClient;-><init>(Lcom/yanhua/femv2/net/ShareSDKUtils;)V

    iput-object v0, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->wvClient:Lcom/yanhua/femv2/net/SSDKWebViewClient;

    .line 66
    iget-object v0, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->wvClient:Lcom/yanhua/femv2/net/SSDKWebViewClient;

    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/SSDKWebViewClient;->setWebViewClient(Lcom/tencent/smtt/sdk/WebViewClient;)V

    .line 67
    iget-object p2, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->wvClient:Lcom/yanhua/femv2/net/SSDKWebViewClient;

    invoke-virtual {p1}, Lcom/tencent/smtt/sdk/WebView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/net/SSDKWebViewClient;->setContext(Landroid/content/Context;)V

    .line 68
    iget-object p2, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->webview:Lcom/tencent/smtt/sdk/WebView;

    iget-object v0, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->wvClient:Lcom/yanhua/femv2/net/SSDKWebViewClient;

    invoke-virtual {p2, v0}, Lcom/tencent/smtt/sdk/WebView;->setWebViewClient(Lcom/tencent/smtt/sdk/WebViewClient;)V

    .line 69
    invoke-virtual {p1}, Lcom/tencent/smtt/sdk/WebView;->getSettings()Lcom/tencent/smtt/sdk/WebSettings;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/tencent/smtt/sdk/WebSettings;->setJavaScriptEnabled(Z)V

    const-string p2, "JSInterface"

    .line 70
    invoke-virtual {p1, p0, p2}, Lcom/tencent/smtt/sdk/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private authorize(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "platform"

    .line 296
    invoke-virtual {p5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Integer;

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    .line 297
    invoke-static {p5}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object p5

    .line 298
    invoke-static {p5}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object p5

    if-nez p5, :cond_0

    .line 300
    new-instance p1, Ljava/lang/Throwable;

    const-string p2, "Platform object is null or is invalid"

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 303
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/net/JSPlatformActionListener;

    invoke-direct {v0}, Lcom/yanhua/femv2/net/JSPlatformActionListener;-><init>()V

    .line 304
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setCallback(Landroid/os/Handler$Callback;)V

    .line 305
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setSeqId(Ljava/lang/String;)V

    .line 306
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setJSCallback(Ljava/lang/String;)V

    .line 307
    invoke-virtual {v0, p4}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setOriCallback(Ljava/lang/String;)V

    .line 308
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setApi(Ljava/lang/String;)V

    .line 309
    invoke-virtual {p5, v0}, Lcn/sharesdk/framework/Platform;->setPlatformActionListener(Lcn/sharesdk/framework/PlatformActionListener;)V

    .line 310
    iget-boolean p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->disableSSO:Z

    invoke-virtual {p5, p1}, Lcn/sharesdk/framework/Platform;->SSOSetting(Z)V

    .line 311
    invoke-virtual {p5}, Lcn/sharesdk/framework/Platform;->authorize()V

    return-void
.end method

.method private cancelAuthorize(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "platform"

    .line 319
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 320
    invoke-static {p1}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object p1

    .line 321
    invoke-static {p1}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object p1

    if-nez p1, :cond_0

    .line 323
    new-instance p1, Ljava/lang/Throwable;

    const-string v0, "Platform object is null or is invalid"

    invoke-direct {p1, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 326
    invoke-virtual {p1, v0}, Lcn/sharesdk/framework/Platform;->removeAccount(Z)V

    return-void
.end method

.method private followFriend(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "platform"

    .line 575
    invoke-virtual {p5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "friendName"

    .line 576
    invoke-virtual {p5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/String;

    .line 577
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "friendName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/net/ShareSDKUtils;->jsLog(Ljava/lang/String;)V

    .line 578
    invoke-static {v0}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object v0

    .line 579
    invoke-static {v0}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object v0

    if-nez v0, :cond_0

    .line 581
    new-instance p1, Ljava/lang/Throwable;

    const-string p2, "Platform object is null or is invalid"

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 584
    :cond_0
    new-instance v1, Lcom/yanhua/femv2/net/JSPlatformActionListener;

    invoke-direct {v1}, Lcom/yanhua/femv2/net/JSPlatformActionListener;-><init>()V

    .line 585
    invoke-virtual {v1, p0}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setCallback(Landroid/os/Handler$Callback;)V

    .line 586
    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setSeqId(Ljava/lang/String;)V

    .line 587
    invoke-virtual {v1, p3}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setJSCallback(Ljava/lang/String;)V

    .line 588
    invoke-virtual {v1, p4}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setOriCallback(Ljava/lang/String;)V

    .line 589
    invoke-virtual {v1, p2}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setApi(Ljava/lang/String;)V

    .line 590
    invoke-virtual {v0, v1}, Lcn/sharesdk/framework/Platform;->setPlatformActionListener(Lcn/sharesdk/framework/PlatformActionListener;)V

    .line 591
    iget-boolean p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->disableSSO:Z

    invoke-virtual {v0, p1}, Lcn/sharesdk/framework/Platform;->SSOSetting(Z)V

    .line 592
    invoke-virtual {v0, p5}, Lcn/sharesdk/framework/Platform;->followFriend(Ljava/lang/String;)V

    return-void
.end method

.method private getAuthInfo(Ljava/util/HashMap;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    const-string v2, "platform"

    .line 402
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 403
    invoke-static {p1}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object p1

    .line 404
    invoke-static {p1}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object p1

    const/4 v2, 0x0

    if-nez p1, :cond_0

    .line 406
    new-instance p1, Ljava/lang/Throwable;

    const-string v0, "Platform object is null or is invalid"

    invoke-direct {p1, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v2

    .line 410
    :cond_0
    new-instance v3, Lcom/yanhua/femv2/net/ShareSDKUtils$3;

    invoke-direct {v3, p0, v0}, Lcom/yanhua/femv2/net/ShareSDKUtils$3;-><init>(Lcom/yanhua/femv2/net/ShareSDKUtils;[Z)V

    invoke-virtual {p1, v3}, Lcn/sharesdk/framework/Platform;->isClientValid(Lcn/sharesdk/framework/ShareSDKCallback;)V

    .line 416
    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1

    .line 417
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 418
    invoke-virtual {p1}, Lcn/sharesdk/framework/Platform;->getDb()Lcn/sharesdk/framework/PlatformDb;

    move-result-object p1

    .line 419
    invoke-virtual {p1}, Lcn/sharesdk/framework/PlatformDb;->getExpiresIn()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "expiresIn"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 420
    invoke-virtual {p1}, Lcn/sharesdk/framework/PlatformDb;->getExpiresTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "expiresTime"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    invoke-virtual {p1}, Lcn/sharesdk/framework/PlatformDb;->getToken()Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 422
    invoke-virtual {p1}, Lcn/sharesdk/framework/PlatformDb;->getTokenSecret()Ljava/lang/String;

    move-result-object v1

    const-string v2, "tokenSecret"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    invoke-virtual {p1}, Lcn/sharesdk/framework/PlatformDb;->getUserGender()Ljava/lang/String;

    move-result-object v1

    const-string v2, "userGender"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    invoke-virtual {p1}, Lcn/sharesdk/framework/PlatformDb;->getUserId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "userID"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "openid"

    .line 425
    invoke-virtual {p1, v1}, Lcn/sharesdk/framework/PlatformDb;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "openID"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "unionid"

    .line 426
    invoke-virtual {p1, v1}, Lcn/sharesdk/framework/PlatformDb;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "unionID"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    invoke-virtual {p1}, Lcn/sharesdk/framework/PlatformDb;->getUserName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "userName"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    invoke-virtual {p1}, Lcn/sharesdk/framework/PlatformDb;->getUserIcon()Ljava/lang/String;

    move-result-object p1

    const-string v1, "userIcon"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    iget-object p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->hashon:Lcom/mob/tools/utils/Hashon;

    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/Hashon;->fromHashMap(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v2
.end method

.method private getFriendList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "platform"

    .line 545
    invoke-virtual {p5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "page"

    .line 546
    invoke-virtual {p5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "count"

    .line 547
    invoke-virtual {p5, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "account"

    .line 548
    invoke-virtual {p5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/String;

    .line 549
    invoke-static {v0}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object v0

    .line 550
    invoke-static {v0}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object v0

    if-nez v0, :cond_0

    .line 552
    new-instance p1, Ljava/lang/Throwable;

    const-string p2, "Platform object is null or is invalid"

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 555
    :cond_0
    new-instance v3, Lcom/yanhua/femv2/net/JSPlatformActionListener;

    invoke-direct {v3}, Lcom/yanhua/femv2/net/JSPlatformActionListener;-><init>()V

    .line 556
    invoke-virtual {v3, p0}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setCallback(Landroid/os/Handler$Callback;)V

    .line 557
    invoke-virtual {v3, p1}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setSeqId(Ljava/lang/String;)V

    .line 558
    invoke-virtual {v3, p3}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setJSCallback(Ljava/lang/String;)V

    .line 559
    invoke-virtual {v3, p4}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setOriCallback(Ljava/lang/String;)V

    .line 560
    invoke-virtual {v3, p2}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setApi(Ljava/lang/String;)V

    .line 561
    invoke-virtual {v0, v3}, Lcn/sharesdk/framework/Platform;->setPlatformActionListener(Lcn/sharesdk/framework/PlatformActionListener;)V

    .line 562
    iget-boolean p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->disableSSO:Z

    invoke-virtual {v0, p1}, Lcn/sharesdk/framework/Platform;->SSOSetting(Z)V

    .line 563
    invoke-virtual {v0, v2, v1, p5}, Lcn/sharesdk/framework/Platform;->listFriend(IILjava/lang/String;)V

    return-void
.end method

.method private getUserInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "platform"

    .line 381
    invoke-virtual {p5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Integer;

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    .line 382
    invoke-static {p5}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object p5

    .line 383
    invoke-static {p5}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object p5

    if-nez p5, :cond_0

    .line 385
    new-instance p1, Ljava/lang/Throwable;

    const-string p2, "Platform object is null or is invalid"

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 388
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/net/JSPlatformActionListener;

    invoke-direct {v0}, Lcom/yanhua/femv2/net/JSPlatformActionListener;-><init>()V

    .line 389
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setCallback(Landroid/os/Handler$Callback;)V

    .line 390
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setSeqId(Ljava/lang/String;)V

    .line 391
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setJSCallback(Ljava/lang/String;)V

    .line 392
    invoke-virtual {v0, p4}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setOriCallback(Ljava/lang/String;)V

    .line 393
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setApi(Ljava/lang/String;)V

    .line 394
    invoke-virtual {p5, v0}, Lcn/sharesdk/framework/Platform;->setPlatformActionListener(Lcn/sharesdk/framework/PlatformActionListener;)V

    .line 395
    iget-boolean p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->disableSSO:Z

    invoke-virtual {p5, p1}, Lcn/sharesdk/framework/Platform;->SSOSetting(Z)V

    const/4 p1, 0x0

    .line 396
    invoke-virtual {p5, p1}, Lcn/sharesdk/framework/Platform;->showUser(Ljava/lang/String;)V

    return-void
.end method

.method private initSDKAndSetPlatfromConfig(Ljava/util/HashMap;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "appSecret"

    const-string v1, "platformConfig"

    const-string v2, "appKey"

    .line 251
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "parame:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/util/HashMap;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 254
    :try_start_0
    invoke-static {v3}, Lcom/mob/MobSDK;->submitPolicyGrantResult(Z)V

    const-string v4, "false"

    const-string v5, "enableStatistics"

    .line 255
    invoke-virtual {p1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 258
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 259
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 260
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 261
    iget-object v4, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->context:Landroid/content/Context;

    invoke-static {v4, v2, v0}, Lcom/mob/MobSDK;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 262
    :cond_0
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 263
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 264
    iget-object v2, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->context:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/mob/MobSDK;->init(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 266
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/mob/MobSDK;->init(Landroid/content/Context;)V

    .line 270
    :goto_0
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 271
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    const-wide/16 v0, 0x1f4

    .line 272
    new-instance v2, Lcom/yanhua/femv2/net/ShareSDKUtils$1;

    invoke-direct {v2, p0, p1}, Lcom/yanhua/femv2/net/ShareSDKUtils$1;-><init>(Lcom/yanhua/femv2/net/ShareSDKUtils;Ljava/util/HashMap;)V

    invoke-static {v3, v0, v1, v2}, Lcom/mob/tools/utils/UIHandler;->sendEmptyMessageDelayed(IJLandroid/os/Handler$Callback;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 283
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method

.method private isAuthValid(Ljava/util/HashMap;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "platform"

    .line 335
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 336
    invoke-static {p1}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object p1

    .line 337
    invoke-static {p1}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object p1

    if-nez p1, :cond_0

    .line 339
    new-instance p1, Ljava/lang/Throwable;

    const-string v0, "Platform object is null or is invalid"

    invoke-direct {p1, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, 0x0

    return p1

    .line 342
    :cond_0
    invoke-virtual {p1}, Lcn/sharesdk/framework/Platform;->isAuthValid()Z

    move-result p1

    return p1
.end method

.method private isClientValid(Ljava/util/HashMap;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    const-string v3, "platform"

    .line 352
    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 353
    invoke-static {p1}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object p1

    .line 354
    invoke-static {p1}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object p1

    if-nez p1, :cond_0

    .line 356
    new-instance p1, Ljava/lang/Throwable;

    const-string v0, "Platform object is null or is invalid"

    invoke-direct {p1, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v2

    .line 359
    :cond_0
    new-instance v3, Lcom/yanhua/femv2/net/ShareSDKUtils$2;

    invoke-direct {v3, p0, v1}, Lcom/yanhua/femv2/net/ShareSDKUtils$2;-><init>(Lcom/yanhua/femv2/net/ShareSDKUtils;[Z)V

    invoke-virtual {p1, v3}, Lcn/sharesdk/framework/Platform;->isClientValid(Lcn/sharesdk/framework/ShareSDKCallback;)V

    .line 366
    aget-boolean p1, v1, v2

    if-eqz p1, :cond_1

    return v0

    :cond_1
    return v2
.end method

.method private jsCallback([Ljava/lang/Object;)V
    .locals 9

    const/4 v0, 0x0

    .line 138
    aget-object v0, p1, v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    .line 139
    aget-object v2, p1, v1

    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    const/4 v2, 0x2

    .line 140
    aget-object v2, p1, v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x3

    .line 141
    aget-object p1, p1, v3

    check-cast p1, Ljava/lang/String;

    .line 145
    :try_start_0
    iget-object v3, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->hashon:Lcom/mob/tools/utils/Hashon;

    invoke-virtual {v3, v2}, Lcom/mob/tools/utils/Hashon;->fromJson(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v6

    if-nez v6, :cond_0

    .line 147
    new-instance v6, Ljava/lang/Throwable;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wrong request data: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, v0

    move-object v3, v7

    move-object v4, p1

    .line 148
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->onRequestFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_0
    const-string v2, "callback"

    .line 155
    invoke-virtual {v6, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ljava/lang/String;

    .line 156
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const-string v4, "seqId"

    .line 157
    invoke-virtual {v3, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v8, "state"

    invoke-virtual {v3, v8, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "method"

    .line 159
    invoke-virtual {v3, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    invoke-virtual {v3, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "initSDKAndSetPlatfromConfig"

    .line 161
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 162
    invoke-direct {p0, v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->initSDKAndSetPlatfromConfig(Ljava/util/HashMap;)V

    goto/16 :goto_0

    :cond_1
    const-string v2, "authorize"

    .line 163
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v1, p0

    move-object v2, v0

    move-object v3, v7

    move-object v4, p1

    .line 164
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->authorize(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    return-void

    :cond_2
    const-string v2, "cancelAuthorize"

    .line 166
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 167
    invoke-direct {p0, v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->cancelAuthorize(Ljava/util/HashMap;)V

    goto :goto_0

    :cond_3
    const-string v2, "isAuthorizedValid"

    .line 168
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "data"

    const-string v8, "platform"

    if-eqz v2, :cond_4

    .line 169
    invoke-virtual {v6, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    invoke-direct {p0, v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->isAuthValid(Ljava/util/HashMap;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    const-string v2, "isClientValid"

    .line 171
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 172
    invoke-virtual {v6, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    invoke-direct {p0, v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->isClientValid(Ljava/util/HashMap;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_5
    const-string v2, "getUserInfo"

    .line 174
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    move-object v1, p0

    move-object v2, v0

    move-object v3, v7

    move-object v4, p1

    .line 175
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->getUserInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    return-void

    :cond_6
    const-string v2, "getAuthInfo"

    .line 177
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 178
    invoke-virtual {v6, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    invoke-direct {p0, v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->getAuthInfo(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    :goto_0
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 203
    iput v1, v0, Landroid/os/Message;->what:I

    .line 204
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "javascript:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->hashon:Lcom/mob/tools/utils/Hashon;

    invoke-virtual {p1, v3}, Lcom/mob/tools/utils/Hashon;->fromHashMap(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ");"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 205
    invoke-static {v0, p0}, Lcom/mob/tools/utils/UIHandler;->sendMessage(Landroid/os/Message;Landroid/os/Handler$Callback;)Z

    return-void

    :cond_7
    const-string v1, "shareContent"

    .line 180
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string v1, "oneKeyShareContent"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto/16 :goto_2

    :cond_8
    const-string v1, "showShareMenu"

    .line 183
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "showShareView"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_1

    :cond_9
    const-string v1, "getFriendList"

    .line 186
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    move-object v1, p0

    move-object v2, v0

    move-object v3, v7

    move-object v4, p1

    .line 187
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->getFriendList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    return-void

    :cond_a
    const-string v1, "addFriend"

    .line 189
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "follow friend"

    .line 190
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/net/ShareSDKUtils;->jsLog(Ljava/lang/String;)V

    move-object v1, p0

    move-object v2, v0

    move-object v3, v7

    move-object v4, p1

    .line 191
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->followFriend(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    return-void

    :cond_b
    const-string v1, "closeSSOWhenAuthorize"

    .line 193
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const-string p1, "disableSSO"

    .line 194
    invoke-virtual {v6, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->disableSSO:Z

    return-void

    .line 197
    :cond_c
    new-instance v6, Ljava/lang/Throwable;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown api type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    move-object v1, p0

    move-object v2, v0

    move-object v3, v7

    move-object v4, p1

    .line 198
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->onRequestFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_d
    :goto_1
    move-object v1, p0

    move-object v2, v0

    move-object v3, v7

    move-object v4, p1

    .line 184
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->onekeyShare(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)Ljava/lang/String;

    return-void

    :cond_e
    :goto_2
    move-object v1, p0

    move-object v2, v0

    move-object v3, v7

    move-object v4, p1

    .line 181
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->multishare(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    return-void

    :catchall_0
    move-exception v1

    move-object v6, v1

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, v0

    move-object v3, v7

    move-object v4, p1

    .line 152
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/net/ShareSDKUtils;->onRequestFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private multishare(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 437
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "platform"

    .line 438
    invoke-virtual {p5, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 439
    invoke-virtual {p5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 440
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const-string v0, "platforms"

    .line 441
    invoke-virtual {p5, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 442
    invoke-virtual {p5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    :goto_0
    const-string v1, "shareParams"

    .line 446
    invoke-virtual {p5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/util/HashMap;

    .line 447
    new-instance v1, Lcn/sharesdk/framework/Platform$ShareParams;

    invoke-direct {v1, p5}, Lcn/sharesdk/framework/Platform$ShareParams;-><init>(Ljava/util/HashMap;)V

    .line 448
    invoke-virtual {v1}, Lcn/sharesdk/framework/Platform$ShareParams;->getShareType()I

    move-result v2

    const-string v3, "type"

    .line 449
    invoke-virtual {p5, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 450
    invoke-virtual {p5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Integer;

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_1
    if-nez v2, :cond_2

    const/4 v2, 0x1

    .line 455
    :cond_2
    invoke-virtual {v1, v2}, Lcn/sharesdk/framework/Platform$ShareParams;->setShareType(I)V

    .line 456
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :goto_1
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 457
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object v0

    .line 458
    invoke-static {v0}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object v0

    if-nez v0, :cond_3

    .line 460
    new-instance p1, Ljava/lang/Throwable;

    const-string p2, "Platform object is null or is invalid"

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 463
    :cond_3
    new-instance v2, Lcom/yanhua/femv2/net/JSPlatformActionListener;

    invoke-direct {v2}, Lcom/yanhua/femv2/net/JSPlatformActionListener;-><init>()V

    .line 464
    invoke-virtual {v2, p0}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setCallback(Landroid/os/Handler$Callback;)V

    .line 465
    invoke-virtual {v2, p1}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setSeqId(Ljava/lang/String;)V

    .line 466
    invoke-virtual {v2, p3}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setJSCallback(Ljava/lang/String;)V

    .line 467
    invoke-virtual {v2, p4}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setOriCallback(Ljava/lang/String;)V

    .line 468
    invoke-virtual {v2, p2}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setApi(Ljava/lang/String;)V

    .line 469
    invoke-virtual {v0, v2}, Lcn/sharesdk/framework/Platform;->setPlatformActionListener(Lcn/sharesdk/framework/PlatformActionListener;)V

    .line 470
    iget-boolean v2, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->disableSSO:Z

    invoke-virtual {v0, v2}, Lcn/sharesdk/framework/Platform;->SSOSetting(Z)V

    .line 471
    invoke-virtual {v0, v1}, Lcn/sharesdk/framework/Platform;->share(Lcn/sharesdk/framework/Platform$ShareParams;)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method private onRequestFailed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .line 230
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "seqId"

    .line 231
    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x2

    .line 232
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "state"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "method"

    .line 233
    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "callback"

    .line 234
    invoke-virtual {v0, p1, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const/4 p2, 0x1

    .line 236
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const-string v1, "error_level"

    invoke-virtual {p1, v1, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p4, 0x0

    .line 237
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const-string v1, "error_code"

    invoke-virtual {p1, v1, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    invoke-virtual {p5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p4

    const-string v1, "error_msg"

    invoke-virtual {p1, v1, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    invoke-direct {p0, p5}, Lcom/yanhua/femv2/net/ShareSDKUtils;->throwableToMap(Ljava/lang/Throwable;)Ljava/util/HashMap;

    move-result-object p4

    const-string p5, "error_detail"

    invoke-virtual {p1, p5, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p4, "error"

    .line 240
    invoke-virtual {v0, p4, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    .line 243
    iput p2, p1, Landroid/os/Message;->what:I

    .line 244
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "javascript:"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->hashon:Lcom/mob/tools/utils/Hashon;

    invoke-virtual {p3, v0}, Lcom/mob/tools/utils/Hashon;->fromHashMap(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ");"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 245
    invoke-static {p1, p0}, Lcom/mob/tools/utils/UIHandler;->sendMessage(Landroid/os/Message;Landroid/os/Handler$Callback;)Z

    return-void
.end method

.method private onekeyShare(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "shareParams"

    .line 477
    invoke-virtual {p5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    if-eqz v0, :cond_c

    .line 479
    new-instance v1, Lcn/sharesdk/onekeyshare/OnekeyShare;

    invoke-direct {v1}, Lcn/sharesdk/onekeyshare/OnekeyShare;-><init>()V

    const-string v2, "title"

    .line 480
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 481
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setTitle(Ljava/lang/String;)V

    :cond_0
    const-string v2, "titleUrl"

    .line 483
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 484
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setTitleUrl(Ljava/lang/String;)V

    :cond_1
    const-string v2, "text"

    .line 486
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 487
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setText(Ljava/lang/String;)V

    :cond_2
    const-string v2, "imagePath"

    .line 489
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 490
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setImagePath(Ljava/lang/String;)V

    :cond_3
    const-string v2, "imageUrl"

    .line 492
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 493
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setImageUrl(Ljava/lang/String;)V

    :cond_4
    const-string v2, "imageArray"

    .line 495
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 497
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 498
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 499
    invoke-virtual {v1, v2}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setImageArray([Ljava/lang/String;)V

    :cond_5
    const-string v2, "comment"

    .line 501
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 502
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setComment(Ljava/lang/String;)V

    :cond_6
    const-string v2, "site"

    .line 504
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 505
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setSite(Ljava/lang/String;)V

    :cond_7
    const-string v2, "url"

    .line 507
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 508
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setUrl(Ljava/lang/String;)V

    :cond_8
    const-string v2, "siteUrl"

    .line 510
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 511
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setSiteUrl(Ljava/lang/String;)V

    :cond_9
    const-string v0, "platform"

    .line 514
    invoke-virtual {p5, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {p5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_a

    .line 515
    invoke-virtual {p5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Integer;

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    .line 516
    invoke-static {p5}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object p5

    .line 517
    invoke-virtual {v1, p5}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setPlatform(Ljava/lang/String;)V

    .line 520
    :cond_a
    new-instance p5, Lcom/yanhua/femv2/net/JSPlatformActionListener;

    invoke-direct {p5}, Lcom/yanhua/femv2/net/JSPlatformActionListener;-><init>()V

    .line 521
    invoke-virtual {p5, p0}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setCallback(Landroid/os/Handler$Callback;)V

    .line 522
    invoke-virtual {p5, p1}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setSeqId(Ljava/lang/String;)V

    .line 523
    invoke-virtual {p5, p3}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setJSCallback(Ljava/lang/String;)V

    .line 524
    invoke-virtual {p5, p4}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setOriCallback(Ljava/lang/String;)V

    .line 525
    invoke-virtual {p5, p2}, Lcom/yanhua/femv2/net/JSPlatformActionListener;->setApi(Ljava/lang/String;)V

    .line 526
    invoke-virtual {v1, p5}, Lcn/sharesdk/onekeyshare/OnekeyShare;->setCallback(Lcn/sharesdk/framework/PlatformActionListener;)V

    .line 528
    iget-boolean p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->disableSSO:Z

    if-eqz p1, :cond_b

    .line 529
    invoke-virtual {v1}, Lcn/sharesdk/onekeyshare/OnekeyShare;->disableSSOWhenAuthorize()V

    .line 531
    :cond_b
    iget-object p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->context:Landroid/content/Context;

    invoke-virtual {v1, p1}, Lcn/sharesdk/onekeyshare/OnekeyShare;->show(Landroid/content/Context;)V

    :cond_c
    const/4 p1, 0x0

    return-object p1
.end method

.method public static prepare(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/sdk/WebViewClient;)Lcom/yanhua/femv2/net/ShareSDKUtils;
    .locals 1

    .line 56
    new-instance v0, Lcom/yanhua/femv2/net/ShareSDKUtils;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/net/ShareSDKUtils;-><init>(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/sdk/WebViewClient;)V

    return-object v0
.end method

.method private throwableToMap(Ljava/lang/Throwable;)Ljava/util/HashMap;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 209
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 210
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "msg"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 212
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 213
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 214
    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "cls"

    invoke-virtual {v6, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "method"

    invoke-virtual {v6, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "file"

    invoke-virtual {v6, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v7, "line"

    invoke-virtual {v6, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const-string v2, "stack"

    .line 220
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 223
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/net/ShareSDKUtils;->throwableToMap(Ljava/lang/Throwable;)Ljava/util/HashMap;

    move-result-object p1

    const-string v1, "cause"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 118
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/net/ShareSDKUtils;->jsCallback([Ljava/lang/Object;)V

    goto :goto_0

    .line 120
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/net/ShareSDKUtils;->webview:Lcom/tencent/smtt/sdk/WebView;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/tencent/smtt/sdk/WebView;->loadUrl(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public jsCallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 105
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x2

    .line 106
    iput v1, v0, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    aput-object p3, v2, v1

    const/4 p1, 0x3

    aput-object p4, v2, p1

    .line 107
    iput-object v2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 108
    invoke-static {v0, p0}, Lcom/mob/tools/utils/UIHandler;->sendMessage(Landroid/os/Message;Landroid/os/Handler$Callback;)Z

    return-void
.end method

.method public jsLog(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string v0, "ShareSDK for JS"

    .line 114
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method onInit()V
    .locals 2

    const-string v0, "ShareSDKUtils ==="

    const-string v1, "initSDK"

    .line 76
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x1

    .line 79
    iput v1, v0, Landroid/os/Message;->what:I

    const-string v1, "javascript:$sharesdk.initSDK(1);"

    .line 80
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 81
    invoke-static {v0, p0}, Lcom/mob/tools/utils/UIHandler;->sendMessage(Landroid/os/Message;Landroid/os/Handler$Callback;)Z

    return-void
.end method
