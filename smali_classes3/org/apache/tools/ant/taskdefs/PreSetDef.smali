.class public Lorg/apache/tools/ant/taskdefs/PreSetDef;
.super Lorg/apache/tools/ant/taskdefs/AntlibDefinition;
.source "PreSetDef.java"

# interfaces
.implements Lorg/apache/tools/ant/TaskContainer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;
    }
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field private nestedTask:Lorg/apache/tools/ant/UnknownElement;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/AntlibDefinition;-><init>()V

    return-void
.end method


# virtual methods
.method public addTask(Lorg/apache/tools/ant/Task;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    if-nez v0, :cond_1

    .line 63
    instance-of v0, p1, Lorg/apache/tools/ant/UnknownElement;

    if-eqz v0, :cond_0

    .line 67
    check-cast p1, Lorg/apache/tools/ant/UnknownElement;

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    return-void

    .line 64
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "addTask called with a task that is not an unknown element"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 61
    :cond_1
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Only one nested element allowed"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public execute()V
    .locals 4

    .line 75
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    if-eqz v0, :cond_2

    .line 78
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 81
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PreSetDef;->getURI()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/apache/tools/ant/ProjectHelper;->genComponentName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    .line 83
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PreSetDef;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object v0

    .line 86
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {v1}, Lorg/apache/tools/ant/UnknownElement;->getNamespace()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {v2}, Lorg/apache/tools/ant/UnknownElement;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/apache/tools/ant/ProjectHelper;->genComponentName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 89
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/ComponentHelper;->getDefinition(Ljava/lang/String;)Lorg/apache/tools/ant/AntTypeDefinition;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 94
    new-instance v1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    invoke-direct {v1, v2, v3}, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;-><init>(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/UnknownElement;)V

    .line 96
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->setName(Ljava/lang/String;)V

    .line 98
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/ComponentHelper;->addDataTypeDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)V

    .line 99
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "defining preset "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/PreSetDef;->log(Ljava/lang/String;I)V

    return-void

    .line 91
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Unable to find typedef "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 79
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Name not specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 76
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Missing nested element"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    return-void
.end method
