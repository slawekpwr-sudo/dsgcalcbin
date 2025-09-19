.class public Lorg/apache/tools/ant/taskdefs/ExecTask;
.super Lorg/apache/tools/ant/Task;
.source "ExecTask.java"


# static fields
.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;


# instance fields
.field protected cmdl:Lorg/apache/tools/ant/types/Commandline;

.field private dir:Ljava/io/File;

.field private env:Lorg/apache/tools/ant/types/Environment;

.field private error:Ljava/io/File;

.field private executable:Ljava/lang/String;

.field private failIfExecFails:Z

.field protected failOnError:Z

.field private incompatibleWithSpawn:Z

.field private input:Ljava/io/File;

.field private inputString:Ljava/lang/String;

.field protected newEnvironment:Z

.field private os:Ljava/lang/String;

.field private osFamily:Ljava/lang/String;

.field private output:Ljava/io/File;

.field protected redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

.field protected redirectorElement:Lorg/apache/tools/ant/types/RedirectorElement;

.field private resolveExecutable:Z

.field private resultProperty:Ljava/lang/String;

.field private searchPath:Z

.field private spawn:Z

.field private timeout:Ljava/lang/Long;

.field private vmLauncher:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/ExecTask;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 87
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->failOnError:Z

    .line 54
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->newEnvironment:Z

    const/4 v1, 0x0

    .line 55
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->timeout:Ljava/lang/Long;

    .line 56
    new-instance v1, Lorg/apache/tools/ant/types/Environment;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/Environment;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->env:Lorg/apache/tools/ant/types/Environment;

    .line 57
    new-instance v1, Lorg/apache/tools/ant/types/Commandline;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/Commandline;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->cmdl:Lorg/apache/tools/ant/types/Commandline;

    const/4 v1, 0x1

    .line 59
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->failIfExecFails:Z

    .line 61
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->resolveExecutable:Z

    .line 62
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->searchPath:Z

    .line 63
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->spawn:Z

    .line 64
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    .line 72
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Redirector;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Redirector;-><init>(Lorg/apache/tools/ant/Task;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    .line 80
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->vmLauncher:Z

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/Task;)V
    .locals 2

    .line 96
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->failOnError:Z

    .line 54
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->newEnvironment:Z

    const/4 v1, 0x0

    .line 55
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->timeout:Ljava/lang/Long;

    .line 56
    new-instance v1, Lorg/apache/tools/ant/types/Environment;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/Environment;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->env:Lorg/apache/tools/ant/types/Environment;

    .line 57
    new-instance v1, Lorg/apache/tools/ant/types/Commandline;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/Commandline;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->cmdl:Lorg/apache/tools/ant/types/Commandline;

    const/4 v1, 0x1

    .line 59
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->failIfExecFails:Z

    .line 61
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->resolveExecutable:Z

    .line 62
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->searchPath:Z

    .line 63
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->spawn:Z

    .line 64
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    .line 72
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Redirector;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Redirector;-><init>(Lorg/apache/tools/ant/Task;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    .line 80
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->vmLauncher:Z

    .line 97
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->bindToOwner(Lorg/apache/tools/ant/Task;)V

    return-void
.end method

.method private getPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x5

    .line 711
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private isPath(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "PATH="

    .line 706
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Path="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method


# virtual methods
.method public addConfiguredRedirector(Lorg/apache/tools/ant/types/RedirectorElement;)V
    .locals 1

    .line 383
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirectorElement:Lorg/apache/tools/ant/types/RedirectorElement;

    if-nez v0, :cond_0

    .line 386
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirectorElement:Lorg/apache/tools/ant/types/RedirectorElement;

    const/4 p1, 0x1

    .line 387
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void

    .line 384
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "cannot have > 1 nested <redirector>s"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addEnv(Lorg/apache/tools/ant/types/Environment$Variable;)V
    .locals 1

    .line 312
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->env:Lorg/apache/tools/ant/types/Environment;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Environment;->addVariable(Lorg/apache/tools/ant/types/Environment$Variable;)V

    return-void
.end method

.method protected checkConfiguration()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 498
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->cmdl:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->getExecutable()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 501
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 502
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "The directory "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v2, " does not exist"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 504
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 505
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v2, " is not a directory"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 507
    :cond_3
    :goto_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->spawn:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    if-nez v0, :cond_4

    goto :goto_2

    .line 508
    :cond_4
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "spawn does not allow attributes related to input, output, error, result"

    invoke-virtual {v0, v2, v1}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 510
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    const-string v2, "spawn also does not allow timeout"

    invoke-virtual {v0, v2, v1}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 511
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    const-string v2, "finally, spawn is not compatible with a nested I/O <redirector>"

    invoke-virtual {v0, v2, v1}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 513
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "You have used an attribute or nested element which is not compatible with spawn"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 516
    :cond_5
    :goto_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->setupRedirector()V

    return-void

    .line 499
    :cond_6
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "no executable specified"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public createArg()Lorg/apache/tools/ant/types/Commandline$Argument;
    .locals 1

    .line 321
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->cmdl:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    return-object v0
.end method

.method protected createHandler()Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 684
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Redirector;->createHandler()Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;

    move-result-object v0

    return-object v0
.end method

.method protected createWatchdog()Lorg/apache/tools/ant/taskdefs/ExecuteWatchdog;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 695
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->timeout:Ljava/lang/Long;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Lorg/apache/tools/ant/taskdefs/ExecuteWatchdog;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Lorg/apache/tools/ant/taskdefs/ExecuteWatchdog;-><init>(J)V

    move-object v0, v1

    :goto_0
    return-object v0
.end method

.method public execute()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 480
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->isValidOs()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 483
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    .line 484
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->cmdl:Lorg/apache/tools/ant/types/Commandline;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->executable:Ljava/lang/String;

    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->searchPath:Z

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/ExecTask;->resolveExecutable(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline;->setExecutable(Ljava/lang/String;)V

    .line 485
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->checkConfiguration()V

    .line 487
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->prepareExec()Lorg/apache/tools/ant/taskdefs/Execute;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->runExec(Lorg/apache/tools/ant/taskdefs/Execute;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 489
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    return-void

    :catchall_0
    move-exception v1

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    throw v1
.end method

.method public getResolveExecutable()Z
    .locals 1

    .line 303
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->resolveExecutable:Z

    return v0
.end method

.method protected isValidOs()Z
    .locals 5

    .line 548
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->osFamily:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    invoke-static {v0, v2, v2, v2}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isOs(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "os.name"

    .line 554
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 555
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Current OS is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/ExecTask;->log(Ljava/lang/String;I)V

    .line 556
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->os:Ljava/lang/String;

    if-eqz v2, :cond_1

    invoke-virtual {v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_1

    .line 558
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "This OS, "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, " was not found in the specified list of valid OSes: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->os:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v3}, Lorg/apache/tools/ant/taskdefs/ExecTask;->log(Ljava/lang/String;I)V

    return v1

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method protected logFlush()V
    .locals 0

    return-void
.end method

.method protected maybeSetResultPropertyValue(I)V
    .locals 2

    .line 344
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->resultProperty:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 345
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    .line 346
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->resultProperty:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected prepareExec()Lorg/apache/tools/ant/taskdefs/Execute;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 585
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 586
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    .line 588
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirectorElement:Lorg/apache/tools/ant/types/RedirectorElement;

    if-eqz v0, :cond_1

    .line 589
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/RedirectorElement;->configure(Lorg/apache/tools/ant/taskdefs/Redirector;)V

    .line 591
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Execute;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->createHandler()Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->createWatchdog()Lorg/apache/tools/ant/taskdefs/ExecuteWatchdog;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Execute;-><init>(Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;Lorg/apache/tools/ant/taskdefs/ExecuteWatchdog;)V

    .line 592
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Execute;->setAntRun(Lorg/apache/tools/ant/Project;)V

    .line 593
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Execute;->setWorkingDirectory(Ljava/io/File;)V

    .line 594
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->vmLauncher:Z

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Execute;->setVMLauncher(Z)V

    .line 595
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->spawn:Z

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Execute;->setSpawn(Z)V

    .line 596
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->env:Lorg/apache/tools/ant/types/Environment;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Environment;->getVariables()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    .line 598
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_2

    .line 599
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Setting environment variable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    aget-object v4, v1, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {p0, v3, v4}, Lorg/apache/tools/ant/taskdefs/ExecTask;->log(Ljava/lang/String;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 603
    :cond_2
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->newEnvironment:Z

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/Execute;->setNewenvironment(Z)V

    .line 604
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Execute;->setEnvironment([Ljava/lang/String;)V

    return-object v0
.end method

.method protected resolveExecutable(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 4

    .line 414
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->resolveExecutable:Z

    if-nez v0, :cond_0

    return-object p1

    .line 418
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Project;->resolveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 419
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 420
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 423
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    if-eqz v0, :cond_2

    .line 424
    sget-object v1, Lorg/apache/tools/ant/taskdefs/ExecTask;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v1, v0, p1}, Lorg/apache/tools/ant/util/FileUtils;->resolveFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 425
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 426
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    if-eqz p2, :cond_8

    const/4 p2, 0x0

    .line 432
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->env:Lorg/apache/tools/ant/types/Environment;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Environment;->getVariables()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const/4 v2, 0x0

    .line 434
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_4

    .line 435
    aget-object v3, v0, v2

    invoke-direct {p0, v3}, Lorg/apache/tools/ant/taskdefs/ExecTask;->isPath(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 436
    new-instance p2, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    aget-object v0, v0, v2

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v3, v0}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    if-nez p2, :cond_6

    .line 442
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/Execute;->getProcEnvironment()Ljava/util/Vector;

    move-result-object v0

    .line 443
    invoke-virtual {v0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 444
    :cond_5
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 445
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 446
    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/ExecTask;->isPath(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 447
    new-instance p2, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p2, v0, v2}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/String;)V

    :cond_6
    if-eqz p2, :cond_8

    .line 453
    invoke-virtual {p2}, Lorg/apache/tools/ant/types/Path;->list()[Ljava/lang/String;

    move-result-object p2

    .line 454
    :goto_2
    array-length v0, p2

    if-ge v1, v0, :cond_8

    .line 455
    sget-object v0, Lorg/apache/tools/ant/taskdefs/ExecTask;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    new-instance v2, Ljava/io/File;

    aget-object v3, p2, v1

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, p1}, Lorg/apache/tools/ant/util/FileUtils;->resolveFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 457
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 458
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_8
    return-object p1
.end method

.method protected runExec(Lorg/apache/tools/ant/taskdefs/Execute;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 658
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->cmdl:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->describeCommand()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->log(Ljava/lang/String;I)V

    .line 660
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->cmdl:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->getCommandline()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/taskdefs/Execute;->setCommandline([Ljava/lang/String;)V

    .line 662
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->runExecute(Lorg/apache/tools/ant/taskdefs/Execute;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 672
    :goto_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->logFlush()V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 664
    :try_start_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->failIfExecFails:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v1, "Execute failed: "

    if-nez v0, :cond_0

    .line 668
    :try_start_2
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->log(Ljava/lang/String;I)V

    goto :goto_0

    :goto_1
    return-void

    .line 665
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, p1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 672
    :goto_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->logFlush()V

    throw p1
.end method

.method protected final runExecute(Lorg/apache/tools/ant/taskdefs/Execute;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 620
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->spawn:Z

    if-nez v0, :cond_3

    .line 621
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Execute;->execute()I

    move-result v0

    .line 624
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Execute;->killedProcess()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "Timeout: killed the sub-process"

    .line 626
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->failOnError:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 629
    invoke-virtual {p0, p1, v1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 627
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 632
    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->maybeSetResultPropertyValue(I)V

    .line 633
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Redirector;->complete()V

    .line 634
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Execute;->isFailure(I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 635
    iget-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->failOnError:Z

    if-nez p1, :cond_2

    .line 639
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Result: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->log(Ljava/lang/String;I)V

    goto :goto_1

    .line 636
    :cond_2
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getTaskType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " returned: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw p1

    .line 643
    :cond_3
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Execute;->spawn()V

    :cond_4
    :goto_1
    return-void
.end method

.method public setAppend(Z)V
    .locals 1

    .line 372
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Redirector;->setAppend(Z)V

    const/4 p1, 0x1

    .line 373
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void
.end method

.method public setCommand(Lorg/apache/tools/ant/types/Commandline;)V
    .locals 2

    const-string v0, "The command attribute is deprecated.\nPlease use the executable attribute and nested arg elements."

    const/4 v1, 0x1

    .line 163
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->log(Ljava/lang/String;I)V

    .line 166
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->cmdl:Lorg/apache/tools/ant/types/Commandline;

    return-void
.end method

.method public setDir(Ljava/io/File;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->dir:Ljava/io/File;

    return-void
.end method

.method public setError(Ljava/io/File;)V
    .locals 0

    .line 227
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->error:Ljava/io/File;

    const/4 p1, 0x1

    .line 228
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void
.end method

.method public setErrorProperty(Ljava/lang/String;)V
    .locals 1

    .line 251
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Redirector;->setErrorProperty(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 252
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void
.end method

.method public setExecutable(Ljava/lang/String;)V
    .locals 1

    .line 137
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->executable:Ljava/lang/String;

    .line 138
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->cmdl:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Commandline;->setExecutable(Ljava/lang/String;)V

    return-void
.end method

.method public setFailIfExecutionFails(Z)V
    .locals 0

    .line 359
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->failIfExecFails:Z

    const/4 p1, 0x1

    .line 360
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void
.end method

.method public setFailonerror(Z)V
    .locals 1

    .line 261
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->failOnError:Z

    .line 262
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    or-int/2addr p1, v0

    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void
.end method

.method public setInput(Ljava/io/File;)V
    .locals 1

    .line 186
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->inputString:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 190
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->input:Ljava/io/File;

    const/4 p1, 0x1

    .line 191
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void

    .line 187
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "The \"input\" and \"inputstring\" attributes cannot both be specified"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setInputString(Ljava/lang/String;)V
    .locals 1

    .line 200
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->input:Ljava/io/File;

    if-nez v0, :cond_0

    .line 204
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->inputString:Ljava/lang/String;

    const/4 p1, 0x1

    .line 205
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void

    .line 201
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "The \"input\" and \"inputstring\" attributes cannot both be specified"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setLogError(Z)V
    .locals 1

    .line 215
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Redirector;->setLogError(Z)V

    .line 216
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    or-int/2addr p1, v0

    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void
.end method

.method public setNewenvironment(Z)V
    .locals 0

    .line 272
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->newEnvironment:Z

    return-void
.end method

.method public setOs(Ljava/lang/String;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->os:Ljava/lang/String;

    return-void
.end method

.method public setOsFamily(Ljava/lang/String;)V
    .locals 1

    .line 396
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->osFamily:Ljava/lang/String;

    return-void
.end method

.method public setOutput(Ljava/io/File;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->output:Ljava/io/File;

    const/4 p1, 0x1

    .line 177
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void
.end method

.method public setOutputproperty(Ljava/lang/String;)V
    .locals 1

    .line 238
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Redirector;->setOutputProperty(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 239
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void
.end method

.method public setResolveExecutable(Z)V
    .locals 0

    .line 282
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->resolveExecutable:Z

    return-void
.end method

.method public setResultProperty(Ljava/lang/String;)V
    .locals 0

    .line 333
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->resultProperty:Ljava/lang/String;

    const/4 p1, 0x1

    .line 334
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void
.end method

.method public setSearchPath(Z)V
    .locals 0

    .line 292
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->searchPath:Z

    return-void
.end method

.method public setSpawn(Z)V
    .locals 0

    .line 107
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->spawn:Z

    return-void
.end method

.method public setTimeout(Ljava/lang/Integer;)V
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 128
    :cond_0
    new-instance v0, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-long v1, p1

    invoke-direct {v0, v1, v2}, Ljava/lang/Long;-><init>(J)V

    move-object p1, v0

    :goto_0
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->setTimeout(Ljava/lang/Long;)V

    return-void
.end method

.method public setTimeout(Ljava/lang/Long;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->timeout:Ljava/lang/Long;

    const/4 p1, 0x1

    .line 119
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->incompatibleWithSpawn:Z

    return-void
.end method

.method public setVMLauncher(Z)V
    .locals 0

    .line 573
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->vmLauncher:Z

    return-void
.end method

.method protected setupRedirector()V
    .locals 2

    .line 523
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->input:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Redirector;->setInput(Ljava/io/File;)V

    .line 524
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->inputString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Redirector;->setInputString(Ljava/lang/String;)V

    .line 525
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->output:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Redirector;->setOutput(Ljava/io/File;)V

    .line 526
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->redirector:Lorg/apache/tools/ant/taskdefs/Redirector;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecTask;->error:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Redirector;->setError(Ljava/io/File;)V

    return-void
.end method
