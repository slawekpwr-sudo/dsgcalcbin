.class Lio/rong/common/fwlog/FwLogImp$2$1;
.super Ljava/lang/Object;
.source "FwLogImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/common/fwlog/FwLogImp$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/common/fwlog/FwLogImp$2;


# direct methods
.method constructor <init>(Lio/rong/common/fwlog/FwLogImp$2;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lio/rong/common/fwlog/FwLogImp$2$1;->this$0:Lio/rong/common/fwlog/FwLogImp$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 105
    invoke-static {}, Lio/rong/common/fwlog/LogUploader;->upload()V

    return-void
.end method
