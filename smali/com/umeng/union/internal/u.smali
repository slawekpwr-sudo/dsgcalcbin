.class public abstract Lcom/umeng/union/internal/u;
.super Lcom/umeng/union/api/UMUnionApi$AdDisplay;
.source "UMAdDisplay.java"


# instance fields
.field private mCloseListener:Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

.field private mEventListener:Lcom/umeng/union/api/UMUnionApi$AdEventListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/api/UMUnionApi$AdDisplay;-><init>()V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-object v0, p0, Lcom/umeng/union/internal/u;->mCloseListener:Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    .line 2
    iput-object v0, p0, Lcom/umeng/union/internal/u;->mEventListener:Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    return-void
.end method

.method public getAdEventListener()Lcom/umeng/union/api/UMUnionApi$AdEventListener;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/umeng/union/api/UMUnionApi$AdEventListener;",
            ">()TT;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/u;->mEventListener:Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    return-object v0
.end method

.method public getCloseListener()Lcom/umeng/union/api/UMUnionApi$AdCloseListener;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/u;->mCloseListener:Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    return-object v0
.end method

.method public setAdCloseListener(Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/u;->mCloseListener:Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    return-void
.end method

.method public setAdEventListener(Lcom/umeng/union/api/UMUnionApi$AdEventListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/umeng/union/api/UMUnionApi$AdEventListener;",
            ">(TT;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/u;->mEventListener:Lcom/umeng/union/api/UMUnionApi$AdEventListener;

    return-void
.end method

.method public show()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0}, Lcom/umeng/union/internal/u;->show(Landroid/app/Activity;)V

    return-void
.end method

.method public show(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
