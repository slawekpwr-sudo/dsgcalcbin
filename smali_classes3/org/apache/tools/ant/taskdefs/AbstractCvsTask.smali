.class public abstract Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;
.super Lorg/apache/tools/ant/Task;
.source "AbstractCvsTask.java"


# static fields
.field private static final DEFAULT_COMMAND:Ljava/lang/String; = "checkout"

.field public static final DEFAULT_COMPRESSION_LEVEL:I = 0x3

.field private static final MAXIMUM_COMRESSION_LEVEL:I = 0x9


# instance fields
.field private append:Z

.field private cmd:Lorg/apache/tools/ant/types/Commandline;

.field private command:Ljava/lang/String;

.field private compression:I

.field private cvsPackage:Ljava/lang/String;

.field private cvsRoot:Ljava/lang/String;

.field private cvsRsh:Ljava/lang/String;

.field private dest:Ljava/io/File;

.field private error:Ljava/io/File;

.field private errorStream:Ljava/io/OutputStream;

.field private executeStreamHandler:Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;

.field private failOnError:Z

.field private noexec:Z

.field private output:Ljava/io/File;

.field private outputStream:Ljava/io/OutputStream;

.field private passFile:Ljava/io/File;

.field private port:I

.field private quiet:Z

.field private reallyquiet:Z

.field private tag:Ljava/lang/String;

.field private vecCommandlines:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 149
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 53
    new-instance v0, Lorg/apache/tools/ant/types/Commandline;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Commandline;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cmd:Lorg/apache/tools/ant/types/Commandline;

    .line 56
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->vecCommandlines:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 83
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->command:Ljava/lang/String;

    const/4 v1, 0x0

    .line 88
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->quiet:Z

    .line 93
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->reallyquiet:Z

    .line 98
    iput v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->compression:I

    .line 103
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->noexec:Z

    .line 108
    iput v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->port:I

    .line 113
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    .line 121
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->append:Z

    .line 137
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->failOnError:Z

    return-void
.end method

