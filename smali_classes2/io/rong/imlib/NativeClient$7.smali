.class Lio/rong/imlib/NativeClient$7;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$PushSettingListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->getUserStatus(Ljava/lang/String;Lio/rong/imlib/NativeClient$IResultCallbackEx;)V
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

    .line 968
    iput-object p1, p0, Lio/rong/imlib/NativeClient$7;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$7;->val$resultCallbackEx:Lio/rong/imlib/NativeClient$IResultCallbackEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnError(I)V
    .locals 1

    .line 976
    iget-object v0, p0, Lio/rong/imlib/NativeClient$7;->val$resultCallbackEx:Lio/rong/imlib/NativeClient$IResultCallbackEx;

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IResultCallbackEx;->onError(I)V

    return-void
.end method

.method public OnSuccess(Ljava/lang/String;I)V
    .locals 1

    .line 971
    iget-object v0, p0, Lio/rong/imlib/NativeClient$7;->val$resultCallbackEx:Lio/rong/imlib/NativeClient$IResultCallbackEx;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lio/rong/imlib/NativeClient$IResultCallbackEx;->onSuccess(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
