.class Lio/rong/common/fwlog/LogWriter;
.super Ljava/lang/Object;
.source "LogWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/common/fwlog/LogWriter$SingletonHolder;
    }
.end annotation


# static fields
.field private static final LOG_FILENAME:Ljava/lang/String; = "rong_sdk.log"

.field public static instance:Lio/rong/common/fwlog/LogWriter;


# instance fields
.field private fileWriter:Ljava/io/FileWriter;

.field private logFile:Ljava/io/File;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-direct {p0}, Lio/rong/common/fwlog/LogWriter;->openLogFile()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/common/fwlog/LogWriter$1;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lio/rong/common/fwlog/LogWriter;-><init>()V

    return-void
.end method

.method private closeLogFile()V
    .locals 1

    .line 117
    :try_start_0
    iget-object v0, p0, Lio/rong/common/fwlog/LogWriter;->fileWriter:Ljava/io/FileWriter;

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p0, Lio/rong/common/fwlog/LogWriter;->fileWriter:Ljava/io/FileWriter;

    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 121
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method static getInstance()Lio/rong/common/fwlog/LogWriter;
    .locals 1

    .line 33
    sget-object v0, Lio/rong/common/fwlog/LogWriter$SingletonHolder;->instance:Lio/rong/common/fwlog/LogWriter;

    return-object v0
.end method

.method private openLogFile()V
    .locals 3

    .line 107
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/common/fwlog/LogEntity;->getLogDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "rong_sdk.log"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lio/rong/common/fwlog/LogWriter;->logFile:Ljava/io/File;

    .line 109
    :try_start_0
    new-instance v0, Ljava/io/FileWriter;

    iget-object v1, p0, Lio/rong/common/fwlog/LogWriter;->logFile:Ljava/io/File;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    iput-object v0, p0, Lio/rong/common/fwlog/LogWriter;->fileWriter:Ljava/io/FileWriter;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 111
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method flush()V
    .locals 4

    .line 51
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getSdkVer()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/common/fwlog/LogEntity;->getAppKey()Ljava/lang/String;

    move-result-object v1

    .line 52
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/common/fwlog/LogEntity;->getUserId()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v3

    invoke-virtual {v3}, Lio/rong/common/fwlog/LogEntity;->getToken()Ljava/lang/String;

    move-result-object v3

    .line 51
    invoke-virtual {p0, v0, v1, v2, v3}, Lio/rong/common/fwlog/LogWriter;->flush(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method declared-synchronized flush(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    monitor-enter p0

    .line 56
    :try_start_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/common/fwlog/LogEntity;->getLogDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "rong_sdk.log"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lio/rong/common/fwlog/LogWriter;->logFile:Ljava/io/File;

    .line 57
    iget-object v0, p0, Lio/rong/common/fwlog/LogWriter;->logFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/rong/common/fwlog/LogWriter;->logFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto/16 :goto_0

    .line 61
    :cond_0
    invoke-direct {p0}, Lio/rong/common/fwlog/LogWriter;->closeLogFile()V

    .line 63
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/common/fwlog/LogEntity;->getStartLogTime()J

    move-result-wide v0

    .line 64
    iget-object v4, p0, Lio/rong/common/fwlog/LogWriter;->logFile:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-nez v6, :cond_1

    .line 66
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 70
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ".gz"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/common/fwlog/LogEntity;->getLogDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 72
    iget-object v1, p0, Lio/rong/common/fwlog/LogWriter;->logFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/common/fwlog/LogZipper;->gzipFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_2

    .line 73
    monitor-exit p0

    return-void

    .line 77
    :cond_2
    :try_start_1
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object v0

    new-instance v1, Lio/rong/common/fwlog/LogWriter$1;

    move-object v3, v1

    move-object v4, p0

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    move-object v9, p4

    invoke-direct/range {v3 .. v9}, Lio/rong/common/fwlog/LogWriter$1;-><init>(Lio/rong/common/fwlog/LogWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/rong/common/fwlog/LogEntity;->handleUploadCacheList(Lio/rong/common/fwlog/LogEntity$IUploadCacheListHandler;)V

    .line 100
    iget-object p1, p0, Lio/rong/common/fwlog/LogWriter;->logFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 101
    invoke-direct {p0}, Lio/rong/common/fwlog/LogWriter;->openLogFile()V

    .line 102
    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Lio/rong/common/fwlog/LogEntity;->setStartLogTime(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 103
    monitor-exit p0

    return-void

    .line 58
    :cond_3
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method write(Ljava/lang/String;)V
    .locals 4

    .line 38
    :try_start_0
    iget-object v0, p0, Lio/rong/common/fwlog/LogWriter;->fileWriter:Ljava/io/FileWriter;

    if-eqz v0, :cond_0

    .line 39
    iget-object v0, p0, Lio/rong/common/fwlog/LogWriter;->fileWriter:Ljava/io/FileWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 40
    iget-object p1, p0, Lio/rong/common/fwlog/LogWriter;->fileWriter:Ljava/io/FileWriter;

    invoke-virtual {p1}, Ljava/io/FileWriter;->flush()V

    .line 42
    :cond_0
    iget-object p1, p0, Lio/rong/common/fwlog/LogWriter;->logFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {}, Lio/rong/common/fwlog/LogEntity;->getInstance()Lio/rong/common/fwlog/LogEntity;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/common/fwlog/LogEntity;->getFileMaxSize()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    .line 43
    invoke-virtual {p0}, Lio/rong/common/fwlog/LogWriter;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 46
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method
