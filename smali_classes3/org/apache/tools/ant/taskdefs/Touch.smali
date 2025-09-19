.class public Lorg/apache/tools/ant/taskdefs/Touch;
.super Lorg/apache/tools/ant/Task;
.source "Touch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;
    }
.end annotation


# static fields
.field private static final DEFAULT_DF_FACTORY:Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;


# instance fields
.field private dateTime:Ljava/lang/String;

.field private dateTimeConfigured:Z

.field private dfFactory:Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;

.field private file:Ljava/io/File;

.field private fileNameMapper:Lorg/apache/tools/ant/util/FileNameMapper;

.field private filesets:Ljava/util/Vector;

.field private millis:J

.field private mkdirs:Z

.field private resources:Lorg/apache/tools/ant/types/resources/Union;

.field private verbose:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 60
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Touch$1;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Touch$1;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Touch;->DEFAULT_DF_FACTORY:Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;

    .line 81
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Touch;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 97
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const-wide/16 v0, -0x1

    .line 84
    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->millis:J

    .line 86
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->filesets:Ljava/util/Vector;

    const/4 v0, 0x1

    .line 90
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->verbose:Z

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->fileNameMapper:Lorg/apache/tools/ant/util/FileNameMapper;

    .line 92
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Touch;->DEFAULT_DF_FACTORY:Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dfFactory:Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;

    return-void
.end method

.method private getTimestamp()J
    .locals 5

    .line 331
    iget-wide v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->millis:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    :cond_0
    return-wide v0
.end method

