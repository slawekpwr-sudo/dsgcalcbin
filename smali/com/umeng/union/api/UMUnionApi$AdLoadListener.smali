.class public interface abstract Lcom/umeng/union/api/UMUnionApi$AdLoadListener;
.super Ljava/lang/Object;
.source "UMUnionApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/api/UMUnionApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AdLoadListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/umeng/union/api/UMUnionApi$AdDisplay;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onFailure(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V
.end method

.method public abstract onSuccess(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdDisplay;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/union/api/UMUnionApi$AdType;",
            "TT;)V"
        }
    .end annotation
.end method
