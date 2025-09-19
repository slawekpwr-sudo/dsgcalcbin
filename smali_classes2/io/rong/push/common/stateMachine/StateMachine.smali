.class public Lio/rong/push/common/stateMachine/StateMachine;
.super Ljava/lang/Object;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/push/common/stateMachine/StateMachine$SmHandler;,
        Lio/rong/push/common/stateMachine/StateMachine$LogRecords;,
        Lio/rong/push/common/stateMachine/StateMachine$LogRec;
    }
.end annotation


# static fields
.field public static final HANDLED:Z = true

.field public static final NOT_HANDLED:Z = false

.field private static final SM_INIT_CMD:I = -0x2

.field private static final SM_QUIT_CMD:I = -0x1


# instance fields
.field private mName:Ljava/lang/String;

.field private mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

.field private mSmThread:Landroid/os/HandlerThread;


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 1248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1249
    new-instance v0, Landroid/os/HandlerThread;

    invoke-direct {v0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    .line 1250
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 1251
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    .line 1253
    invoke-direct {p0, p1, v0}, Lio/rong/push/common/stateMachine/StateMachine;->initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Landroid/os/Handler;)V
    .locals 0

    .line 1270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1271
    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lio/rong/push/common/stateMachine/StateMachine;->initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Landroid/os/Looper;)V
    .locals 0

    .line 1261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1262
    invoke-direct {p0, p1, p2}, Lio/rong/push/common/stateMachine/StateMachine;->initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V

    return-void
.end method

.method static synthetic access$400(Lio/rong/push/common/stateMachine/StateMachine;)Landroid/os/HandlerThread;
    .locals 0

    .line 419
    iget-object p0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    return-object p0
.end method

.method static synthetic access$402(Lio/rong/push/common/stateMachine/StateMachine;Landroid/os/HandlerThread;)Landroid/os/HandlerThread;
    .locals 0

    .line 419
    iput-object p1, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    return-object p1
.end method

