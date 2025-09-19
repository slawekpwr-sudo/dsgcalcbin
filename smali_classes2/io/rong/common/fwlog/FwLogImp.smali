.class Lio/rong/common/fwlog/FwLogImp;
.super Lio/rong/common/fwlog/FwLog;
.source "FwLogImp.java"


# static fields
.field private static instance:Lio/rong/common/fwlog/FwLogImp;

.field private static levelArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static typeArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static uploadHandler:Landroid/os/Handler;

.field private static writeHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/rong/common/fwlog/FwLogImp;->levelArray:Ljava/util/ArrayList;

    .line 23
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    .line 29
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->levelArray:Ljava/util/ArrayList;

    const-string v1, "N"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 30
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->levelArray:Ljava/util/ArrayList;

    const-string v1, "F"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 31
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->levelArray:Ljava/util/ArrayList;

    const-string v1, "E"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 32
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->levelArray:Ljava/util/ArrayList;

    const-string v1, "W"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->levelArray:Ljava/util/ArrayList;

    const-string v1, "I"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->levelArray:Ljava/util/ArrayList;

    const-string v1, "D"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 35
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->levelArray:Ljava/util/ArrayList;

    const-string v1, "V"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 37
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/4 v1, 0x1

    const-string v2, "APP"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 38
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/4 v1, 0x2

    const-string v2, "PTC"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 39
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/4 v1, 0x4

    const-string v2, "ENV"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 40
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/16 v1, 0x8

    const-string v2, "DET"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 41
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/16 v1, 0x10

    const-string v2, "CON"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 42
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/16 v1, 0x20

    const-string v2, "RCO"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 43
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/16 v1, 0x40

    const-string v2, "CRM"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 44
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/16 v1, 0x80

    const-string v2, "MSG"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 45
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/16 v1, 0x100

    const-string v2, "MED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 46
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/16 v1, 0x200

    const-string v2, "LOG"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 47
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/16 v1, 0x400

    const-string v2, "DEB"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 48
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    const/16 v1, 0x800

    const-string v2, "CRS"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Lio/rong/common/fwlog/FwLog;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/os/Handler;
    .locals 1

    .line 19
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->uploadHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$100()Lio/rong/common/fwlog/FwLogImp;
    .locals 1

    .line 19
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->instance:Lio/rong/common/fwlog/FwLogImp;

    return-object v0
.end method

