.class Lio/rong/imlib/RongIMClient$AidlConnection$1;
.super Lio/rong/imlib/IFwLogCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$AidlConnection;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$AidlConnection;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$AidlConnection;)V
    .locals 0

    .line 259
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$AidlConnection$1;->this$1:Lio/rong/imlib/RongIMClient$AidlConnection;

    invoke-direct {p0}, Lio/rong/imlib/IFwLogCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetProtocolLogStatus()I
    .locals 1

    .line 282
    invoke-static {}, Lio/rong/common/fwlog/FwLog;->getProtocolLogStatus()I

    move-result v0

    return v0
.end method

.method public onLogEventFromSubProcess(JIILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 262
    invoke-static/range {p1 .. p6}, Lio/rong/common/fwlog/FwLog;->write(JIILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSetLogMonitorEventFromSubProcess(I)V
    .locals 0

    .line 267
    invoke-static {p1}, Lio/rong/common/fwlog/FwLog;->setLogMonitor(I)V

    return-void
.end method

.method public onSetTokenEventFromSubProcess(Ljava/lang/String;)V
    .locals 0

    .line 272
    invoke-static {p1}, Lio/rong/common/fwlog/FwLog;->setToken(Ljava/lang/String;)V

    return-void
.end method

.method public onSetUserIdEventFromSubProcess(Ljava/lang/String;)V
    .locals 0

    .line 277
    invoke-static {p1}, Lio/rong/common/fwlog/FwLog;->setUserId(Ljava/lang/String;)V

    return-void
.end method
