.class public Lcom/umeng/union/internal/v;
.super Ljava/lang/Object;
.source "UMAdLoadImpl.java"

# interfaces
.implements Lcom/umeng/union/api/UMUnionLoadApi;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/union/internal/v$b;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/umeng/union/internal/v$a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/internal/v;-><init>()V

    return-void
.end method

.method public static a()Lcom/umeng/union/api/UMUnionLoadApi;
    .locals 1

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/v$b;->a()Lcom/umeng/union/internal/v;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "listener == null! skipped."

    aput-object v1, p1, v0

    const-string v0, "Load"

    .line 2
    invoke-static {v0, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 5
    :cond_0
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->UNDEFINE:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0, p1}, Lcom/umeng/union/internal/x;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)Lcom/umeng/union/internal/w;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 7
    invoke-virtual {p1}, Lcom/umeng/union/internal/w;->b()V

    :cond_1
    return-void
.end method

.method public loadFeedAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMNativeAD;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "listener == null! skipped."

    aput-object v1, p1, v0

    const-string v0, "Load"

    .line 1
    invoke-static {v0, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 4
    :cond_0
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->FEED:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0, p1}, Lcom/umeng/union/internal/x;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)Lcom/umeng/union/internal/w;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 6
    invoke-virtual {p1}, Lcom/umeng/union/internal/w;->b()V

    :cond_1
    return-void
.end method

.method public loadFloatingBannerAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    const-string v0, "listener == null! skipped."

    aput-object v0, p1, p2

    const-string p2, "Load"

    .line 1
    invoke-static {p2, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 4
    :cond_0
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0, p2}, Lcom/umeng/union/internal/x;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)Lcom/umeng/union/internal/w;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 6
    invoke-virtual {p2, p1}, Lcom/umeng/union/internal/w;->a(Landroid/app/Activity;)V

    .line 7
    invoke-virtual {p2}, Lcom/umeng/union/internal/w;->b()V

    :cond_1
    return-void
.end method

.method public loadFloatingIconAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    const-string v0, "listener == null! skipped."

    aput-object v0, p1, p2

    const-string p2, "Load"

    .line 1
    invoke-static {p2, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 4
    :cond_0
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->FLOATING_ICON:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0, p2}, Lcom/umeng/union/internal/x;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)Lcom/umeng/union/internal/w;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 6
    invoke-virtual {p2, p1}, Lcom/umeng/union/internal/w;->a(Landroid/app/Activity;)V

    .line 7
    invoke-virtual {p2}, Lcom/umeng/union/internal/w;->b()V

    :cond_1
    return-void
.end method

.method public loadInterstitialAd(Landroid/app/Activity;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    const-string v0, "listener == null! skipped."

    aput-object v0, p1, p2

    const-string p2, "Load"

    .line 1
    invoke-static {p2, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 4
    :cond_0
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->INTERSTITIAL:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0, p2}, Lcom/umeng/union/internal/x;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)Lcom/umeng/union/internal/w;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 6
    invoke-virtual {p2, p1}, Lcom/umeng/union/internal/w;->a(Landroid/app/Activity;)V

    .line 7
    invoke-virtual {p2}, Lcom/umeng/union/internal/w;->b()V

    :cond_1
    return-void
.end method

.method public loadNativeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMNativeAD;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "listener == null! skipped."

    aput-object v1, p1, v0

    const-string v0, "Load"

    .line 1
    invoke-static {v0, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 4
    :cond_0
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->NATIVE_BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0, p1}, Lcom/umeng/union/internal/x;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)Lcom/umeng/union/internal/w;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 6
    invoke-virtual {p1}, Lcom/umeng/union/internal/w;->b()V

    :cond_1
    return-void
.end method

.method public loadNativeLargeBannerAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/UMNativeAD;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "listener == null! skipped."

    aput-object v1, p1, v0

    const-string v0, "Load"

    .line 1
    invoke-static {v0, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 4
    :cond_0
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->NATIVE_LARGE_BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0, p1}, Lcom/umeng/union/internal/x;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)Lcom/umeng/union/internal/w;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 6
    invoke-virtual {p1}, Lcom/umeng/union/internal/w;->b()V

    :cond_1
    return-void
.end method

.method public loadNotificationAd(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener<",
            "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "listener == null! skipped."

    aput-object v1, p1, v0

    const-string v0, "Load"

    .line 1
    invoke-static {v0, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 4
    :cond_0
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->NOTIFICATION:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0, p1}, Lcom/umeng/union/internal/x;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)Lcom/umeng/union/internal/w;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 6
    invoke-virtual {p1}, Lcom/umeng/union/internal/w;->b()V

    :cond_1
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

    if-nez p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    const-string v0, "listener == null! skipped."

    aput-object v0, p1, p2

    const-string p2, "Load"

    .line 1
    invoke-static {p2, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 4
    :cond_0
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->SPLASH:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0, p1}, Lcom/umeng/union/internal/x;->a(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)Lcom/umeng/union/internal/w;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 6
    invoke-virtual {p1, p2}, Lcom/umeng/union/internal/w;->a(I)V

    .line 7
    invoke-virtual {p1}, Lcom/umeng/union/internal/w;->b()V

    :cond_1
    return-void
.end method
