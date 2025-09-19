.class Lio/rong/imlib/NativeClient$ConnectHandler$1;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$ConnectResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient$ConnectHandler;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/rong/imlib/NativeClient$ConnectResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient$ConnectHandler;

.field final synthetic val$times:I


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient$ConnectHandler;I)V
    .locals 0

    .line 124
    iput-object p1, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->this$0:Lio/rong/imlib/NativeClient$ConnectHandler;

    iput p2, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->val$times:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 3

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[connect] tryConnect::onError code = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", times = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->val$times:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", connectionEntries.length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->this$0:Lio/rong/imlib/NativeClient$ConnectHandler;

    invoke-static {v1}, Lio/rong/imlib/NativeClient$ConnectHandler;->access$100(Lio/rong/imlib/NativeClient$ConnectHandler;)[Lio/rong/imlib/NativeObject$ConnectionEntry;

    move-result-object v1

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iget-object v0, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->this$0:Lio/rong/imlib/NativeClient$ConnectHandler;

    invoke-static {v0}, Lio/rong/imlib/NativeClient$ConnectHandler;->access$200(Lio/rong/imlib/NativeClient$ConnectHandler;)Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->val$times:I

    iget-object v1, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->this$0:Lio/rong/imlib/NativeClient$ConnectHandler;

    invoke-static {v1}, Lio/rong/imlib/NativeClient$ConnectHandler;->access$100(Lio/rong/imlib/NativeClient$ConnectHandler;)[Lio/rong/imlib/NativeObject$ConnectionEntry;

    move-result-object v1

    array-length v1, v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    iget-object p1, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->this$0:Lio/rong/imlib/NativeClient$ConnectHandler;

    iget v0, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->val$times:I

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imlib/NativeClient$ConnectHandler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_1

    .line 137
    :cond_1
    :goto_0
    iget-object v0, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->this$0:Lio/rong/imlib/NativeClient$ConnectHandler;

    invoke-static {v0}, Lio/rong/imlib/NativeClient$ConnectHandler;->access$000(Lio/rong/imlib/NativeClient$ConnectHandler;)Lio/rong/imlib/NativeClient$IResultCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IResultCallback;->onError(I)V

    :goto_1
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 124
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lio/rong/imlib/NativeClient$ConnectHandler$1;->onSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 2

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[connect] tryConnect::onSuccess userId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iget-object v0, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->this$0:Lio/rong/imlib/NativeClient$ConnectHandler;

    invoke-static {v0}, Lio/rong/imlib/NativeClient$ConnectHandler;->access$000(Lio/rong/imlib/NativeClient$ConnectHandler;)Lio/rong/imlib/NativeClient$IResultCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IResultCallback;->onSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method public onTerminal(I)V
    .locals 2

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[connect] tryConnect::onTerminal code = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", times = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->val$times:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", connectionEntires.length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->this$0:Lio/rong/imlib/NativeClient$ConnectHandler;

    invoke-static {v1}, Lio/rong/imlib/NativeClient$ConnectHandler;->access$100(Lio/rong/imlib/NativeClient$ConnectHandler;)[Lio/rong/imlib/NativeObject$ConnectionEntry;

    move-result-object v1

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    iget-object v0, p0, Lio/rong/imlib/NativeClient$ConnectHandler$1;->this$0:Lio/rong/imlib/NativeClient$ConnectHandler;

    invoke-static {v0}, Lio/rong/imlib/NativeClient$ConnectHandler;->access$000(Lio/rong/imlib/NativeClient$ConnectHandler;)Lio/rong/imlib/NativeClient$IResultCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IResultCallback;->onError(I)V

    return-void
.end method
