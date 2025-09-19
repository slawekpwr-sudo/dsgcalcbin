.class public interface abstract Lcom/umeng/union/api/UMUnionLoadApi;
.super Ljava/lang/Object;
.source "UMUnionLoadApi.java"


# virtual methods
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

.method public abstract loadFloatingBannerAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract loadFloatingIconAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract loadInterstitialAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
            ">;)V"
        }
    .end annotation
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

.method public abstract loadNotificationAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
            ">;)V"
        }
    .end annotation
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
