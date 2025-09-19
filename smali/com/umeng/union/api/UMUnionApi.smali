.class public interface abstract Lcom/umeng/union/api/UMUnionApi;
.super Ljava/lang/Object;
.source "UMUnionApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/union/api/UMUnionApi$AdDisplay;,
        Lcom/umeng/union/api/UMUnionApi$SplashAdListener;,
        Lcom/umeng/union/api/UMUnionApi$AdEventListener;,
        Lcom/umeng/union/api/UMUnionApi$AdCloseListener;,
        Lcom/umeng/union/api/UMUnionApi$AdCallback;,
        Lcom/umeng/union/api/UMUnionApi$AdLoadListener;,
        Lcom/umeng/union/api/UMUnionApi$AdType;
    }
.end annotation


# virtual methods
.method public abstract getLoadApi()Lcom/umeng/union/api/UMUnionLoadApi;
.end method

.method public abstract loadFeedAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMNativeAD;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract loadFloatingBannerAd(Landroid/app/Activity;)V
.end method

.method public abstract loadFloatingBannerAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
.end method

.method public abstract loadFloatingIconAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
.end method

.method public abstract loadInterstitialAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
.end method

.method public abstract loadNativeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMNativeAD;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract loadNativeLargeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMNativeAD;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract loadNotificationAd()V
.end method

.method public abstract loadSplashAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMSplashAD;",
            ">;I)V"
        }
    .end annotation
.end method

.method public abstract setAdAutoLoadEnable(Z)V
.end method

.method public abstract setAdBlacklist(Ljava/util/List;)V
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
.end method

.method public abstract setAdCallback(Lcom/umeng/union/api/UMUnionApi$AdCallback;)V
.end method
