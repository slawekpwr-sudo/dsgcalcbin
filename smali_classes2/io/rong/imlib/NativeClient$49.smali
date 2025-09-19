.class Lio/rong/imlib/NativeClient$49;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$BizAckListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->getBlacklistStatus(Ljava/lang/String;Lio/rong/imlib/NativeClient$IResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$callback:Lio/rong/imlib/NativeClient$IResultCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/imlib/NativeClient$IResultCallback;)V
    .locals 0

    .line 3137
    iput-object p1, p0, Lio/rong/imlib/NativeClient$49;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$49;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public operationComplete(II)V
    .locals 0

    if-nez p1, :cond_1

    if-nez p2, :cond_0

    .line 3147
    iget-object p1, p0, Lio/rong/imlib/NativeClient$49;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    sget-object p2, Lio/rong/imlib/NativeClient$BlacklistStatus;->EXIT_BLACK_LIST:Lio/rong/imlib/NativeClient$BlacklistStatus;

    invoke-interface {p1, p2}, Lio/rong/imlib/NativeClient$IResultCallback;->onSuccess(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x65

    if-ne p2, p1, :cond_2

    .line 3149
    iget-object p1, p0, Lio/rong/imlib/NativeClient$49;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    sget-object p2, Lio/rong/imlib/NativeClient$BlacklistStatus;->NOT_EXIT_BLACK_LIST:Lio/rong/imlib/NativeClient$BlacklistStatus;

    invoke-interface {p1, p2}, Lio/rong/imlib/NativeClient$IResultCallback;->onSuccess(Ljava/lang/Object;)V

    goto :goto_0

    .line 3153
    :cond_1
    iget-object p2, p0, Lio/rong/imlib/NativeClient$49;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$IResultCallback;->onError(I)V

    :cond_2
    :goto_0
    return-void
.end method
