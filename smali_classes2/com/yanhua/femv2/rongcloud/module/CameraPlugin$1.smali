.class Lcom/yanhua/femv2/rongcloud/module/CameraPlugin$1;
.super Lio/rong/imlib/RongIMClient$SendImageMessageCallback;
.source "CameraPlugin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin$1;->this$0:Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$SendImageMessageCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0

    const-string p1, "onAttached"

    .line 100
    invoke-static {p1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    const-string p1, "onError"

    .line 106
    invoke-static {p1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onProgress(Lio/rong/imlib/model/Message;I)V
    .locals 0

    const-string p1, "onProgress"

    .line 118
    invoke-static {p1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 0

    const-string p1, "onSuccess"

    .line 112
    invoke-static {p1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
