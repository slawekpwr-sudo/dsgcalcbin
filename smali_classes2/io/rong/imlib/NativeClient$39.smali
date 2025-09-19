.class Lio/rong/imlib/NativeClient$39;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$ExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->setConnectionStatusListener(Lio/rong/imlib/NativeClient$ICodeListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$listener:Lio/rong/imlib/NativeClient$ICodeListener;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/imlib/NativeClient$ICodeListener;)V
    .locals 0

    .line 2786
    iput-object p1, p0, Lio/rong/imlib/NativeClient$39;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$39;->val$listener:Lio/rong/imlib/NativeClient$ICodeListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(II)V
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 2790
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const/4 p2, 0x5

    const/16 v1, 0x10

    const-string v2, "P-connect-S"

    const-string v3, "status_code|native_code"

    invoke-static {p2, v1, v2, v3, v0}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2791
    iget-object p2, p0, Lio/rong/imlib/NativeClient$39;->val$listener:Lio/rong/imlib/NativeClient$ICodeListener;

    if-eqz p2, :cond_0

    .line 2792
    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$ICodeListener;->onChanged(I)V

    :cond_0
    return-void
.end method
