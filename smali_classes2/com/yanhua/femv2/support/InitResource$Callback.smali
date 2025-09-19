.class public interface abstract Lcom/yanhua/femv2/support/InitResource$Callback;
.super Ljava/lang/Object;
.source "InitResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/support/InitResource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract error(Ljava/lang/String;)V
.end method

.method public abstract finished()V
.end method

.method public abstract progress(JIIILjava/lang/String;)V
.end method

.method public abstract startDownload(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract startUnzip(Ljava/lang/String;Ljava/lang/String;)V
.end method
