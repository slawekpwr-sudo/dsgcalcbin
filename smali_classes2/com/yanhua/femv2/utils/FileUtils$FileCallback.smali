.class public interface abstract Lcom/yanhua/femv2/utils/FileUtils$FileCallback;
.super Ljava/lang/Object;
.source "FileUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/utils/FileUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "FileCallback"
.end annotation


# virtual methods
.method public abstract onCopyFailed()V
.end method

.method public abstract onCopyFinish()V
.end method

.method public abstract onCopyPercentage(II)V
.end method

.method public abstract onCopyStart(I)V
.end method
