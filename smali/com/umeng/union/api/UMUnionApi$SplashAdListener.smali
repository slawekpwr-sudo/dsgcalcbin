.class public abstract Lcom/umeng/union/api/UMUnionApi$SplashAdListener;
.super Lcom/umeng/union/api/UMUnionApi$AdEventListener;
.source "UMUnionApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/api/UMUnionApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "SplashAdListener"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/api/UMUnionApi$AdEventListener;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onDismissed()V
.end method