.method private touch(Ljava/io/File;J)V
    .locals 2

    .line 355
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 356
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Creating "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Touch;->verbose:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    :goto_0
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Touch;->log(Ljava/lang/String;I)V

    .line 359
    :try_start_0
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Touch;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Touch;->mkdirs:Z

    invoke-virtual {v0, p1, v1}, Lorg/apache/tools/ant/util/FileUtils;->createNewFile(Ljava/io/File;Z)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 361
    new-instance p3, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Could not create "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Touch;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v0

    invoke-direct {p3, p1, p2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw p3

    .line 365
    :cond_1
    :goto_1
    invoke-virtual {p1}, Ljava/io/File;->canWrite()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 369
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Touch;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/tools/ant/util/FileUtils;->setFileLastModified(Ljava/io/File;J)V

    return-void

    .line 366
    :cond_2
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance p3, Ljava/lang/StringBuffer;

    invoke-direct {p3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "Can not change modification date of read-only file "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {p3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private touch(Lorg/apache/tools/ant/types/Resource;J)V
    .locals 3

    .line 335
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->fileNameMapper:Lorg/apache/tools/ant/util/FileNameMapper;

    if-nez v0, :cond_1

    .line 336
    instance-of v0, p1, Lorg/apache/tools/ant/types/resources/FileResource;

    if-eqz v0, :cond_0

    .line 338
    check-cast p1, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lorg/apache/tools/ant/taskdefs/Touch;->touch(Ljava/io/File;J)V

    goto :goto_1

    .line 340
    :cond_0
    check-cast p1, Lorg/apache/tools/ant/types/resources/Touchable;

    invoke-interface {p1, p2, p3}, Lorg/apache/tools/ant/types/resources/Touchable;->touch(J)V

    goto :goto_1

    .line 343
    :cond_1
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/apache/tools/ant/util/FileNameMapper;->mapFileName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 344
    array-length v1, v0

    if-lez v1, :cond_3

    .line 345
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide p2

    :cond_2
    const/4 p1, 0x0

    .line 347
    :goto_0
    array-length v1, v0

    if-ge p1, v1, :cond_3

    .line 348
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Touch;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    aget-object v2, v0, p1

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/Project;->resolveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v1, p2, p3}, Lorg/apache/tools/ant/taskdefs/Touch;->touch(Ljava/io/File;J)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method public declared-synchronized add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 1

    monitor-enter p0

    .line 215
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->resources:Lorg/apache/tools/ant/types/resources/Union;

    if-nez v0, :cond_0

    new-instance v0, Lorg/apache/tools/ant/types/resources/Union;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Union;-><init>()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->resources:Lorg/apache/tools/ant/types/resources/Union;

    :goto_0
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->resources:Lorg/apache/tools/ant/types/resources/Union;

    .line 216
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->resources:Lorg/apache/tools/ant/types/resources/Union;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Union;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 217
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public add(Lorg/apache/tools/ant/util/FileNameMapper;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 185
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->fileNameMapper:Lorg/apache/tools/ant/util/FileNameMapper;

    if-nez v0, :cond_0

    .line 189
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Touch;->fileNameMapper:Lorg/apache/tools/ant/util/FileNameMapper;

    return-void

    .line 186
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Only one mapper may be added to the "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Touch;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " task."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addConfiguredMapper(Lorg/apache/tools/ant/types/Mapper;)V
    .locals 0

    .line 175
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Mapper;->getImplementation()Lorg/apache/tools/ant/util/FileNameMapper;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Touch;->add(Lorg/apache/tools/ant/util/FileNameMapper;)V

    return-void
.end method

.method public addFilelist(Lorg/apache/tools/ant/types/FileList;)V
    .locals 0

    .line 206
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Touch;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addFileset(Lorg/apache/tools/ant/types/FileSet;)V
    .locals 1

    .line 197
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->filesets:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 198
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Touch;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method protected declared-synchronized checkConfiguration()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    monitor-enter p0

    .line 225
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->file:Ljava/io/File;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->resources:Lorg/apache/tools/ant/types/resources/Union;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 226
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Specify at least one source--a file or resource collection."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 229
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->file:Ljava/io/File;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 230
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Use a resource collection to touch directories."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 232
    :cond_3
    :goto_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dateTime:Ljava/lang/String;

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dateTimeConfigured:Z

    if-nez v0, :cond_8

    .line 233
    iget-wide v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->millis:J

    .line 234
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dfFactory:Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;

    invoke-interface {v2}, Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;->getPrimaryFormat()Ljava/text/DateFormat;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    .line 237
    :try_start_1
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dateTime:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catch_0
    move-exception v2

    .line 239
    :try_start_2
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dfFactory:Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;

    invoke-interface {v4}, Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;->getFallbackFormat()Ljava/text/DateFormat;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v4, :cond_4

    :goto_2
    move-object v3, v2

    goto :goto_3

    .line 244
    :cond_4
    :try_start_3
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dateTime:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_3
    .catch Ljava/text/ParseException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :catch_1
    move-exception v2

    goto :goto_2

    :goto_3
    if-nez v3, :cond_7

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_6

    .line 261
    :try_start_4
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "Setting millis to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v5, " from datetime attribute"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    iget-wide v5, p0, Lorg/apache/tools/ant/taskdefs/Touch;->millis:J

    cmp-long v7, v5, v2

    if-gez v7, :cond_5

    const/4 v2, 0x4

    goto :goto_4

    :cond_5
    const/4 v2, 0x3

    :goto_4
    invoke-virtual {p0, v4, v2}, Lorg/apache/tools/ant/taskdefs/Touch;->log(Ljava/lang/String;I)V

    .line 263
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Touch;->setMillis(J)V

    const/4 v0, 0x1

    .line 265
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dateTimeConfigured:Z

    goto :goto_5

    .line 254
    :cond_6
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Date of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dateTime:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " results in negative "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "milliseconds value "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "relative to epoch "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "(January 1, 1970, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "00:00:00 GMT)."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 251
    :cond_7
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {v3}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Touch;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v3, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 267
    :cond_8
    :goto_5
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public execute()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 274
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Touch;->checkConfiguration()V

    .line 275
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Touch;->touch()V

    return-void
.end method

.method public setDatetime(Ljava/lang/String;)V
    .locals 2

    .line 126
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dateTime:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 127
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Resetting datetime attribute to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Touch;->log(Ljava/lang/String;I)V

    .line 129
    :cond_0
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dateTime:Ljava/lang/String;

    const/4 p1, 0x0

    .line 130
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dateTimeConfigured:Z

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Touch;->file:Ljava/io/File;

    return-void
.end method

.method public setMillis(J)V
    .locals 0

    .line 115
    iput-wide p1, p0, Lorg/apache/tools/ant/taskdefs/Touch;->millis:J

    return-void
.end method

.method public setMkdirs(Z)V
    .locals 0

    .line 140
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Touch;->mkdirs:Z

    return-void
.end method

.method public setPattern(Ljava/lang/String;)V
    .locals 1

    .line 159
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Touch$2;

    invoke-direct {v0, p0, p1}, Lorg/apache/tools/ant/taskdefs/Touch$2;-><init>(Lorg/apache/tools/ant/taskdefs/Touch;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Touch;->dfFactory:Lorg/apache/tools/ant/taskdefs/Touch$DateFormatFactory;

    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 150
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Touch;->verbose:Z

    return-void
.end method

.method protected touch()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 283
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Touch;->getTimestamp()J

    move-result-wide v0

    .line 285
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Touch;->file:Ljava/io/File;

    if-eqz v2, :cond_0

    .line 286
    new-instance v3, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Touch;->file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v3, v0, v1}, Lorg/apache/tools/ant/taskdefs/Touch;->touch(Lorg/apache/tools/ant/types/Resource;J)V

    .line 289
    :cond_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Touch;->resources:Lorg/apache/tools/ant/types/resources/Union;

    if-nez v2, :cond_1

    return-void

    .line 293
    :cond_1
    invoke-virtual {v2}, Lorg/apache/tools/ant/types/resources/Union;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 294
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 295
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/types/Resource;

    .line 296
    instance-of v4, v3, Lorg/apache/tools/ant/types/resources/Touchable;

    if-eqz v4, :cond_2

    .line 299
    invoke-direct {p0, v3, v0, v1}, Lorg/apache/tools/ant/taskdefs/Touch;->touch(Lorg/apache/tools/ant/types/Resource;J)V

    goto :goto_0

    .line 297
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Can\'t touch "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 305
    :goto_1
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Touch;->filesets:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v4

    if-ge v3, v4, :cond_5

    .line 306
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Touch;->filesets:Ljava/util/Vector;

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/types/FileSet;

    .line 307
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Touch;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/types/FileSet;->getDirectoryScanner(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v5

    .line 308
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Touch;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/apache/tools/ant/types/FileSet;->getDir(Lorg/apache/tools/ant/Project;)Ljava/io/File;

    move-result-object v4

    .line 310
    invoke-virtual {v5}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedDirectories()[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 312
    :goto_2
    array-length v7, v5

    if-ge v6, v7, :cond_4

    .line 313
    new-instance v7, Lorg/apache/tools/ant/types/resources/FileResource;

    aget-object v8, v5, v6

    invoke-direct {v7, v4, v8}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v7, v0, v1}, Lorg/apache/tools/ant/taskdefs/Touch;->touch(Lorg/apache/tools/ant/types/Resource;J)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method

.method protected touch(Ljava/io/File;)V
    .locals 2

    .line 327
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Touch;->getTimestamp()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lorg/apache/tools/ant/taskdefs/Touch;->touch(Ljava/io/File;J)V

    return-void
.end method
