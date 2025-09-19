.class Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$2;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "TextMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->deleteMsg(Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

.field final synthetic val$message:Lio/rong/imkit/model/UIMessage;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 215
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$2;->this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$2;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/Boolean;)V
    .locals 3

    .line 218
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [I

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$2;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->deleteFastTrans([I)I

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 215
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$2;->onSuccess(Ljava/lang/Boolean;)V

    return-void
.end method
