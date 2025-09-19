.class public Lorg/apache/tools/ant/taskdefs/RecorderEntry;
.super Ljava/lang/Object;
.source "RecorderEntry.java"

# interfaces
.implements Lorg/apache/tools/ant/BuildLogger;
.implements Lorg/apache/tools/ant/SubBuildListener;


# instance fields
.field private emacsMode:Z

.field private filename:Ljava/lang/String;

.field private loglevel:I

.field private out:Ljava/io/PrintStream;

.field private project:Lorg/apache/tools/ant/Project;

.field private record:Z

.field private targetStartTime:J


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->filename:Ljava/lang/String;

    const/4 v1, 0x1

    .line 45
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->record:Z

    const/4 v1, 0x2

    .line 47
    iput v1, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->loglevel:I

    .line 49
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    const-wide/16 v0, 0x0

    .line 51
    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->targetStartTime:J

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->emacsMode:Z

    .line 64
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->targetStartTime:J

    .line 65
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->filename:Ljava/lang/String;

    return-void
.end method

.method private flush()V
    .locals 1

    .line 226
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->record:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    if-eqz v0, :cond_0

    .line 227
    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    :cond_0
    return-void
.end method

.method private static formatTime(J)Ljava/lang/String;
    .locals 12

    const-wide/16 v0, 0x3e8

    .line 271
    div-long/2addr p0, v0

    const-wide/16 v0, 0x3c

    .line 272
    div-long v2, p0, v0

    const-string v4, ""

    const-string v5, "s"

    const-string v6, " second"

    const-wide/16 v7, 0x1

    const-wide/16 v9, 0x0

    cmp-long v11, v2, v9

    if-lez v11, :cond_2

    .line 276
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v10, " minute"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    cmp-long v10, v2, v7

    if-nez v10, :cond_0

    const-string v2, " "

    goto :goto_0

    :cond_0
    const-string v2, "s "

    :goto_0
    invoke-virtual {v9, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    rem-long/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    cmp-long v0, p0, v7

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move-object v4, v5

    :goto_1
    invoke-virtual {v9, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 281
    :cond_2
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    rem-long/2addr p0, v0

    cmp-long v0, p0, v7

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    move-object v4, v5

    :goto_2
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private log(Ljava/lang/String;I)V
    .locals 1

    .line 220
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->record:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->loglevel:I

    if-gt p2, v0, :cond_0

    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    if-eqz p2, :cond_0

    .line 221
    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private openFileImpl(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 347
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    if-nez v0, :cond_0

    .line 349
    :try_start_0
    new-instance v0, Ljava/io/PrintStream;

    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->filename:Ljava/lang/String;

    invoke-direct {v1, v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    invoke-direct {v0, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 351
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Problems opening file using a recorder entry"

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public buildFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 3

    const-string v0, "< BUILD FINISHED"

    const/4 v1, 0x4

    .line 103
    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->log(Ljava/lang/String;I)V

    .line 105
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->record:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    if-eqz v0, :cond_1

    .line 106
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getException()Ljava/lang/Throwable;

    move-result-object p1

    if-nez p1, :cond_0

    .line 109
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v1, Lorg/apache/tools/ant/util/StringUtils;->LINE_SEP:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "BUILD SUCCESSFUL"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 111
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v2, Lorg/apache/tools/ant/util/StringUtils;->LINE_SEP:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "BUILD FAILED"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    sget-object v2, Lorg/apache/tools/ant/util/StringUtils;->LINE_SEP:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 113
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    .line 116
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->cleanup()V

    return-void
.end method

.method public buildStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 1

    const-string p1, "> BUILD STARTED"

    const/4 v0, 0x4

    .line 95
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->log(Ljava/lang/String;I)V

    return-void
.end method

.method public cleanup()V
    .locals 1

    .line 305
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->closeFile()V

    .line 306
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->project:Lorg/apache/tools/ant/Project;

    if-eqz v0, :cond_0

    .line 307
    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/Project;->removeBuildListener(Lorg/apache/tools/ant/BuildListener;)V

    :cond_0
    const/4 v0, 0x0

    .line 309
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->project:Lorg/apache/tools/ant/Project;

    return-void
.end method

.method closeFile()V
    .locals 1

    .line 330
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    if-eqz v0, :cond_0

    .line 331
    invoke-virtual {v0}, Ljava/io/PrintStream;->close()V

    const/4 v0, 0x0

    .line 332
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    :cond_0
    return-void
.end method

.method public getFilename()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->filename:Ljava/lang/String;

    return-object v0
.end method

.method public messageLogged(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 5

    const-string v0, "--- MESSAGE LOGGED"

    const/4 v1, 0x4

    .line 190
    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->log(Ljava/lang/String;I)V

    .line 192
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 194
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 195
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/Task;->getTaskName()Ljava/lang/String;

    move-result-object v1

    .line 197
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->emacsMode:Z

    if-nez v2, :cond_1

    .line 198
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "] "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 199
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    rsub-int/lit8 v2, v2, 0xc

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    const-string v4, " "

    .line 202
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 204
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 207
    :cond_1
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 209
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getPriority()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->log(Ljava/lang/String;I)V

    return-void
.end method

.method openFile(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 321
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->openFileImpl(Z)V

    return-void
.end method

.method reopenFile()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 343
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->openFileImpl(Z)V

    return-void
.end method

.method public setEmacsMode(Z)V
    .locals 0

    .line 256
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->emacsMode:Z

    return-void
.end method

.method public setErrorPrintStream(Ljava/io/PrintStream;)V
    .locals 0

    .line 265
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->setOutputPrintStream(Ljava/io/PrintStream;)V

    return-void
.end method

.method public setMessageOutputLevel(I)V
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x4

    if-gt p1, v0, :cond_0

    .line 237
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->loglevel:I

    :cond_0
    return-void
.end method

.method public setOutputPrintStream(Ljava/io/PrintStream;)V
    .locals 0

    .line 246
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->closeFile()V

    .line 247
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->out:Ljava/io/PrintStream;

    return-void
.end method

.method public setProject(Lorg/apache/tools/ant/Project;)V
    .locals 0

    .line 295
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->project:Lorg/apache/tools/ant/Project;

    if-eqz p1, :cond_0

    .line 297
    invoke-virtual {p1, p0}, Lorg/apache/tools/ant/Project;->addBuildListener(Lorg/apache/tools/ant/BuildListener;)V

    :cond_0
    return-void
.end method

.method public setRecordState(Ljava/lang/Boolean;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 85
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->flush()V

    .line 86
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->record:Z

    :cond_0
    return-void
.end method

.method public subBuildFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 1

    .line 129
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->project:Lorg/apache/tools/ant/Project;

    if-ne p1, v0, :cond_0

    .line 130
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->cleanup()V

    :cond_0
    return-void
.end method

.method public subBuildStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 0

    return-void
.end method

.method public targetFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 4

    .line 160
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "<< TARGET FINISHED -- "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTarget()Lorg/apache/tools/ant/Target;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->log(Ljava/lang/String;I)V

    .line 162
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->targetStartTime:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->formatTime(J)Ljava/lang/String;

    move-result-object v0

    .line 164
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTarget()Lorg/apache/tools/ant/Target;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p1, ":  duration "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->log(Ljava/lang/String;I)V

    .line 165
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->flush()V

    return-void
.end method

.method public targetStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 2

    .line 149
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, ">> TARGET STARTED -- "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTarget()Lorg/apache/tools/ant/Target;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->log(Ljava/lang/String;I)V

    .line 150
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v1, Lorg/apache/tools/ant/util/StringUtils;->LINE_SEP:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTarget()Lorg/apache/tools/ant/Target;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/tools/ant/Target;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->log(Ljava/lang/String;I)V

    .line 152
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->targetStartTime:J

    return-void
.end method

.method public taskFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 2

    .line 181
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "<<< TASK FINISHED -- "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->log(Ljava/lang/String;I)V

    .line 182
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->flush()V

    return-void
.end method

.method public taskStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 2

    .line 173
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, ">>> TASK STARTED -- "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->log(Ljava/lang/String;I)V

    return-void
.end method
