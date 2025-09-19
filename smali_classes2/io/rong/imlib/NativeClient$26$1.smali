.class Lio/rong/imlib/NativeClient$26$1;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$PublishAckListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient$26;->onSuccess(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/NativeClient$26;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient$26;)V
    .locals 0

    .line 1997
    iput-object p1, p0, Lio/rong/imlib/NativeClient$26$1;->this$1:Lio/rong/imlib/NativeClient$26;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public operationComplete(ILjava/lang/String;J)V
    .locals 2

    .line 2000
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMediaMessage code = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imlib/NativeClient$26$1;->this$1:Lio/rong/imlib/NativeClient$26;

    iget-object v1, v1, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", uid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_0

    .line 2002
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26$1;->this$1:Lio/rong/imlib/NativeClient$26;

    iget-object p1, p1, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    sget-object v0, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 2003
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26$1;->this$1:Lio/rong/imlib/NativeClient$26;

    iget-object p1, p1, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p1, p3, p4}, Lio/rong/imlib/model/Message;->setSentTime(J)V

    .line 2004
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26$1;->this$1:Lio/rong/imlib/NativeClient$26;

    iget-object p1, p1, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Message;->setUId(Ljava/lang/String;)V

    .line 2005
    iget-object p1, p0, Lio/rong/imlib/NativeClient$26$1;->this$1:Lio/rong/imlib/NativeClient$26;

    iget-object p1, p1, Lio/rong/imlib/NativeClient$26;->val$mediaMessageCallback:Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;

    iget-object p2, p0, Lio/rong/imlib/NativeClient$26$1;->this$1:Lio/rong/imlib/NativeClient$26;

    iget-object p2, p2, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-interface {p1, p2}, Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;->onSuccess(Ljava/lang/Object;)V

    goto :goto_0

    .line 2007
    :cond_0
    iget-object p2, p0, Lio/rong/imlib/NativeClient$26$1;->this$1:Lio/rong/imlib/NativeClient$26;

    iget-object p2, p2, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    sget-object p3, Lio/rong/imlib/model/Message$SentStatus;->FAILED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {p2, p3}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 2008
    iget-object p2, p0, Lio/rong/imlib/NativeClient$26$1;->this$1:Lio/rong/imlib/NativeClient$26;

    iget-object p2, p2, Lio/rong/imlib/NativeClient$26;->val$mediaMessageCallback:Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;

    iget-object p3, p0, Lio/rong/imlib/NativeClient$26$1;->this$1:Lio/rong/imlib/NativeClient$26;

    iget-object p3, p3, Lio/rong/imlib/NativeClient$26;->val$message:Lio/rong/imlib/model/Message;

    invoke-interface {p2, p3, p1}, Lio/rong/imlib/NativeClient$ISendMediaMessageCallback;->onError(Ljava/lang/Object;I)V

    :goto_0
    return-void
.end method
