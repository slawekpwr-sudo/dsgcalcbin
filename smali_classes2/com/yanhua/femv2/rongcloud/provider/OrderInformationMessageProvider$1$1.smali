.class Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "OrderInformationMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/util/List<",
        "Lio/rong/imlib/model/Message;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1;->this$1:Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 99
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1;->onSuccess(Ljava/util/List;)V

    return-void
.end method

.method public onSuccess(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;)V"
        }
    .end annotation

    .line 102
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 104
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/Message;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result p1

    aput p1, v0, v1

    .line 105
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1$1;)V

    invoke-virtual {p1, v0, v1}, Lio/rong/imkit/RongIM;->deleteMessages([ILio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_0
    return-void
.end method
