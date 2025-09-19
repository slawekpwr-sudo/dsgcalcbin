.class Lio/rong/imlib/NativeClient$8;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$BizAckListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->subscribeStatus(Ljava/util/List;Lio/rong/imlib/NativeClient$IResultCallbackEx;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$resultCallbackEx:Lio/rong/imlib/NativeClient$IResultCallbackEx;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/imlib/NativeClient$IResultCallbackEx;)V
    .locals 0

    .line 982
    iput-object p1, p0, Lio/rong/imlib/NativeClient$8;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$8;->val$resultCallbackEx:Lio/rong/imlib/NativeClient$IResultCallbackEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public operationComplete(II)V
    .locals 1

    if-nez p1, :cond_0

    .line 986
    iget-object v0, p0, Lio/rong/imlib/NativeClient$8;->val$resultCallbackEx:Lio/rong/imlib/NativeClient$IResultCallbackEx;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lio/rong/imlib/NativeClient$IResultCallbackEx;->onSuccess(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 988
    :cond_0
    iget-object p2, p0, Lio/rong/imlib/NativeClient$8;->val$resultCallbackEx:Lio/rong/imlib/NativeClient$IResultCallbackEx;

    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$IResultCallbackEx;->onError(I)V

    :goto_0
    return-void
.end method
