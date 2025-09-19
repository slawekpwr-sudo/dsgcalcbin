.class Lio/rong/imlib/LibHandlerStub$48;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$NativeLogInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/LibHandlerStub;->setFwLogListenerForSubProcess(Lio/rong/imlib/IFwLogCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/LibHandlerStub;


# direct methods
.method constructor <init>(Lio/rong/imlib/LibHandlerStub;)V
    .locals 0

    .line 2497
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$48;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnLogInfo(Ljava/lang/String;Z)V
    .locals 0

    .line 2500
    invoke-static {p1, p2}, Lio/rong/common/fwlog/FwLog;->onProtocolLog(Ljava/lang/String;Z)V

    return-void
.end method
