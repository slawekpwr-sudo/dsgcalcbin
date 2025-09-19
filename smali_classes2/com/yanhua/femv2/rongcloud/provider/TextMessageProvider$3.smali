.class Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$3;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "TextMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->fast_translate(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Lio/rong/imlib/model/Message;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

.field final synthetic val$message:Lio/rong/imkit/model/UIMessage;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 259
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$3;->this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$3;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 3

    .line 269
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->access$600()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fast_translate error:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 2

    .line 262
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->access$600()Ljava/lang/String;

    move-result-object p1

    const-string v0, "fast_translate inser OK"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$3;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertFastTrans(II)J

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 259
    check-cast p1, Lio/rong/imlib/model/Message;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$3;->onSuccess(Lio/rong/imlib/model/Message;)V

    return-void
.end method
