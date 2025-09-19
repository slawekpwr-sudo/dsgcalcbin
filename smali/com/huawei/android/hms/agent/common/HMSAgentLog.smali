.class public final Lcom/huawei/android/hms/agent/common/HMSAgentLog;
.super Ljava/lang/Object;
.source "HMSAgentLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;
    }
.end annotation


# static fields
.field private static final PRINT_STACK_COUTN:I = 0x2

.field private static final START_STACK_INDEX:I = 0x4

.field private static logCallback:Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendStack(Ljava/lang/StringBuilder;)V
    .locals 6

    .line 88
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 89
    array-length v1, v0

    const/4 v2, 0x4

    if-le v1, v2, :cond_3

    .line 90
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    const/4 v3, 0x6

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    :goto_0
    if-lt v1, v2, :cond_2

    .line 92
    aget-object v3, v0, v1

    if-nez v3, :cond_0

    goto :goto_1

    .line 96
    :cond_0
    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    const/16 v4, 0x2e

    .line 98
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_1

    const/4 v5, 0x0

    .line 100
    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 104
    :cond_1
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x28

    .line 105
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 106
    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    .line 107
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "->"

    .line 108
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 110
    :cond_2
    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    const/16 v0, 0xa

    .line 112
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static d(Ljava/lang/String;)V
    .locals 2

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 32
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->appendStack(Ljava/lang/StringBuilder;)V

    .line 33
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    sget-object p0, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->logCallback:Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;

    const-string v1, "HMSAgent"

    if-eqz p0, :cond_0

    .line 36
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;->logD(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 38
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .locals 2

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 77
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->appendStack(Ljava/lang/StringBuilder;)V

    .line 78
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    sget-object p0, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->logCallback:Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;

    const-string v1, "HMSAgent"

    if-eqz p0, :cond_0

    .line 81
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;->logE(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 83
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static i(Ljava/lang/String;)V
    .locals 2

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 55
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->appendStack(Ljava/lang/StringBuilder;)V

    .line 56
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    sget-object p0, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->logCallback:Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;

    const-string v1, "HMSAgent"

    if-eqz p0, :cond_0

    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;->logI(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static setHMSAgentLogCallback(Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;)V
    .locals 0

    .line 27
    sput-object p0, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->logCallback:Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;

    return-void
.end method

.method public static v(Ljava/lang/String;)V
    .locals 2

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 44
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->appendStack(Ljava/lang/StringBuilder;)V

    .line 45
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    sget-object p0, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->logCallback:Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;

    const-string v1, "HMSAgent"

    if-eqz p0, :cond_0

    .line 47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;->logV(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 49
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static w(Ljava/lang/String;)V
    .locals 2

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 66
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->appendStack(Ljava/lang/StringBuilder;)V

    .line 67
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    sget-object p0, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->logCallback:Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;

    const-string v1, "HMSAgent"

    if-eqz p0, :cond_0

    .line 69
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog$IHMSAgentLogCallback;->logW(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 71
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
