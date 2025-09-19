.class public Lio/rong/common/fwlog/FwLog;
.super Ljava/lang/Object;
.source "FwLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/common/fwlog/FwLog$ILogListener;,
        Lio/rong/common/fwlog/FwLog$ILogEventCallback;,
        Lio/rong/common/fwlog/FwLog$Type;,
        Lio/rong/common/fwlog/FwLog$Level;
    }
.end annotation


# static fields
.field public static final APP:I = 0x1

.field public static final CON:I = 0x10

.field public static final CONNECT_IS_CONNECTING:I = -0x3ea

.field public static final CONNECT_SERVICE_DISCONNECT:I = -0x3ea

.field public static final CONNECT_TOKEN_INCORRECT:I = -0x3e9

.field public static final CRM:I = 0x40

.field public static final CRS:I = 0x800

.field public static final D:I = 0x5

.field public static final DEB:I = 0x400

.field public static final DET:I = 0x8

.field public static final E:I = 0x2

.field public static final ENV:I = 0x4

.field public static final EXCEPTION_THROWN:I = -0x3e8

.field public static final F:I = 0x1

.field public static final I:I = 0x4

.field public static final LOG:I = 0x200

.field public static final MED:I = 0x100

.field public static final MSG:I = 0x80

.field public static final NONE:I = 0x0

.field public static final PTC:I = 0x2

.field public static final RCO:I = 0x20

.field static final TAG:Ljava/lang/String; = "FwLog"

.field public static final V:I = 0x6

.field public static final W:I = 0x3

.field private static instance:Lio/rong/common/fwlog/FwLogImp;

