.class public abstract Lcom/umeng/union/api/UMUnionApi$AdDisplay;
.super Ljava/lang/Object;
.source "UMUnionApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/api/UMUnionApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "AdDisplay"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract destroy()V
.end method

.method public abstract getPrice()I
.end method

.method public abstract setAdCloseListener(Lcom/umeng/union/api/UMUnionApi$AdCloseListener;)V
.end method

.method public abstract setAdEventListener(Lcom/umeng/union/api/UMUnionApi$AdEventListener;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/umeng/union/api/UMUnionApi$AdEventListener;",
            ">(TT;)V"
        }
    .end annotation
.end method

.method public abstract show()V
.end method

.method public abstract show(Landroid/app/Activity;)V
.end method