.method static synthetic access$502(Lio/rong/push/common/stateMachine/StateMachine;Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/StateMachine$SmHandler;
    .locals 0

    .line 419
    iput-object p1, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    return-object p1
.end method

.method private initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V
    .locals 1

    .line 1239
    iput-object p1, p0, Lio/rong/push/common/stateMachine/StateMachine;->mName:Ljava/lang/String;

    .line 1240
    new-instance p1, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    const/4 v0, 0x0

    invoke-direct {p1, p2, p0, v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;-><init>(Landroid/os/Looper;Lio/rong/push/common/stateMachine/StateMachine;Lio/rong/push/common/stateMachine/StateMachine$1;)V

    iput-object p1, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    return-void
.end method


# virtual methods
.method protected addLogRec(Ljava/lang/String;)V
    .locals 8

    .line 1472
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1474
    :cond_0
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1600(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/StateMachine$LogRecords;

    move-result-object v1

    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1000(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Landroid/os/Message;

    move-result-object v3

    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1100(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/IState;

    move-result-object v5

    .line 1475
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1800(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)[Lio/rong/push/common/stateMachine/StateMachine$SmHandler$StateInfo;

    move-result-object v2

    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1900(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)I

    move-result v4

    aget-object v2, v2, v4

    iget-object v6, v2, Lio/rong/push/common/stateMachine/StateMachine$SmHandler$StateInfo;->state:Lio/rong/push/common/stateMachine/State;

    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$2000(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/State;

    move-result-object v7

    move-object v2, p0

    move-object v4, p1

    .line 1474
    invoke-virtual/range {v1 .. v7}, Lio/rong/push/common/stateMachine/StateMachine$LogRecords;->add(Lio/rong/push/common/stateMachine/StateMachine;Landroid/os/Message;Ljava/lang/String;Lio/rong/push/common/stateMachine/IState;Lio/rong/push/common/stateMachine/IState;Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method protected final addState(Lio/rong/push/common/stateMachine/State;)V
    .locals 2

    .line 1288
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$800(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;Lio/rong/push/common/stateMachine/State;Lio/rong/push/common/stateMachine/State;)Lio/rong/push/common/stateMachine/StateMachine$SmHandler$StateInfo;

    return-void
.end method

.method protected final addState(Lio/rong/push/common/stateMachine/State;Lio/rong/push/common/stateMachine/State;)V
    .locals 1

    .line 1280
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0, p1, p2}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$800(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;Lio/rong/push/common/stateMachine/State;Lio/rong/push/common/stateMachine/State;)Lio/rong/push/common/stateMachine/StateMachine$SmHandler$StateInfo;

    return-void
.end method

.method public final copyLogRecs()Ljava/util/Collection;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lio/rong/push/common/stateMachine/StateMachine$LogRec;",
            ">;"
        }
    .end annotation

    .line 1455
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 1456
    iget-object v1, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-eqz v1, :cond_0

    .line 1458
    invoke-static {v1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1600(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/StateMachine$LogRecords;

    move-result-object v1

    invoke-static {v1}, Lio/rong/push/common/stateMachine/StateMachine$LogRecords;->access$1700(Lio/rong/push/common/stateMachine/StateMachine$LogRecords;)Ljava/util/Vector;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/push/common/stateMachine/StateMachine$LogRec;

    .line 1459
    invoke-virtual {v0, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected final deferMessage(Landroid/os/Message;)V
    .locals 1

    .line 1360
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1400(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;Landroid/os/Message;)V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 3

    .line 1943
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lio/rong/push/common/stateMachine/StateMachine;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1944
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " total records="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lio/rong/push/common/stateMachine/StateMachine;->getLogRecCount()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 p3, 0x0

    .line 1945
    :goto_0
    invoke-virtual {p0}, Lio/rong/push/common/stateMachine/StateMachine;->getLogRecSize()I

    move-result v0

    if-ge p3, v0, :cond_0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 1946
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, p1

    invoke-virtual {p0, p3}, Lio/rong/push/common/stateMachine/StateMachine;->getLogRec(I)Lio/rong/push/common/stateMachine/StateMachine$LogRec;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/push/common/stateMachine/StateMachine$LogRec;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, " rec[%d]: %s\n"

    invoke-virtual {p2, v1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 1947
    invoke-virtual {p2}, Ljava/io/PrintWriter;->flush()V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 1949
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "curState="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lio/rong/push/common/stateMachine/StateMachine;->getCurrentState()Lio/rong/push/common/stateMachine/IState;

    move-result-object p3

    invoke-interface {p3}, Lio/rong/push/common/stateMachine/IState;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method protected final getCurrentMessage()Landroid/os/Message;
    .locals 1

    .line 1306
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1308
    :cond_0
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1000(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method protected final getCurrentState()Lio/rong/push/common/stateMachine/IState;
    .locals 1

    .line 1316
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1318
    :cond_0
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1100(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/IState;

    move-result-object v0

    return-object v0
.end method

.method public final getHandler()Landroid/os/Handler;
    .locals 1

    .line 1507
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    return-object v0
.end method

.method public final getLogRec(I)Lio/rong/push/common/stateMachine/StateMachine$LogRec;
    .locals 1

    .line 1446
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1448
    :cond_0
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1600(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/StateMachine$LogRecords;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$LogRecords;->get(I)Lio/rong/push/common/stateMachine/StateMachine$LogRec;

    move-result-object p1

    return-object p1
.end method

.method public final getLogRecCount()I
    .locals 1

    .line 1436
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1438
    :cond_0
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1600(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/StateMachine$LogRecords;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/push/common/stateMachine/StateMachine$LogRecords;->count()I

    move-result v0

    return v0
.end method

.method public final getLogRecSize()I
    .locals 1

    .line 1426
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1428
    :cond_0
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1600(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/StateMachine$LogRecords;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/push/common/stateMachine/StateMachine$LogRecords;->size()I

    move-result v0

    return v0
.end method

.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .locals 0

    const-string p1, ""

    return-object p1
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 1400
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mName:Ljava/lang/String;

    return-object v0
.end method

.method protected getWhatToString(I)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method protected haltedProcessMessage(Landroid/os/Message;)V
    .locals 0

    return-void
.end method

.method public isDbg()Z
    .locals 1

    .line 1904
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1907
    :cond_0
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$2400(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Z

    move-result v0

    return v0
.end method

.method protected final isQuit(Landroid/os/Message;)Z
    .locals 1

    .line 1871
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_1

    .line 1872
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1

    .line 1874
    :cond_1
    invoke-static {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$2100(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;Landroid/os/Message;)Z

    move-result p1

    return p1
.end method

.method protected log(Ljava/lang/String;)V
    .locals 1

    .line 1968
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mName:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected logAndAddLogRec(Ljava/lang/String;)V
    .locals 0

    .line 1958
    invoke-virtual {p0, p1}, Lio/rong/push/common/stateMachine/StateMachine;->addLogRec(Ljava/lang/String;)V

    .line 1959
    invoke-virtual {p0, p1}, Lio/rong/push/common/stateMachine/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method protected logd(Ljava/lang/String;)V
    .locals 1

    .line 1977
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mName:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected loge(Ljava/lang/String;)V
    .locals 1

    .line 2013
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mName:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 2023
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mName:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method protected logi(Ljava/lang/String;)V
    .locals 1

    .line 1995
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mName:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected logv(Ljava/lang/String;)V
    .locals 1

    .line 1986
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mName:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected logw(Ljava/lang/String;)V
    .locals 1

    .line 2004
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mName:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final obtainMessage()Landroid/os/Message;
    .locals 1

    .line 1521
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method public final obtainMessage(I)Landroid/os/Message;
    .locals 1

    .line 1536
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p1

    return-object p1
.end method

.method public final obtainMessage(II)Landroid/os/Message;
    .locals 2

    .line 1571
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p1

    return-object p1
.end method

.method public final obtainMessage(III)Landroid/os/Message;
    .locals 1

    .line 1589
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0, p1, p2, p3}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p1

    return-object p1
.end method

.method public final obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;
    .locals 1

    .line 1608
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0, p1, p2, p3, p4}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    return-object p1
.end method

.method public final obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    .locals 1

    .line 1553
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0, p1, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    return-object p1
.end method

.method protected onHalting()V
    .locals 0

    return-void
.end method

.method protected onQuitting()V
    .locals 0

    return-void
.end method

.method protected final quit()V
    .locals 1

    .line 1882
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1885
    :cond_0
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$2200(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)V

    return-void
.end method

.method protected final quitNow()V
    .locals 1

    .line 1893
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1896
    :cond_0
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$2300(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)V

    return-void
.end method

.method protected recordLogRec(Landroid/os/Message;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method protected final removeMessages(I)V
    .locals 1

    .line 1859
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1862
    :cond_0
    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->removeMessages(I)V

    return-void
.end method

.method public final sendMessage(I)V
    .locals 1

    .line 1618
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1621
    :cond_0
    invoke-virtual {p0, p1}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final sendMessage(II)V
    .locals 1

    .line 1644
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1647
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final sendMessage(III)V
    .locals 1

    .line 1657
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1660
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final sendMessage(IIILjava/lang/Object;)V
    .locals 1

    .line 1670
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1673
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final sendMessage(ILjava/lang/Object;)V
    .locals 1

    .line 1631
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1634
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final sendMessage(Landroid/os/Message;)V
    .locals 1

    .line 1683
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1686
    :cond_0
    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method protected final sendMessageAtFrontOfQueue(I)V
    .locals 1

    .line 1776
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1779
    :cond_0
    invoke-virtual {p0, p1}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void
.end method

.method protected final sendMessageAtFrontOfQueue(II)V
    .locals 1

    .line 1804
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1807
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void
.end method

.method protected final sendMessageAtFrontOfQueue(III)V
    .locals 1

    .line 1819
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1822
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void
.end method

.method protected final sendMessageAtFrontOfQueue(IIILjava/lang/Object;)V
    .locals 1

    .line 1833
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1836
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void
.end method

.method protected final sendMessageAtFrontOfQueue(ILjava/lang/Object;)V
    .locals 1

    .line 1790
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1793
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void
.end method

.method protected final sendMessageAtFrontOfQueue(Landroid/os/Message;)V
    .locals 1

    .line 1847
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1850
    :cond_0
    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void
.end method

.method public final sendMessageDelayed(IIIJ)V
    .locals 1

    .line 1735
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1738
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1, p4, p5}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public final sendMessageDelayed(IIILjava/lang/Object;J)V
    .locals 1

    .line 1749
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1752
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1, p5, p6}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public final sendMessageDelayed(IIJ)V
    .locals 1

    .line 1722
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1725
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1, p3, p4}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public final sendMessageDelayed(IJ)V
    .locals 1

    .line 1696
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1699
    :cond_0
    invoke-virtual {p0, p1}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1, p2, p3}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public final sendMessageDelayed(ILjava/lang/Object;J)V
    .locals 1

    .line 1709
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1712
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/rong/push/common/stateMachine/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1, p3, p4}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public final sendMessageDelayed(Landroid/os/Message;J)V
    .locals 1

    .line 1762
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1765
    :cond_0
    invoke-virtual {v0, p1, p2, p3}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public setDbg(Z)V
    .locals 1

    .line 1917
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1920
    :cond_0
    invoke-static {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$2500(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;Z)V

    return-void
.end method

.method protected final setInitialState(Lio/rong/push/common/stateMachine/State;)V
    .locals 1

    .line 1298
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$900(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;Lio/rong/push/common/stateMachine/State;)V

    return-void
.end method

.method public final setLogOnlyTransitions(Z)V
    .locals 1

    .line 1418
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1600(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/StateMachine$LogRecords;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$LogRecords;->setLogOnlyTransitions(Z)V

    return-void
.end method

.method public final setLogRecSize(I)V
    .locals 1

    .line 1409
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1600(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/StateMachine$LogRecords;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$LogRecords;->setSize(I)V

    return-void
.end method

.method public start()V
    .locals 1

    .line 1928
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    if-nez v0, :cond_0

    return-void

    .line 1932
    :cond_0
    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$2600(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)V

    return-void
.end method

.method protected final transitionTo(Lio/rong/push/common/stateMachine/IState;)V
    .locals 1

    .line 1336
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0, p1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1200(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method protected final transitionToHaltingState()V
    .locals 2

    .line 1347
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1300(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Lio/rong/push/common/stateMachine/StateMachine$SmHandler$HaltingState;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1200(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method protected unhandledMessage(Landroid/os/Message;)V
    .locals 2

    .line 1369
    iget-object v0, p0, Lio/rong/push/common/stateMachine/StateMachine;->mSmHandler:Lio/rong/push/common/stateMachine/StateMachine$SmHandler;

    invoke-static {v0}, Lio/rong/push/common/stateMachine/StateMachine$SmHandler;->access$1500(Lio/rong/push/common/stateMachine/StateMachine$SmHandler;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " - unhandledMessage: msg.what="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/push/common/stateMachine/StateMachine;->loge(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
