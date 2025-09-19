.class public Lio/rong/common/fwlog/LogEntity;
.super Ljava/lang/Object;
.source "LogEntity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/common/fwlog/LogEntity$IUploadCacheListHandler;,
        Lio/rong/common/fwlog/LogEntity$Mode;
    }
.end annotation


# static fields
.field private static final LOG_DIR:Ljava/lang/String; = "rong_log"

.field public static final MODE_DEBUG:I = 0x1

.field public static final MODE_RELEASE:I = 0x0

.field public static final MODE_TEST:I = 0x2

.field private static final SP_APP_KEY:Ljava/lang/String; = "APP_KEY"

.field private static final SP_MONITOR_LEVEL:Ljava/lang/String; = "MONITOR_LEVEL"

.field private static final SP_MONITOR_TYPE:Ljava/lang/String; = "MONITOR_TYPE"

.field private static final SP_NAME:Ljava/lang/String; = "FwLog"

.field private static final SP_SDK_VER:Ljava/lang/String; = "SDK_VER"

.field private static final SP_START_LOG_TIME:Ljava/lang/String; = "START_LOG_TIME"

.field private static final SP_TOKEN:Ljava/lang/String; = "TOKEN"

.field private static final SP_UPLOAD_CACHE_LIST:Ljava/lang/String; = "UPLOAD_CACHE_LIST"

.field private static final SP_USER_ID:Ljava/lang/String; = "USER_ID"

.field private static instance:Lio/rong/common/fwlog/LogEntity;

.field private static sharedPreferences:Landroid/content/SharedPreferences;


# instance fields
.field private appKey:Ljava/lang/String;

.field private consoleLogLevel:I

.field private isDebugMode:Z

.field private logDir:Ljava/lang/String;

.field private logListener:Lio/rong/common/fwlog/FwLog$ILogListener;

.field private monitorLevel:I

.field private monitorType:I

.field private sdkVer:Ljava/lang/String;

.field private startLogTime:J

.field private token:Ljava/lang/String;

.field private userId:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "rong_log"

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 63
    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lio/rong/common/fwlog/LogEntity;->isDebugMode:Z

    const/4 v1, 0x0

    .line 68
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 70
    invoke-virtual {v2}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    .line 72
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz v1, :cond_1

    .line 73
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    :cond_1
    iput-object p1, p0, Lio/rong/common/fwlog/LogEntity;->logDir:Ljava/lang/String;

    return-void
.end method

.method static getInstance()Lio/rong/common/fwlog/LogEntity;
    .locals 2

    .line 77
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->instance:Lio/rong/common/fwlog/LogEntity;

    if-eqz v0, :cond_0

    return-object v0

    .line 78
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "LogEntity.init() has not been called."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getUploadCacheList()Lorg/json/JSONArray;
    .locals 7

    .line 178
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "UPLOAD_CACHE_LIST"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-object v1

    .line 184
    :cond_0
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    goto :goto_0

    :catch_0
    move-exception v2

    const/16 v3, 0x200

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const-string v0, "G-get_upload_cache-E"

    const-string v6, "cache"

    .line 186
    invoke-static {v4, v3, v0, v6, v5}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 187
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v1
.end method

.method static init(Landroid/content/Context;)V
    .locals 2

    const-string v0, "FwLog"

    const/4 v1, 0x0

    .line 56
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    .line 57
    new-instance v0, Lio/rong/common/fwlog/LogEntity;

    invoke-direct {v0, p0}, Lio/rong/common/fwlog/LogEntity;-><init>(Landroid/content/Context;)V

    sput-object v0, Lio/rong/common/fwlog/LogEntity;->instance:Lio/rong/common/fwlog/LogEntity;

    return-void
.end method

