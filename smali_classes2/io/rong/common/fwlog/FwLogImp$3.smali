.class Lio/rong/common/fwlog/FwLogImp$3;
.super Ljava/lang/Object;
.source "FwLogImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/common/fwlog/FwLogImp;->writeLog(JIILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/common/fwlog/FwLogImp;

.field final synthetic val$jsonStr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/common/fwlog/FwLogImp;Ljava/lang/String;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lio/rong/common/fwlog/FwLogImp$3;->this$0:Lio/rong/common/fwlog/FwLogImp;

    iput-object p2, p0, Lio/rong/common/fwlog/FwLogImp$3;->val$jsonStr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 166
    invoke-static {}, Lio/rong/common/fwlog/LogWriter;->getInstance()Lio/rong/common/fwlog/LogWriter;

    move-result-object v0

    iget-object v1, p0, Lio/rong/common/fwlog/FwLogImp$3;->val$jsonStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lio/rong/common/fwlog/LogWriter;->write(Ljava/lang/String;)V

    return-void
.end method
