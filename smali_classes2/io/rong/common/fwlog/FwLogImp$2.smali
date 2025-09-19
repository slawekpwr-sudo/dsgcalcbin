.class final Lio/rong/common/fwlog/FwLogImp$2;
.super Ljava/lang/Object;
.source "FwLogImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/common/fwlog/FwLogImp;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$cachedAppKey:Ljava/lang/String;

.field final synthetic val$cachedSdkVer:Ljava/lang/String;

.field final synthetic val$cachedToken:Ljava/lang/String;

.field final synthetic val$cachedUserId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lio/rong/common/fwlog/FwLogImp$2;->val$cachedSdkVer:Ljava/lang/String;

    iput-object p2, p0, Lio/rong/common/fwlog/FwLogImp$2;->val$cachedAppKey:Ljava/lang/String;

    iput-object p3, p0, Lio/rong/common/fwlog/FwLogImp$2;->val$cachedUserId:Ljava/lang/String;

    iput-object p4, p0, Lio/rong/common/fwlog/FwLogImp$2;->val$cachedToken:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 20

    move-object/from16 v0, p0

    .line 99
    invoke-static {}, Lio/rong/common/fwlog/LogWriter;->getInstance()Lio/rong/common/fwlog/LogWriter;

    move-result-object v1

    iget-object v2, v0, Lio/rong/common/fwlog/FwLogImp$2;->val$cachedSdkVer:Ljava/lang/String;

    iget-object v3, v0, Lio/rong/common/fwlog/FwLogImp$2;->val$cachedAppKey:Ljava/lang/String;

    iget-object v4, v0, Lio/rong/common/fwlog/FwLogImp$2;->val$cachedUserId:Ljava/lang/String;

    iget-object v5, v0, Lio/rong/common/fwlog/FwLogImp$2;->val$cachedToken:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v4, v5}, Lio/rong/common/fwlog/LogWriter;->flush(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v6

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v7

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v9

    const/4 v1, 0x0

    new-array v12, v1, [Ljava/lang/Object;

    const/4 v11, 0x0

    invoke-static/range {v6 .. v12}, Lio/rong/common/fwlog/FwLog;->formatMetaJson(IJJLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v19

    .line 101
    invoke-static {}, Lio/rong/common/fwlog/FwLogImp;->access$100()Lio/rong/common/fwlog/FwLogImp;

    move-result-object v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    const/16 v16, 0x4

    const/16 v17, 0x200

    const-string v18, "Log-Opened"

    invoke-virtual/range {v13 .. v19}, Lio/rong/common/fwlog/FwLogImp;->writeLog(JIILjava/lang/String;Ljava/lang/String;)V

    .line 102
    invoke-static {}, Lio/rong/common/fwlog/FwLogImp;->access$000()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lio/rong/common/fwlog/FwLogImp$2$1;

    invoke-direct {v2, v0}, Lio/rong/common/fwlog/FwLogImp$2$1;-><init>(Lio/rong/common/fwlog/FwLogImp$2;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