.method static getInstance()Lio/rong/common/fwlog/FwLogImp;
    .locals 1

    .line 122
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->instance:Lio/rong/common/fwlog/FwLogImp;

    return-object v0
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 20

    .line 56
    sget-object v0, Lio/rong/common/fwlog/FwLogImp;->instance:Lio/rong/common/fwlog/FwLogImp;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 58
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "cn.rongcloud.fwLogWriter"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 59
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "cn.rongcloud.fwLogUploade"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 60
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 61
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 62
    new-instance v3, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v3, Lio/rong/common/fwlog/FwLogImp;->writeHandler:Landroid/os/Handler;

    .line 63
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lio/rong/common/fwlog/FwLogImp;->uploadHandler:Landroid/os/Handler;

    .line 65
    invoke-static/range {p0 .. p0}, Lio/rong/common/fwlog/LogEntity;->init(Landroid/content/Context;)V

    .line 66
    new-instance v0, Lio/rong/common/fwlog/FwLogImp;

    invoke-direct {v0}, Lio/rong/common/fwlog/FwLogImp;-><init>()V

    sput-object v0, Lio/rong/common/fwlog/FwLogImp;->instance:Lio/rong/common/fwlog/FwLogImp;

    .line 68
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    if-eq v0, v1, :cond_0

    .line 69
    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    .line 70
    new-instance v3, Lio/rong/common/fwlog/FwLogImp$1;

    invoke-direct {v3}, Lio/rong/common/fwlog/FwLogImp$1;-><init>()V

    .line 81
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getUploadTimeInterval()J

    move-result-wide v4

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getUploadTimeInterval()J

    move-result-wide v6

    .line 70
    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    .line 85
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LogMode = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", monitorLevel = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/common/fwlog/LogEntity;->getMonitorLevel()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", monitorType = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/common/fwlog/LogEntity;->getMonitorType()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "FwLog"

    .line 85
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    if-eq v0, v1, :cond_1

    .line 91
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getMonitorLevel()I

    move-result v0

    if-lez v0, :cond_2

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getMonitorType()I

    move-result v0

    if-lez v0, :cond_2

    .line 92
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getAppKey()Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/common/fwlog/LogEntity;->getUserId()Ljava/lang/String;

    move-result-object v1

    .line 94
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/common/fwlog/LogEntity;->getToken()Ljava/lang/String;

    move-result-object v2

    .line 95
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v3

    invoke-virtual {v3}, Lio/rong/common/fwlog/LogEntity;->getSdkVer()Ljava/lang/String;

    move-result-object v3

    .line 96
    sget-object v4, Lio/rong/common/fwlog/FwLogImp;->writeHandler:Landroid/os/Handler;

    new-instance v5, Lio/rong/common/fwlog/FwLogImp$2;

    invoke-direct {v5, v3, v0, v1, v2}, Lio/rong/common/fwlog/FwLogImp$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 112
    :cond_1
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v6

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v7

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v9

    const/4 v11, 0x0

    const/4 v0, 0x0

    new-array v12, v0, [Ljava/lang/Object;

    invoke-static/range {v6 .. v12}, Lio/rong/common/fwlog/FwLog;->formatMetaJson(IJJLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v19

    .line 113
    sget-object v13, Lio/rong/common/fwlog/FwLogImp;->instance:Lio/rong/common/fwlog/FwLogImp;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    const/16 v16, 0x4

    const/16 v17, 0x200

    const-string v18, "Log-Opened"

    invoke-virtual/range {v13 .. v19}, Lio/rong/common/fwlog/FwLogImp;->writeLog(JIILjava/lang/String;Ljava/lang/String;)V

    .line 117
    :cond_2
    :goto_0
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lio/rong/common/fwlog/LogEntity;->setAppKey(Ljava/lang/String;)V

    .line 118
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lio/rong/common/fwlog/LogEntity;->setSdkVer(Ljava/lang/String;)V

    return-void
.end method

.method private static showConsoleLog(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[RC:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    .line 177
    :pswitch_0
    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 180
    :pswitch_1
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 183
    :pswitch_2
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 186
    :pswitch_3
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 189
    :pswitch_4
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 192
    :pswitch_5
    invoke-static {p1, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public writeLog(JIILjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 137
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getConsoleLogLevel()I

    move-result v0

    if-gt p3, v0, :cond_1

    .line 138
    :cond_0
    invoke-static {p3, p5, p6}, Lio/rong/common/fwlog/FwLogImp;->showConsoleLog(ILjava/lang/String;Ljava/lang/String;)V

    .line 141
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getLogListener()Lio/rong/common/fwlog/FwLog$ILogListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 142
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getLogListener()Lio/rong/common/fwlog/FwLog$ILogListener;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[RC:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/rong/common/fwlog/FwLog$ILogListener;->onLogEvent(Ljava/lang/String;)V

    .line 146
    :cond_1
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    if-nez v0, :cond_2

    .line 147
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getMonitorLevel()I

    move-result v0

    if-gt p3, v0, :cond_5

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getMonitorType()I

    move-result v0

    and-int/2addr v0, p4

    if-eqz v0, :cond_5

    .line 149
    :cond_2
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    const/4 v1, 0x1

    const-string v2, "}"

    const-string v3, "\",\"meta\":"

    const-string v4, "\",\"tag\":\""

    const-string v5, "\",\"type\":\""

    if-ne v0, v1, :cond_3

    .line 150
    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "yy-MM-dd HH:mm:ss.SSS"

    invoke-direct {v0, v6, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v1, "gmt"

    .line 151
    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 152
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    .line 153
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "{\"time\":\""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"level\":\""

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lio/rong/common/fwlog/FwLogImp;->levelArray:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    .line 154
    invoke-virtual {p1, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 156
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"time\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"level\":\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lio/rong/common/fwlog/FwLogImp;->levelArray:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lio/rong/common/fwlog/FwLogImp;->typeArray:Landroid/util/SparseArray;

    .line 157
    invoke-virtual {p1, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 160
    :goto_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p2

    const-string p3, "cn.rongcloud.fwLogWriter"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 161
    invoke-static {}, Lio/rong/common/fwlog/LogWriter;->getInstance()Lio/rong/common/fwlog/LogWriter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lio/rong/common/fwlog/LogWriter;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 163
    :cond_4
    sget-object p2, Lio/rong/common/fwlog/FwLogImp;->writeHandler:Landroid/os/Handler;

    new-instance p3, Lio/rong/common/fwlog/FwLogImp$3;

    invoke-direct {p3, p0, p1}, Lio/rong/common/fwlog/FwLogImp$3;-><init>(Lio/rong/common/fwlog/FwLogImp;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_5
    :goto_1
    return-void
.end method
