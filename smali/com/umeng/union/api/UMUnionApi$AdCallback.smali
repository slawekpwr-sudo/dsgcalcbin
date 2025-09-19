.class public abstract Lcom/umeng/union/api/UMUnionApi$AdCallback;
.super Ljava/lang/Object;
.source "UMUnionApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/api/UMUnionApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "AdCallback"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onClicked(Lcom/umeng/union/api/UMUnionApi$AdType;)V
.end method

.method public onFailure(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public abstract onShow(Lcom/umeng/union/api/UMUnionApi$AdType;)V
.end method
