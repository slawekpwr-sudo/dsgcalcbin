.class public Lorg/apache/tools/ant/taskdefs/Nice;
.super Lorg/apache/tools/ant/Task;
.source "Nice.java"


# instance fields
.field private currentPriority:Ljava/lang/String;

.field private newPriority:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 59
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Ljava/lang/Thread;->getPriority()I

    move-result v1

    .line 61
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Nice;->currentPriority:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 62
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 63
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Nice;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Nice;->currentPriority:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    :cond_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Nice;->newPriority:Ljava/lang/Integer;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v1, v2, :cond_1

    .line 68
    :try_start_0
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Nice;->newPriority:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 74
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    const-string v2, "Priority out of range"

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_1
    const/4 v0, 0x1

    const-string v1, "Unable to set new priority -a security manager is in the way"

    .line 71
    invoke-virtual {p0, v1, v0}, Lorg/apache/tools/ant/taskdefs/Nice;->log(Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setCurrentPriority(Ljava/lang/String;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Nice;->currentPriority:Ljava/lang/String;

    return-void
.end method

.method public setNewPriority(I)V
    .locals 1

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/16 v0, 0xa

    if-gt p1, v0, :cond_0

    .line 96
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Nice;->newPriority:Ljava/lang/Integer;

    return-void

    .line 94
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "The thread priority is out of the range 1-10"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
