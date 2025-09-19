.class public Lcom/umeng/union/UMUnionSdk;
.super Ljava/lang/Object;
.source "UMUnionSdk.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getApi()Lcom/umeng/union/api/UMUnionLoadApi;
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0}, Lcom/umeng/union/api/UMUnionApi;->getLoadApi()Lcom/umeng/union/api/UMUnionLoadApi;

    move-result-object v0

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/umeng/union/internal/y;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static loadFeedAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMNativeAD;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/umeng/union/api/UMUnionApi;->loadFeedAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public static loadFloatingBannerAd(Landroid/app/Activity;)V
    .locals 2

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Lcom/umeng/union/api/UMUnionApi;->loadFloatingBannerAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V

    return-void
.end method

.method public static loadFloatingBannerAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
    .locals 1

    .line 2
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/umeng/union/api/UMUnionApi;->loadFloatingBannerAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V

    return-void
.end method

.method public static loadFloatingIconAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/umeng/union/api/UMUnionApi;->loadFloatingIconAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V

    return-void
.end method

.method public static loadInterstitialAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/umeng/union/api/UMUnionApi;->loadInterstitialAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V

    return-void
.end method

.method public static loadNativeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMNativeAD;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/umeng/union/api/UMUnionApi;->loadNativeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public static loadNativeLargeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMNativeAD;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/umeng/union/api/UMUnionApi;->loadNativeLargeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public static loadNotificationAd()V
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0}, Lcom/umeng/union/api/UMUnionApi;->loadNotificationAd()V

    return-void
.end method

.method public static loadSplashAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMSplashAD;",
            ">;I)V"
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/umeng/union/api/UMUnionApi;->loadSplashAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;I)V

    return-void
.end method

.method public static setAdAutoLoadEnable(Z)V
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/umeng/union/api/UMUnionApi;->setAdAutoLoadEnable(Z)V

    return-void
.end method

.method public static setAdBlacklist(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;>;)V"
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/umeng/union/api/UMUnionApi;->setAdBlacklist(Ljava/util/List;)V

    return-void
.end method

.method public static setAdCallback(Lcom/umeng/union/api/UMUnionApi$AdCallback;)V
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/umeng/union/api/UMUnionApi;->setAdCallback(Lcom/umeng/union/api/UMUnionApi$AdCallback;)V

    return-void
.end method

.method public static setResourcePackage(Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/umeng/union/internal/r0;->a(Ljava/lang/String;)V

    return-void
.end method
