.class Lio/rong/imlib/NativeClient$11;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$TokenListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->setUserStatus(ILio/rong/imlib/NativeClient$IResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$resultCallback:Lio/rong/imlib/NativeClient$IResultCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/imlib/NativeClient$IResultCallback;)V
    .locals 0

    .line 1037
    iput-object p1, p0, Lio/rong/imlib/NativeClient$11;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$11;->val$resultCallback:Lio/rong/imlib/NativeClient$IResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnError(ILjava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    .line 1041
    iget-object p1, p0, Lio/rong/imlib/NativeClient$11;->val$resultCallback:Lio/rong/imlib/NativeClient$IResultCallback;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/rong/imlib/NativeClient$IResultCallback;->onSuccess(Ljava/lang/Object;)V

    goto :goto_0

    .line 1043
    :cond_0
    iget-object p2, p0, Lio/rong/imlib/NativeClient$11;->val$resultCallback:Lio/rong/imlib/NativeClient$IResultCallback;

    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$IResultCallback;->onError(I)V

    :goto_0
    return-void
.end method
