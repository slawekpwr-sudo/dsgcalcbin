.class public abstract Lio/rong/imlib/RongIMClient$DownloadMediaCallback;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongIMClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "DownloadMediaCallback"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7999
    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onProgress(I)V
.end method

.method onProgressCallback(I)V
    .locals 2

    .line 8009
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$1200()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/rong/imlib/RongIMClient$DownloadMediaCallback$1;

    invoke-direct {v1, p0, p1}, Lio/rong/imlib/RongIMClient$DownloadMediaCallback$1;-><init>(Lio/rong/imlib/RongIMClient$DownloadMediaCallback;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