.method private setUploadCacheList(Lorg/json/JSONArray;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 194
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "UPLOAD_CACHE_LIST"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method


# virtual methods
.method getAppKey()Ljava/lang/String;
    .locals 3

    .line 100
    iget-object v0, p0, Lio/rong/common/fwlog/LogEntity;->appKey:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 101
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "APP_KEY"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/common/fwlog/LogEntity;->appKey:Ljava/lang/String;

    .line 103
    :cond_0
    iget-object v0, p0, Lio/rong/common/fwlog/LogEntity;->appKey:Ljava/lang/String;

    return-object v0
.end method

.method getConsoleLogLevel()I
    .locals 1

    .line 218
    iget v0, p0, Lio/rong/common/fwlog/LogEntity;->consoleLogLevel:I

    return v0
.end method

.method getFileMaxSize()J
    .locals 2

    .line 242
    invoke-virtual {p0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-wide/32 v0, 0xc800

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0x100000

    :goto_0
    return-wide v0
.end method

.method getLogDir()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lio/rong/common/fwlog/LogEntity;->logDir:Ljava/lang/String;

    return-object v0
.end method

.method getLogListener()Lio/rong/common/fwlog/FwLog$ILogListener;
    .locals 1

    .line 226
    iget-object v0, p0, Lio/rong/common/fwlog/LogEntity;->logListener:Lio/rong/common/fwlog/FwLog$ILogListener;

    return-object v0
.end method

.method getLogMode()I
    .locals 1

    .line 210
    iget-boolean v0, p0, Lio/rong/common/fwlog/LogEntity;->isDebugMode:Z

    return v0
.end method

.method getMonitorLevel()I
    .locals 3

    .line 148
    iget v0, p0, Lio/rong/common/fwlog/LogEntity;->monitorLevel:I

    if-nez v0, :cond_0

    .line 149
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "MONITOR_LEVEL"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lio/rong/common/fwlog/LogEntity;->monitorLevel:I

    .line 151
    :cond_0
    iget v0, p0, Lio/rong/common/fwlog/LogEntity;->monitorLevel:I

    return v0
.end method

.method getMonitorType()I
    .locals 3

    .line 163
    iget v0, p0, Lio/rong/common/fwlog/LogEntity;->monitorType:I

    if-nez v0, :cond_0

    .line 164
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "MONITOR_TYPE"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lio/rong/common/fwlog/LogEntity;->monitorType:I

    .line 166
    :cond_0
    iget v0, p0, Lio/rong/common/fwlog/LogEntity;->monitorType:I

    return v0
.end method

.method getOutDateTime()J
    .locals 2

    .line 238
    invoke-virtual {p0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-wide/32 v0, 0x493e0

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0xf731400

    :goto_0
    return-wide v0
.end method

.method getSdkVer()Ljava/lang/String;
    .locals 3

    .line 88
    iget-object v0, p0, Lio/rong/common/fwlog/LogEntity;->sdkVer:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 89
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "SDK_VER"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/common/fwlog/LogEntity;->sdkVer:Ljava/lang/String;

    .line 91
    :cond_0
    iget-object v0, p0, Lio/rong/common/fwlog/LogEntity;->sdkVer:Ljava/lang/String;

    return-object v0
.end method

.method getStartLogTime()J
    .locals 5

    .line 136
    iget-wide v0, p0, Lio/rong/common/fwlog/LogEntity;->startLogTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 137
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v1, "START_LOG_TIME"

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/common/fwlog/LogEntity;->startLogTime:J

    .line 139
    :cond_0
    iget-wide v0, p0, Lio/rong/common/fwlog/LogEntity;->startLogTime:J

    return-wide v0
.end method

.method getToken()Ljava/lang/String;
    .locals 3

    .line 124
    iget-object v0, p0, Lio/rong/common/fwlog/LogEntity;->token:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 125
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "TOKEN"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/common/fwlog/LogEntity;->token:Ljava/lang/String;

    .line 127
    :cond_0
    iget-object v0, p0, Lio/rong/common/fwlog/LogEntity;->token:Ljava/lang/String;

    return-object v0
.end method

.method getUploadTimeInterval()J
    .locals 2

    .line 234
    invoke-virtual {p0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-wide/32 v0, 0x1d4c0

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0x6ddd00

    :goto_0
    return-wide v0
.end method

.method getUploadUrl()Ljava/lang/String;
    .locals 2

    .line 230
    invoke-virtual {p0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-string v0, "http://10.10.28.175:8080"

    goto :goto_0

    :cond_0
    const-string v0, "https://feedback.cn.ronghub.com"

    :goto_0
    return-object v0
.end method

.method getUserId()Ljava/lang/String;
    .locals 3

    .line 112
    iget-object v0, p0, Lio/rong/common/fwlog/LogEntity;->userId:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 113
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "USER_ID"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/common/fwlog/LogEntity;->userId:Ljava/lang/String;

    .line 115
    :cond_0
    iget-object v0, p0, Lio/rong/common/fwlog/LogEntity;->userId:Ljava/lang/String;

    return-object v0
.end method

.method declared-synchronized handleUploadCacheList(Lio/rong/common/fwlog/LogEntity$IUploadCacheListHandler;)V
    .locals 1

    monitor-enter p0

    .line 203
    :try_start_0
    invoke-direct {p0}, Lio/rong/common/fwlog/LogEntity;->getUploadCacheList()Lorg/json/JSONArray;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/rong/common/fwlog/LogEntity$IUploadCacheListHandler;->process(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p1

    .line 204
    invoke-direct {p0, p1}, Lio/rong/common/fwlog/LogEntity;->setUploadCacheList(Lorg/json/JSONArray;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method setAppKey(Ljava/lang/String;)V
    .locals 2

    .line 107
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "APP_KEY"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 108
    iput-object p1, p0, Lio/rong/common/fwlog/LogEntity;->appKey:Ljava/lang/String;

    return-void
.end method

.method setConsoleLogLevel(I)V
    .locals 0

    .line 214
    iput p1, p0, Lio/rong/common/fwlog/LogEntity;->consoleLogLevel:I

    return-void
.end method

.method setLogListener(Lio/rong/common/fwlog/FwLog$ILogListener;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lio/rong/common/fwlog/LogEntity;->logListener:Lio/rong/common/fwlog/FwLog$ILogListener;

    return-void
.end method

.method setMonitorLevel(I)V
    .locals 2

    .line 155
    invoke-virtual {p0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 p1, 0x6

    .line 158
    :cond_0
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "MONITOR_LEVEL"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 159
    iput p1, p0, Lio/rong/common/fwlog/LogEntity;->monitorLevel:I

    return-void
.end method

.method setMonitorType(I)V
    .locals 2

    .line 170
    invoke-virtual {p0}, Lio/rong/common/fwlog/LogEntity;->getLogMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const p1, 0xfffffff

    .line 173
    :cond_0
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "MONITOR_TYPE"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 174
    iput p1, p0, Lio/rong/common/fwlog/LogEntity;->monitorType:I

    return-void
.end method

.method setSdkVer(Ljava/lang/String;)V
    .locals 2

    .line 95
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "SDK_VER"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 96
    iput-object p1, p0, Lio/rong/common/fwlog/LogEntity;->sdkVer:Ljava/lang/String;

    return-void
.end method

.method setStartLogTime(J)V
    .locals 2

    .line 143
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "START_LOG_TIME"

    invoke-interface {v0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 144
    iput-wide p1, p0, Lio/rong/common/fwlog/LogEntity;->startLogTime:J

    return-void
.end method

.method setToken(Ljava/lang/String;)V
    .locals 2

    .line 131
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "TOKEN"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 132
    iput-object p1, p0, Lio/rong/common/fwlog/LogEntity;->token:Ljava/lang/String;

    return-void
.end method

.method setUserId(Ljava/lang/String;)V
    .locals 2

    .line 119
    sget-object v0, Lio/rong/common/fwlog/LogEntity;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "USER_ID"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 120
    iput-object p1, p0, Lio/rong/common/fwlog/LogEntity;->userId:Ljava/lang/String;

    return-void
.end method
