.class Lio/rong/common/fwlog/FwLogImp$1$1;
.super Ljava/lang/Object;
.source "FwLogImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/common/fwlog/FwLogImp$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/common/fwlog/FwLogImp$1;


# direct methods
.method constructor <init>(Lio/rong/common/fwlog/FwLogImp$1;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lio/rong/common/fwlog/FwLogImp$1$1;->this$0:Lio/rong/common/fwlog/FwLogImp$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 76
    invoke-static {}, Lio/rong/common/fwlog/LogWriter;->getInstance()Lio/rong/common/fwlog/LogWriter;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogWriter;->flush()V

    .line 77
    invoke-static {}, Lio/rong/common/fwlog/LogUploader;->upload()V

    return-void
.end method
