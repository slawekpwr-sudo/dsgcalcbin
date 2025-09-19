.class public Lcom/umeng/union/internal/z;
.super Ljava/lang/Object;
.source "UMUnionImpl.java"

# interfaces
.implements Lcom/umeng/union/api/UMUnionApi;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/union/internal/z$e;
    }
.end annotation


# instance fields
.field private final a:Lcom/umeng/union/api/UMUnionLoadApi;

.field private b:Lcom/umeng/union/api/UMUnionApi$AdCallback;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    invoke-static {}, Lcom/umeng/union/internal/v;->a()Lcom/umeng/union/api/UMUnionLoadApi;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/union/internal/z;->a:Lcom/umeng/union/api/UMUnionLoadApi;

    .line 4
    invoke-static {}, Lcom/umeng/union/internal/v0;->b()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/umeng/union/internal/z$a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/internal/z;-><init>()V

    return-void
.end method

.method public static a()Lcom/umeng/union/api/UMUnionApi;
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/z$e;->a()Lcom/umeng/union/internal/z;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public b()Lcom/umeng/union/api/UMUnionApi$AdCallback;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/z;->b:Lcom/umeng/union/api/UMUnionApi$AdCallback;

    return-object v0
.end method

.method public getLoadApi()Lcom/umeng/union/api/UMUnionLoadApi;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/z;->a:Lcom/umeng/union/api/UMUnionLoadApi;

    return-object v0
.end method

.method public loadFeedAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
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
    iget-object v0, p0, Lcom/umeng/union/internal/z;->a:Lcom/umeng/union/api/UMUnionLoadApi;

    invoke-interface {v0, p1}, Lcom/umeng/union/api/UMUnionLoadApi;->loadFeedAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public loadFloatingBannerAd(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, p1, v0}, Lcom/umeng/union/internal/z;->loadFloatingBannerAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V

    return-void
.end method

.method public loadFloatingBannerAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/z;->a:Lcom/umeng/union/api/UMUnionLoadApi;

    new-instance v1, Lcom/umeng/union/internal/z$b;

    invoke-direct {v1, p0, p2}, Lcom/umeng/union/internal/z$b;-><init>(Lcom/umeng/union/internal/z;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V

    invoke-interface {v0, p1, v1}, Lcom/umeng/union/api/UMUnionLoadApi;->loadFloatingBannerAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public loadFloatingIconAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/z;->a:Lcom/umeng/union/api/UMUnionLoadApi;

    new-instance v1, Lcom/umeng/union/internal/z$d;

    invoke-direct {v1, p0, p2}, Lcom/umeng/union/internal/z$d;-><init>(Lcom/umeng/union/internal/z;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V

    invoke-interface {v0, p1, v1}, Lcom/umeng/union/api/UMUnionLoadApi;->loadFloatingIconAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public loadInterstitialAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/z;->a:Lcom/umeng/union/api/UMUnionLoadApi;

    new-instance v1, Lcom/umeng/union/internal/z$c;

    invoke-direct {v1, p0, p2}, Lcom/umeng/union/internal/z$c;-><init>(Lcom/umeng/union/internal/z;Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V

    invoke-interface {v0, p1, v1}, Lcom/umeng/union/api/UMUnionLoadApi;->loadInterstitialAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public loadNativeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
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
    iget-object v0, p0, Lcom/umeng/union/internal/z;->a:Lcom/umeng/union/api/UMUnionLoadApi;

    invoke-interface {v0, p1}, Lcom/umeng/union/api/UMUnionLoadApi;->loadNativeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public loadNativeLargeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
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
    iget-object v0, p0, Lcom/umeng/union/internal/z;->a:Lcom/umeng/union/api/UMUnionLoadApi;

    invoke-interface {v0, p1}, Lcom/umeng/union/api/UMUnionLoadApi;->loadNativeLargeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public loadNotificationAd()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/z;->a:Lcom/umeng/union/api/UMUnionLoadApi;

    new-instance v1, Lcom/umeng/union/internal/z$a;

    invoke-direct {v1, p0}, Lcom/umeng/union/internal/z$a;-><init>(Lcom/umeng/union/internal/z;)V

    invoke-interface {v0, v1}, Lcom/umeng/union/api/UMUnionLoadApi;->loadNotificationAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method

.method public loadSplashAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;I)V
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
    iget-object v0, p0, Lcom/umeng/union/internal/z;->a:Lcom/umeng/union/api/UMUnionLoadApi;

    invoke-interface {v0, p1, p2}, Lcom/umeng/union/api/UMUnionLoadApi;->loadSplashAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;I)V

    return-void
.end method

.method public setAdAutoLoadEnable(Z)V
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/r0;->a(Z)V

    return-void
.end method

.method public setAdBlacklist(Ljava/util/List;)V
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
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/r0;->a(Ljava/util/List;)V

    return-void
.end method

.method public setAdCallback(Lcom/umeng/union/api/UMUnionApi$AdCallback;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/z;->b:Lcom/umeng/union/api/UMUnionApi$AdCallback;

    return-void
.end method