.field private static logEventCallback:Lio/rong/common/fwlog/FwLog$ILogEventCallback;


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static varargs formatMetaJson(IJJLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 16

    move/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    const-string v6, "\\|"

    .line 286
    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_0
    new-array v6, v5, [Ljava/lang/String;

    .line 288
    :goto_0
    array-length v7, v6

    array-length v8, v4

    const-string v9, "\""

    const-string v10, "*"

    const-string v11, "null"

    const-string v12, "-"

    const-string v13, "{\"ptid\":\""

    const/4 v14, 0x1

    const-string v15, ""

    if-eq v7, v8, :cond_4

    .line 289
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 290
    array-length v7, v4

    :goto_1
    if-ge v5, v7, :cond_2

    aget-object v8, v4, v5

    if-eqz v8, :cond_1

    .line 291
    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_1
    move-object v8, v11

    :goto_2
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "|"

    .line 292
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 294
    :cond_2
    array-length v4, v4

    if-lez v4, :cond_9

    .line 295
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    sub-int/2addr v4, v14

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 296
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    cmp-long v0, v1, p3

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    move-object v10, v15

    :goto_3
    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\""

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\":\""

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    goto :goto_8

    .line 300
    :cond_4
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 301
    :goto_4
    array-length v7, v6

    if-ge v5, v7, :cond_6

    .line 302
    aget-object v7, v6, v5

    aget-object v8, v4, v5

    if-eqz v8, :cond_5

    aget-object v8, v4, v5

    goto :goto_5

    :cond_5
    move-object v8, v11

    :goto_5
    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 304
    :cond_6
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\/"

    const-string v5, "/"

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 305
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    cmp-long v0, v1, p3

    if-nez v0, :cond_7

    goto :goto_6

    :cond_7
    move-object v10, v15

    :goto_6
    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v0, v6

    if-lez v0, :cond_8

    const-string v0, ","

    goto :goto_7

    :cond_8
    move-object v0, v15

    :goto_7
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v3, v14, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_8

    :catch_0
    move-exception v0

    .line 308
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_9
    :goto_8
    return-object v15
.end method

.method public static getProtocolLogStatus()I
    .locals 3

    .line 200
    sget-object v0, Lio/rong/common/fwlog/FwLog;->instance:Lio/rong/common/fwlog/FwLogImp;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 201
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getMonitorLevel()I

    move-result v0

    const/4 v2, 0x6

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 203
    :cond_0
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getMonitorLevel()I

    move-result v0

    if-lt v0, v1, :cond_3

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getMonitorLevel()I

    move-result v0

    const/4 v2, 0x5

    if-gt v0, v2, :cond_3

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x2

    goto :goto_1

    .line 206
    :cond_2
    sget-object v0, Lio/rong/common/fwlog/FwLog;->logEventCallback:Lio/rong/common/fwlog/FwLog$ILogEventCallback;

    if-eqz v0, :cond_3

    .line 207
    invoke-interface {v0}, Lio/rong/common/fwlog/FwLog$ILogEventCallback;->onGetProtocolLogStatus()I

    move-result v1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 94
    invoke-static {p0}, Lio/rong/common/fwlog/FwLog;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    invoke-static {p0, p1, p2}, Lio/rong/common/fwlog/FwLogImp;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    invoke-static {}, Lio/rong/common/fwlog/FwLogImp;->getInstance()Lio/rong/common/fwlog/FwLogImp;

    move-result-object p0

    sput-object p0, Lio/rong/common/fwlog/FwLog;->instance:Lio/rong/common/fwlog/FwLogImp;

    return-void

    .line 95
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Cannot be init in sub process."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static isMainProcess(Landroid/content/Context;)Z
    .locals 5

    const-string v0, "activity"

    .line 256
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 260
    :cond_0
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 265
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 266
    iget v3, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    if-ne v3, v4, :cond_2

    iget-object v3, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 267
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    iget-object v0, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_3
    return v1
.end method

.method public static onProtocolLog(Ljava/lang/String;Z)V
    .locals 11

    const-string v0, ";;;"

    .line 181
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 182
    array-length v1, v0

    const-string v2, "content"

    const-string v3, "P-parse_error-S"

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-lez v1, :cond_6

    .line 183
    aget-object v1, v0, v4

    const-string v7, "P-code-C"

    .line 184
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x5

    const/4 v9, 0x4

    const/4 v10, 0x3

    if-eqz v7, :cond_1

    array-length v7, v0

    if-ne v7, v10, :cond_1

    if-eqz p1, :cond_0

    const/4 v8, 0x4

    :cond_0
    new-array p0, v6, [Ljava/lang/Object;

    .line 185
    aget-object p1, v0, v5

    aput-object p1, p0, v4

    aget-object p1, v0, v6

    aput-object p1, p0, v5

    const-string p1, "action|code"

    invoke-static {v8, v6, v1, p1, p0}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    const-string v7, "P-reason-C"

    .line 186
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    array-length v7, v0

    if-ne v7, v10, :cond_3

    if-eqz p1, :cond_2

    const/4 v8, 0x4

    :cond_2
    new-array p0, v6, [Ljava/lang/Object;

    .line 187
    aget-object p1, v0, v5

    aput-object p1, p0, v4

    aget-object p1, v0, v6

    aput-object p1, p0, v5

    const-string p1, "action|reason"

    invoke-static {v8, v6, v1, p1, p0}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    const-string v7, "P-more-C"

    .line 188
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    array-length v7, v0

    if-ne v7, v9, :cond_5

    if-eqz p1, :cond_4

    const/4 v8, 0x4

    :cond_4
    new-array p0, v10, [Ljava/lang/Object;

    .line 189
    aget-object p1, v0, v5

    aput-object p1, p0, v4

    aget-object p1, v0, v6

    aput-object p1, p0, v5

    aget-object p1, v0, v10

    aput-object p1, p0, v6

    const-string p1, "action|code|reason"

    invoke-static {v8, v6, v1, p1, p0}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_5
    new-array p1, v5, [Ljava/lang/Object;

    aput-object p0, p1, v4

    .line 191
    invoke-static {v5, v6, v3, v2, p1}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_6
    new-array p1, v5, [Ljava/lang/Object;

    aput-object p0, p1, v4

    .line 194
    invoke-static {v5, v6, v3, v2, p1}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static setCallbackInSubProcess(Landroid/content/Context;Lio/rong/common/fwlog/FwLog$ILogEventCallback;)V
    .locals 0

    .line 102
    invoke-static {p0}, Lio/rong/common/fwlog/FwLog;->isMainProcess(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 105
    sput-object p1, Lio/rong/common/fwlog/FwLog;->logEventCallback:Lio/rong/common/fwlog/FwLog$ILogEventCallback;

    return-void

    .line 103
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Cannot be set in main process."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setConsoleLogLevel(I)V
    .locals 1

    .line 169
    sget-object v0, Lio/rong/common/fwlog/FwLog;->instance:Lio/rong/common/fwlog/FwLogImp;

    if-eqz v0, :cond_0

    .line 170
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/common/fwlog/LogEntity;->setConsoleLogLevel(I)V

    return-void

    .line 172
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Cannot be set in sub process."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setLogListener(Lio/rong/common/fwlog/FwLog$ILogListener;)V
    .locals 1

    .line 177
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/common/fwlog/LogEntity;->setLogListener(Lio/rong/common/fwlog/FwLog$ILogListener;)V

    return-void
.end method

.method public static setLogMonitor(I)V
    .locals 2

    .line 114
    sget-object v0, Lio/rong/common/fwlog/FwLog;->instance:Lio/rong/common/fwlog/FwLogImp;

    if-eqz v0, :cond_2

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setLogMonitor = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FwLog"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const p0, 0x5ffffbff

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const p0, 0x6fffffff

    .line 123
    :cond_1
    :goto_0
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x1c

    invoke-virtual {v0, v1}, Lio/rong/common/fwlog/LogEntity;->setMonitorLevel(I)V

    .line 124
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    const v1, 0xfffffff

    and-int/2addr p0, v1

    invoke-virtual {v0, p0}, Lio/rong/common/fwlog/LogEntity;->setMonitorType(I)V

    goto :goto_1

    .line 125
    :cond_2
    sget-object v0, Lio/rong/common/fwlog/FwLog;->logEventCallback:Lio/rong/common/fwlog/FwLog$ILogEventCallback;

    if-eqz v0, :cond_3

    .line 126
    invoke-interface {v0, p0}, Lio/rong/common/fwlog/FwLog$ILogEventCallback;->onSetLogMonitorEventFromSubProcess(I)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static setToken(Ljava/lang/String;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 140
    :cond_0
    sget-object v0, Lio/rong/common/fwlog/FwLog;->instance:Lio/rong/common/fwlog/FwLogImp;

    if-eqz v0, :cond_1

    .line 141
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/common/fwlog/LogEntity;->setToken(Ljava/lang/String;)V

    goto :goto_0

    .line 142
    :cond_1
    sget-object v0, Lio/rong/common/fwlog/FwLog;->logEventCallback:Lio/rong/common/fwlog/FwLog$ILogEventCallback;

    if-eqz v0, :cond_2

    .line 143
    invoke-interface {v0, p0}, Lio/rong/common/fwlog/FwLog$ILogEventCallback;->onSetTokenEventFromSubProcess(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static setUserId(Ljava/lang/String;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 158
    :cond_0
    sget-object v0, Lio/rong/common/fwlog/FwLog;->instance:Lio/rong/common/fwlog/FwLogImp;

    if-eqz v0, :cond_1

    .line 159
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/common/fwlog/LogEntity;->setUserId(Ljava/lang/String;)V

    goto :goto_0

    .line 160
    :cond_1
    sget-object v0, Lio/rong/common/fwlog/FwLog;->logEventCallback:Lio/rong/common/fwlog/FwLog$ILogEventCallback;

    if-eqz v0, :cond_2

    .line 161
    invoke-interface {v0, p0}, Lio/rong/common/fwlog/FwLog$ILogEventCallback;->onSetUserIdEventFromSubProcess(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static stackToString(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 246
    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    const-string v1, "\\\\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static varargs write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 11

    .line 223
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v3

    move-object v5, p3

    move-object v6, p4

    invoke-static/range {v0 .. v6}, Lio/rong/common/fwlog/FwLog;->formatMetaJson(IJJLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 224
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    move v7, p0

    move v8, p1

    move-object v9, p2

    invoke-static/range {v5 .. v10}, Lio/rong/common/fwlog/FwLog;->write(JIILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static write(JIILjava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 238
    sget-object v0, Lio/rong/common/fwlog/FwLog;->instance:Lio/rong/common/fwlog/FwLogImp;

    if-eqz v0, :cond_0

    move-wide v1, p0

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    .line 239
    invoke-virtual/range {v0 .. v6}, Lio/rong/common/fwlog/FwLogImp;->writeLog(JIILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 240
    :cond_0
    sget-object v1, Lio/rong/common/fwlog/FwLog;->logEventCallback:Lio/rong/common/fwlog/FwLog$ILogEventCallback;

    if-eqz v1, :cond_1

    move-wide v2, p0

    move v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    .line 241
    invoke-interface/range {v1 .. v7}, Lio/rong/common/fwlog/FwLog$ILogEventCallback;->onLogEventFromSubProcess(JIILjava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
