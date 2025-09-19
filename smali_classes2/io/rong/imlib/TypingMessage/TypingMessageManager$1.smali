.class Lio/rong/imlib/TypingMessage/TypingMessageManager$1;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "TypingMessageManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/TypingMessage/TypingMessageManager;->sendTypingMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V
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
.field final synthetic this$0:Lio/rong/imlib/TypingMessage/TypingMessageManager;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/TypingMessage/TypingMessageManager;Ljava/lang/String;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lio/rong/imlib/TypingMessage/TypingMessageManager$1;->this$0:Lio/rong/imlib/TypingMessage/TypingMessageManager;

    iput-object p2, p0, Lio/rong/imlib/TypingMessage/TypingMessageManager$1;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 3

    .line 126
    iget-object p1, p0, Lio/rong/imlib/TypingMessage/TypingMessageManager$1;->this$0:Lio/rong/imlib/TypingMessage/TypingMessageManager;

    invoke-static {p1}, Lio/rong/imlib/TypingMessage/TypingMessageManager;->access$300(Lio/rong/imlib/TypingMessage/TypingMessageManager;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lio/rong/imlib/TypingMessage/TypingMessageManager$1$1;

    invoke-direct {v0, p0}, Lio/rong/imlib/TypingMessage/TypingMessageManager$1$1;-><init>(Lio/rong/imlib/TypingMessage/TypingMessageManager$1;)V

    .line 131
    invoke-static {}, Lio/rong/imlib/TypingMessage/TypingMessageManager;->access$200()I

    move-result v1

    int-to-long v1, v1

    .line 126
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 122
    check-cast p1, Lio/rong/imlib/model/Message;

    invoke-virtual {p0, p1}, Lio/rong/imlib/TypingMessage/TypingMessageManager$1;->onSuccess(Lio/rong/imlib/model/Message;)V

    return-void
.end method
