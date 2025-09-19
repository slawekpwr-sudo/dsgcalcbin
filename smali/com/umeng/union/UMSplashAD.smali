.class public abstract Lcom/umeng/union/UMSplashAD;
.super Lcom/umeng/union/internal/u;
.source "UMSplashAD.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/internal/u;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract disableCountdown()V
.end method

.method public abstract disableShake()V
.end method

.method public bridge synthetic getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/umeng/union/UMSplashAD;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$SplashAdListener;

    move-result-object v0

    return-object v0
.end method

.method public getAdEventListener()Lcom/umeng/union/api/UMUnionApi$SplashAdListener;
    .locals 1

    .line 2
    invoke-super {p0}, Lcom/umeng/union/internal/u;->getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    move-result-object v0

    check-cast v0, Lcom/umeng/union/api/UMUnionApi$SplashAdListener;

    return-object v0
.end method

.method public setAdCloseListener(Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public setAdEventListener(Lcom/umeng/union/api/UMUnionApi$AdEventListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/umeng/union/api/UMUnionApi$AdEventListener;",
            ">(TT;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "pls call setAdEventListener(UMUnionApi.SplashAdListener listener)"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setAdEventListener(Lcom/umeng/union/api/UMUnionApi$SplashAdListener;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Lcom/umeng/union/internal/u;->setAdEventListener(Lcom/umeng/union/api/UMUnionApi$AdEventListener;)V

    return-void
.end method

.method public final show()V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "pls call show(ViewGroup container)"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final show(Landroid/app/Activity;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "pls call show(ViewGroup container)"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract show(Landroid/view/ViewGroup;)V
.end method
