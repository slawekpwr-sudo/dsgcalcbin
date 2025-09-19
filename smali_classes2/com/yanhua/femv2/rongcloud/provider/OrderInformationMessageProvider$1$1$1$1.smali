.class Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1$1$1;
.super Ljava/lang/Object;
.source "OrderInformationMessageProvider.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1$1;->onSuccess(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1$1;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1$1$1;->this$3:Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method
