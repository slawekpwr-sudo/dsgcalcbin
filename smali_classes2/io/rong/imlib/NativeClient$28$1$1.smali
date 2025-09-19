.class Lio/rong/imlib/NativeClient$28$1$1;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$TokenListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient$28$1;->onComplete(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/rong/imlib/NativeClient$28$1;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient$28$1;)V
    .locals 0

    .line 2295
    iput-object p1, p0, Lio/rong/imlib/NativeClient$28$1$1;->this$2:Lio/rong/imlib/NativeClient$28$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnError(ILjava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    .line 2299
    iget-object p1, p0, Lio/rong/imlib/NativeClient$28$1$1;->this$2:Lio/rong/imlib/NativeClient$28$1;

    iget-object p1, p1, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object p1, p1, Lio/rong/imlib/NativeClient$28;->val$callback:Lio/rong/imlib/NativeClient$IResultProgressCallback;

    invoke-interface {p1, p2}, Lio/rong/imlib/NativeClient$IResultProgressCallback;->onSuccess(Ljava/lang/Object;)V

    goto :goto_0

    .line 2301
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "GetDownloadUrl onError code ="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "NativeClient"

    invoke-static {v0, p2}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2302
    iget-object p2, p0, Lio/rong/imlib/NativeClient$28$1$1;->this$2:Lio/rong/imlib/NativeClient$28$1;

    iget-object p2, p2, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object p2, p2, Lio/rong/imlib/NativeClient$28;->val$callback:Lio/rong/imlib/NativeClient$IResultProgressCallback;

    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$IResultProgressCallback;->onError(I)V

    :goto_0
    return-void
.end method
