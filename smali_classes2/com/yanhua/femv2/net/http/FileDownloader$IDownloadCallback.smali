.class public interface abstract Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;
.super Ljava/lang/Object;
.source "FileDownloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/net/http/FileDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IDownloadCallback"
.end annotation


# virtual methods
.method public abstract error(Ljava/lang/String;)V
.end method

.method public abstract success(Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation
.end method
