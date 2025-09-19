.class Lio/rong/imlib/NativeClient$44;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$PublishAckListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->joinExistChatRoom(Ljava/lang/String;ILio/rong/imlib/NativeClient$OperationCallback;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$callback:Lio/rong/imlib/NativeClient$OperationCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/imlib/NativeClient$OperationCallback;)V
    .locals 0

    .line 2931
    iput-object p1, p0, Lio/rong/imlib/NativeClient$44;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$44;->val$callback:Lio/rong/imlib/NativeClient$OperationCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public operationComplete(ILjava/lang/String;J)V
    .locals 0

    if-nez p1, :cond_0

    .line 2935
    iget-object p1, p0, Lio/rong/imlib/NativeClient$44;->val$callback:Lio/rong/imlib/NativeClient$OperationCallback;

    if-eqz p1, :cond_1

    .line 2936
    invoke-interface {p1}, Lio/rong/imlib/NativeClient$OperationCallback;->onSuccess()V

    goto :goto_0

    .line 2938
    :cond_0
    iget-object p2, p0, Lio/rong/imlib/NativeClient$44;->val$callback:Lio/rong/imlib/NativeClient$OperationCallback;

    if-eqz p2, :cond_1

    .line 2939
    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$OperationCallback;->onError(I)V

    :cond_1
    :goto_0
    return-void
.end method