.method private executeToString(Lorg/apache/tools/ant/taskdefs/Execute;)Ljava/lang/String;
    .locals 4

    .line 410
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Execute;->getCommandline()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/types/Commandline;->describeCommand([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 412
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->removeCvsPassword(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 414
    sget-object v1, Lorg/apache/tools/ant/util/StringUtils;->LINE_SEP:Ljava/lang/String;

    .line 415
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Execute;->getEnvironment()[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 418
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 419
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "environment:"

    .line 420
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 421
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v2, 0x0

    .line 422
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_0

    .line 423
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "\t"

    .line 424
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 425
    aget-object v3, p1, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 429
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private removeCvsPassword(Ljava/lang/String;)Ljava/lang/StringBuffer;
    .locals 6

    .line 441
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const-string v1, "-d:"

    .line 443
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_0

    const-string v2, "@"

    .line 446
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    const-string v3, ":"

    .line 447
    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    add-int/lit8 v5, v4, 0x1

    .line 448
    invoke-virtual {p1, v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    .line 449
    invoke-virtual {p1, v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    .line 450
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    if-ltz p1, :cond_0

    if-le v3, v4, :cond_0

    if-ge v3, p1, :cond_0

    add-int/lit8 v3, v3, 0x1

    :goto_0
    if-ge v3, p1, :cond_0

    add-int/lit8 v1, v3, 0x1

    const-string v2, "*"

    .line 453
    invoke-virtual {v0, v3, v1, v2}, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;

    move v3, v1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public addCommandArgument(Ljava/lang/String;)V
    .locals 1

    .line 616
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cmd:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {p0, v0, p1}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->addCommandArgument(Lorg/apache/tools/ant/types/Commandline;Ljava/lang/String;)V

    return-void
.end method

.method public addCommandArgument(Lorg/apache/tools/ant/types/Commandline;Ljava/lang/String;)V
    .locals 0

    .line 630
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method public addConfiguredCommandline(Lorg/apache/tools/ant/types/Commandline;)V
    .locals 1

    const/4 v0, 0x0

    .line 790
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->addConfiguredCommandline(Lorg/apache/tools/ant/types/Commandline;Z)V

    return-void
.end method

.method public addConfiguredCommandline(Lorg/apache/tools/ant/types/Commandline;Z)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 804
    :cond_0
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->configureCommandline(Lorg/apache/tools/ant/types/Commandline;)V

    if-eqz p2, :cond_1

    .line 806
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->vecCommandlines:Ljava/util/Vector;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    goto :goto_0

    .line 808
    :cond_1
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->vecCommandlines:Ljava/util/Vector;

    invoke-virtual {p2, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method protected configureCommandline(Lorg/apache/tools/ant/types/Commandline;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "cvs"

    .line 755
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/Commandline;->setExecutable(Ljava/lang/String;)V

    .line 756
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsPackage:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 757
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setLine(Ljava/lang/String;)V

    .line 759
    :cond_1
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->compression:I

    const/4 v1, 0x1

    if-lez v0, :cond_2

    const/16 v2, 0x9

    if-gt v0, v2, :cond_2

    .line 761
    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/types/Commandline;->createArgument(Z)Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "-z"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v3, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->compression:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 763
    :cond_2
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->quiet:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->reallyquiet:Z

    if-nez v0, :cond_3

    .line 764
    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/types/Commandline;->createArgument(Z)Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    const-string v2, "-q"

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 766
    :cond_3
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->reallyquiet:Z

    if-eqz v0, :cond_4

    .line 767
    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/types/Commandline;->createArgument(Z)Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    const-string v2, "-Q"

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 769
    :cond_4
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->noexec:Z

    if-eqz v0, :cond_5

    .line 770
    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/types/Commandline;->createArgument(Z)Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    const-string v2, "-n"

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 772
    :cond_5
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsRoot:Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 773
    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/types/Commandline;->createArgument(Z)Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "-d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsRoot:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/Commandline$Argument;->setLine(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 379
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getCommand()Ljava/lang/String;

    move-result-object v0

    .line 381
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getCommand()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->vecCommandlines:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "checkout"

    .line 383
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->setCommand(Ljava/lang/String;)V

    .line 386
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getCommand()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 389
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cmd:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Commandline;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/types/Commandline;

    const/4 v3, 0x1

    .line 390
    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/types/Commandline;->createArgument(Z)Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v4

    invoke-virtual {v4, v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setLine(Ljava/lang/String;)V

    .line 391
    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->addConfiguredCommandline(Lorg/apache/tools/ant/types/Commandline;Z)V

    :cond_1
    const/4 v1, 0x0

    .line 395
    :goto_0
    :try_start_0
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->vecCommandlines:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 396
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->vecCommandlines:Ljava/util/Vector;

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {p0, v3}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->runCommand(Lorg/apache/tools/ant/types/Commandline;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-eqz v2, :cond_3

    .line 400
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->removeCommandline(Lorg/apache/tools/ant/types/Commandline;)V

    .line 402
    :cond_3
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->setCommand(Ljava/lang/String;)V

    .line 403
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->outputStream:Ljava/io/OutputStream;

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 404
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->errorStream:Ljava/io/OutputStream;

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    return-void

    :catchall_0
    move-exception v1

    if-eqz v2, :cond_4

    .line 400
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->removeCommandline(Lorg/apache/tools/ant/types/Commandline;)V

    .line 402
    :cond_4
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->setCommand(Ljava/lang/String;)V

    .line 403
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->outputStream:Ljava/io/OutputStream;

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 404
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->errorStream:Ljava/io/OutputStream;

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    throw v1
.end method

.method public getCommand()Ljava/lang/String;
    .locals 1

    .line 666
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->command:Ljava/lang/String;

    return-object v0
.end method

.method public getCvsRoot()Ljava/lang/String;
    .locals 1

    .line 484
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsRoot:Ljava/lang/String;

    return-object v0
.end method

.method public getCvsRsh()Ljava/lang/String;
    .locals 1

    .line 509
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsRsh:Ljava/lang/String;

    return-object v0
.end method

.method public getDest()Ljava/io/File;
    .locals 1

    .line 568
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->dest:Ljava/io/File;

    return-object v0
.end method

.method protected getErrorStream()Ljava/io/OutputStream;
    .locals 5

    .line 232
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->errorStream:Ljava/io/OutputStream;

    if-nez v0, :cond_1

    .line 234
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->error:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 237
    :try_start_0
    new-instance v1, Ljava/io/PrintStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->append:Z

    invoke-direct {v3, v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v1, v2}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->setErrorStream(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 242
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1

    .line 245
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/taskdefs/LogOutputStream;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;-><init>(Lorg/apache/tools/ant/Task;I)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->setErrorStream(Ljava/io/OutputStream;)V

    .line 249
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->errorStream:Ljava/io/OutputStream;

    return-object v0
.end method

.method protected getExecuteStreamHandler()Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;
    .locals 3

    .line 166
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->executeStreamHandler:Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;

    if-nez v0, :cond_0

    .line 167
    new-instance v0, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getErrorStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/PumpStreamHandler;-><init>(Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->setExecuteStreamHandler(Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;)V

    .line 171
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->executeStreamHandler:Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;

    return-object v0
.end method

.method protected getOutputStream()Ljava/io/OutputStream;
    .locals 5

    .line 193
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->outputStream:Ljava/io/OutputStream;

    if-nez v0, :cond_1

    .line 195
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->output:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 197
    :try_start_0
    new-instance v1, Ljava/io/PrintStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->append:Z

    invoke-direct {v3, v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v1, v2}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->setOutputStream(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 203
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1

    .line 206
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/taskdefs/LogOutputStream;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;-><init>(Lorg/apache/tools/ant/Task;I)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->setOutputStream(Ljava/io/OutputStream;)V

    .line 210
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->outputStream:Ljava/io/OutputStream;

    return-object v0
.end method

.method public getPackage()Ljava/lang/String;
    .locals 1

    .line 587
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsPackage:Ljava/lang/String;

    return-object v0
.end method

.method public getPassFile()Ljava/io/File;
    .locals 1

    .line 545
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .line 527
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->port:I

    return v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 595
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->tag:Ljava/lang/String;

    return-object v0
.end method

.method protected removeCommandline(Lorg/apache/tools/ant/types/Commandline;)V
    .locals 1

    .line 782
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->vecCommandlines:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    return-void
.end method

.method protected runCommand(Lorg/apache/tools/ant/types/Commandline;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "Caught exception: "

    .line 265
    new-instance v1, Lorg/apache/tools/ant/types/Environment;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/Environment;-><init>()V

    .line 267
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->port:I

    if-lez v2, :cond_0

    .line 268
    new-instance v2, Lorg/apache/tools/ant/types/Environment$Variable;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/Environment$Variable;-><init>()V

    const-string v3, "CVS_CLIENT_PORT"

    .line 269
    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/types/Environment$Variable;->setKey(Ljava/lang/String;)V

    .line 270
    iget v3, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->port:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/types/Environment$Variable;->setValue(Ljava/lang/String;)V

    .line 271
    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Environment;->addVariable(Lorg/apache/tools/ant/types/Environment$Variable;)V

    .line 278
    :cond_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    if-nez v2, :cond_1

    .line 280
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "user.home"

    invoke-static {v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "cygwin.user.home"

    invoke-static {v5, v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    sget-char v4, Ljava/io/File;->separatorChar:C

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const-string v4, ".cvspass"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 285
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 286
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->setPassfile(Ljava/io/File;)V

    .line 290
    :cond_1
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-eqz v2, :cond_4

    .line 291
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 292
    new-instance v2, Lorg/apache/tools/ant/types/Environment$Variable;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/Environment$Variable;-><init>()V

    const-string v5, "CVS_PASSFILE"

    .line 293
    invoke-virtual {v2, v5}, Lorg/apache/tools/ant/types/Environment$Variable;->setKey(Ljava/lang/String;)V

    .line 294
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/apache/tools/ant/types/Environment$Variable;->setValue(Ljava/lang/String;)V

    .line 295
    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Environment;->addVariable(Lorg/apache/tools/ant/types/Environment$Variable;)V

    .line 296
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "Using cvs passfile: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 298
    :cond_2
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v2

    const-string v5, "cvs passfile: "

    if-nez v2, :cond_3

    .line 299
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v5, " ignored as it is not readable"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v4}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 303
    :cond_3
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v5, " ignored as it is not a file"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v4}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->log(Ljava/lang/String;I)V

    .line 309
    :cond_4
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsRsh:Ljava/lang/String;

    if-eqz v2, :cond_5

    .line 310
    new-instance v2, Lorg/apache/tools/ant/types/Environment$Variable;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/Environment$Variable;-><init>()V

    const-string v5, "CVS_RSH"

    .line 311
    invoke-virtual {v2, v5}, Lorg/apache/tools/ant/types/Environment$Variable;->setKey(Ljava/lang/String;)V

    .line 312
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsRsh:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/apache/tools/ant/types/Environment$Variable;->setValue(Ljava/lang/String;)V

    .line 313
    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Environment;->addVariable(Lorg/apache/tools/ant/types/Environment$Variable;)V

    .line 320
    :cond_5
    new-instance v2, Lorg/apache/tools/ant/taskdefs/Execute;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getExecuteStreamHandler()Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;

    move-result-object v5

    const/4 v6, 0x0

    invoke-direct {v2, v5, v6}, Lorg/apache/tools/ant/taskdefs/Execute;-><init>(Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;Lorg/apache/tools/ant/taskdefs/ExecuteWatchdog;)V

    .line 322
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/apache/tools/ant/taskdefs/Execute;->setAntRun(Lorg/apache/tools/ant/Project;)V

    .line 323
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->dest:Ljava/io/File;

    if-nez v5, :cond_6

    .line 324
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v5}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object v5

    iput-object v5, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->dest:Ljava/io/File;

    .line 327
    :cond_6
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->dest:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_7

    .line 328
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->dest:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 331
    :cond_7
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->dest:Ljava/io/File;

    invoke-virtual {v2, v5}, Lorg/apache/tools/ant/taskdefs/Execute;->setWorkingDirectory(Ljava/io/File;)V

    .line 332
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->getCommandline()[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/taskdefs/Execute;->setCommandline([Ljava/lang/String;)V

    .line 333
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Environment;->getVariables()[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/taskdefs/Execute;->setEnvironment([Ljava/lang/String;)V

    .line 336
    :try_start_0
    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->executeToString(Lorg/apache/tools/ant/taskdefs/Execute;)Ljava/lang/String;

    move-result-object p1

    .line 338
    invoke-virtual {p0, p1, v3}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->log(Ljava/lang/String;I)V

    .line 339
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Execute;->execute()I

    move-result v1

    .line 340
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "retCode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->log(Ljava/lang/String;I)V

    .line 342
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->failOnError:Z

    if-eqz v2, :cond_c

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Execute;->isFailure(I)Z

    move-result v2

    if-nez v2, :cond_8

    goto/16 :goto_2

    .line 343
    :cond_8
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "cvs exited with error code "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    sget-object v1, Lorg/apache/tools/ant/util/StringUtils;->LINE_SEP:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "Command line was ["

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "]"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {v2, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 365
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->failOnError:Z

    if-nez v1, :cond_9

    .line 368
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v4}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->log(Ljava/lang/String;I)V

    goto :goto_2

    .line 366
    :cond_9
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v0

    :catch_1
    move-exception p1

    .line 356
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->failOnError:Z

    if-nez v1, :cond_b

    .line 359
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildException;->getException()Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_a

    goto :goto_1

    :cond_a
    move-object p1, v1

    .line 363
    :goto_1
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v4}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->log(Ljava/lang/String;I)V

    goto :goto_2

    .line 357
    :cond_b
    throw p1

    :catch_2
    move-exception p1

    .line 351
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->failOnError:Z

    if-nez v1, :cond_d

    .line 354
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v4}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->log(Ljava/lang/String;I)V

    :cond_c
    :goto_2
    return-void

    .line 352
    :cond_d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public setAppend(Z)V
    .locals 0

    .line 718
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->append:Z

    return-void
.end method

.method public setCommand(Ljava/lang/String;)V
    .locals 0

    .line 655
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->command:Ljava/lang/String;

    return-void
.end method

.method public setCompression(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 828
    :goto_0
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->setCompressionLevel(I)V

    return-void
.end method

.method public setCompressionLevel(I)V
    .locals 0

    .line 818
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->compression:I

    return-void
.end method

.method public setCvsRoot(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 470
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 475
    :cond_0
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsRoot:Ljava/lang/String;

    return-void
.end method

.method public setCvsRsh(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 495
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 500
    :cond_0
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsRsh:Ljava/lang/String;

    return-void
.end method

.method public setDate(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 640
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const-string v0, "-D"

    .line 641
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->addCommandArgument(Ljava/lang/String;)V

    .line 642
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->addCommandArgument(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setDest(Ljava/io/File;)V
    .locals 0

    .line 558
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->dest:Ljava/io/File;

    return-void
.end method

.method public setError(Ljava/io/File;)V
    .locals 0

    .line 710
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->error:Ljava/io/File;

    return-void
.end method

.method protected setErrorStream(Ljava/io/OutputStream;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->errorStream:Ljava/io/OutputStream;

    return-void
.end method

.method public setExecuteStreamHandler(Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->executeStreamHandler:Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;

    return-void
.end method

.method public setFailOnError(Z)V
    .locals 0

    .line 729
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->failOnError:Z

    return-void
.end method

.method public setNoexec(Z)V
    .locals 0

    .line 693
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->noexec:Z

    return-void
.end method

.method public setOutput(Ljava/io/File;)V
    .locals 0

    .line 701
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->output:Ljava/io/File;

    return-void
.end method

.method protected setOutputStream(Ljava/io/OutputStream;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->outputStream:Ljava/io/OutputStream;

    return-void
.end method

.method public setPackage(Ljava/lang/String;)V
    .locals 0

    .line 577
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->cvsPackage:Ljava/lang/String;

    return-void
.end method

.method public setPassfile(Ljava/io/File;)V
    .locals 0

    .line 536
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->passFile:Ljava/io/File;

    return-void
.end method

.method public setPort(I)V
    .locals 0

    .line 518
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->port:I

    return-void
.end method

.method public setQuiet(Z)V
    .locals 0

    .line 674
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->quiet:Z

    return-void
.end method

.method public setReallyquiet(Z)V
    .locals 0

    .line 683
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->reallyquiet:Z

    return-void
.end method

.method public setTag(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 604
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 605
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->tag:Ljava/lang/String;

    .line 606
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "-r"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/AbstractCvsTask;->addCommandArgument(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
