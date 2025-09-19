.class Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin$1;
.super Lio/rong/imlib/RongIMClient$SendImageMessageCallback;
.source "CustomImagePlugin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin$1;->this$0:Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$SendImageMessageCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onProgress(Lio/rong/imlib/model/Message;I)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method
