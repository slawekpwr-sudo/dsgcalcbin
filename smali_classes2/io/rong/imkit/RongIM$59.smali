.class Lio/rong/imkit/RongIM$59;
.super Ljava/lang/Object;
.source "RongIM.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongIM;->sendMediaMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/RongIM;

.field final synthetic val$callback:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;


# direct methods
.method constructor <init>(Lio/rong/imkit/RongIM;Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;)V
    .locals 0

    .line 4409
    iput-object p1, p0, Lio/rong/imkit/RongIM$59;->this$0:Lio/rong/imkit/RongIM;

    iput-object p2, p0, Lio/rong/imkit/RongIM$59;->val$callback:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;Lio/rong/imlib/IRongCallback$MediaMessageUploader;)V
    .locals 2

    .line 4412
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lio/rong/imlib/MessageTag;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/MessageTag;

    if-eqz v0, :cond_0

    .line 4413
    invoke-interface {v0}, Lio/rong/imlib/MessageTag;->flag()I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    .line 4414
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 4416
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/RongIM$59;->val$callback:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    if-eqz v0, :cond_1

    .line 4417
    invoke-interface {v0, p1, p2}, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;->onAttached(Lio/rong/imlib/model/Message;Lio/rong/imlib/IRongCallback$MediaMessageUploader;)V

    :cond_1
    return-void
.end method

.method public onCanceled(Lio/rong/imlib/model/Message;)V
    .locals 2

    .line 4451
    iget-object v0, p0, Lio/rong/imkit/RongIM$59;->this$0:Lio/rong/imkit/RongIM;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lio/rong/imkit/RongIM;->access$400(Lio/rong/imkit/RongIM;Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 4452
    iget-object v0, p0, Lio/rong/imkit/RongIM$59;->val$callback:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    if-eqz v0, :cond_0

    .line 4453
    invoke-interface {v0, p1}, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;->onCanceled(Lio/rong/imlib/model/Message;)V

    :cond_0
    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 1

    .line 4443
    iget-object v0, p0, Lio/rong/imkit/RongIM$59;->this$0:Lio/rong/imkit/RongIM;

    invoke-static {v0, p1, p2}, Lio/rong/imkit/RongIM;->access$400(Lio/rong/imkit/RongIM;Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 4444
    iget-object v0, p0, Lio/rong/imkit/RongIM$59;->val$callback:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    if-eqz v0, :cond_0

    .line 4445
    invoke-interface {v0, p1, p2}, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;->onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void
.end method

.method public onProgress(Lio/rong/imlib/model/Message;I)V
    .locals 2

    .line 4423
    new-instance v0, Lio/rong/imlib/RongIMClient$ResultCallback$Result;

    invoke-direct {v0}, Lio/rong/imlib/RongIMClient$ResultCallback$Result;-><init>()V

    .line 4424
    new-instance v1, Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;

    invoke-direct {v1}, Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;-><init>()V

    iput-object v1, v0, Lio/rong/imlib/RongIMClient$ResultCallback$Result;->t:Ljava/lang/Object;

    .line 4425
    iget-object v1, v0, Lio/rong/imlib/RongIMClient$ResultCallback$Result;->t:Ljava/lang/Object;

    check-cast v1, Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;

    invoke-virtual {v1, p1}, Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;->setMessage(Lio/rong/imlib/model/Message;)V

    .line 4426
    iget-object v1, v0, Lio/rong/imlib/RongIMClient$ResultCallback$Result;->t:Ljava/lang/Object;

    check-cast v1, Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;

    invoke-virtual {v1, p2}, Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;->setProgress(I)V

    .line 4427
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v1

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$ResultCallback$Result;->t:Ljava/lang/Object;

    invoke-virtual {v1, v0}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 4428
    iget-object v0, p0, Lio/rong/imkit/RongIM$59;->val$callback:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    if-eqz v0, :cond_0

    .line 4429
    invoke-interface {v0, p1, p2}, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;->onProgress(Lio/rong/imlib/model/Message;I)V

    :cond_0
    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 2

    .line 4435
    iget-object v0, p0, Lio/rong/imkit/RongIM$59;->this$0:Lio/rong/imkit/RongIM;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lio/rong/imkit/RongIM;->access$400(Lio/rong/imkit/RongIM;Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 4436
    iget-object v0, p0, Lio/rong/imkit/RongIM$59;->val$callback:Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;

    if-eqz v0, :cond_0

    .line 4437
    invoke-interface {v0, p1}, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallbackWithUploader;->onSuccess(Lio/rong/imlib/model/Message;)V

    :cond_0
    return-void
.end method
