.class public Lorg/apache/tools/ant/taskdefs/Chmod;
.super Lorg/apache/tools/ant/taskdefs/ExecuteOn;
.source "Chmod.java"


# instance fields
.field private defaultSet:Lorg/apache/tools/ant/types/FileSet;

.field private defaultSetDefined:Z

.field private havePerm:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/ExecuteOn;-><init>()V

    .line 41
    new-instance v0, Lorg/apache/tools/ant/types/FileSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/FileSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    .line 43
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->havePerm:Z

    const-string v0, "chmod"

    .line 49
    invoke-super {p0, v0}, Lorg/apache/tools/ant/taskdefs/ExecuteOn;->setExecutable(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 50
    invoke-super {p0, v0}, Lorg/apache/tools/ant/taskdefs/ExecuteOn;->setParallel(Z)V

    .line 51
    invoke-super {p0, v0}, Lorg/apache/tools/ant/taskdefs/ExecuteOn;->setSkipEmptyFilesets(Z)V

    return-void
.end method


# virtual methods
.method protected checkConfiguration()V
    .locals 3

    .line 157
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->havePerm:Z

    if-eqz v0, :cond_1

    .line 162
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FileSet;->getDir(Lorg/apache/tools/ant/Project;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 163
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Chmod;->addFileset(Lorg/apache/tools/ant/types/FileSet;)V

    .line 165
    :cond_0
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/ExecuteOn;->checkConfiguration()V

    return-void

    .line 158
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Required attribute perm not set in chmod"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public createExclude()Lorg/apache/tools/ant/types/PatternSet$NameEntry;
    .locals 1

    const/4 v0, 0x1

    .line 106
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    .line 107
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/FileSet;->createExclude()Lorg/apache/tools/ant/types/PatternSet$NameEntry;

    move-result-object v0

    return-object v0
.end method

.method public createInclude()Lorg/apache/tools/ant/types/PatternSet$NameEntry;
    .locals 1

    const/4 v0, 0x1

    .line 97
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    .line 98
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/FileSet;->createInclude()Lorg/apache/tools/ant/types/PatternSet$NameEntry;

    move-result-object v0

    return-object v0
.end method

.method public createPatternSet()Lorg/apache/tools/ant/types/PatternSet;
    .locals 1

    const/4 v0, 0x1

    .line 115
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    .line 116
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/FileSet;->createPatternSet()Lorg/apache/tools/ant/types/PatternSet;

    move-result-object v0

    return-object v0
.end method

.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 179
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FileSet;->getDir(Lorg/apache/tools/ant/Project;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 187
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->isValidOs()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 189
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->prepareExec()Lorg/apache/tools/ant/taskdefs/Execute;

    move-result-object v0

    .line 190
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->cmdl:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Commandline;

    .line 191
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v2

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/types/FileSet;->getDir(Lorg/apache/tools/ant/Project;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 194
    :try_start_0
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->getCommandline()[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Execute;->setCommandline([Ljava/lang/String;)V

    .line 195
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Chmod;->runExecute(Lorg/apache/tools/ant/taskdefs/Execute;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 184
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->logFlush()V

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 197
    :try_start_1
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Execute failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v3

    invoke-direct {v1, v2, v0, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 184
    :goto_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->logFlush()V

    .line 200
    throw v0

    .line 181
    :cond_1
    :goto_1
    :try_start_2
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/ExecuteOn;->execute()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 203
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FileSet;->getDir(Lorg/apache/tools/ant/Project;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 184
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->filesets:Ljava/util/Vector;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_2
    :goto_2
    return-void

    :catchall_1
    move-exception v0

    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/FileSet;->getDir(Lorg/apache/tools/ant/Project;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->filesets:Ljava/util/Vector;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    .line 183
    :cond_3
    throw v0
.end method

.method protected isValidOs()Z
    .locals 1

    const-string v0, "unix"

    .line 257
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/ExecuteOn;->isValidOs()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setAddsourcefile(Z)V
    .locals 2

    .line 247
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getTaskType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " doesn\'t support the addsourcefile attribute"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw p1
.end method

.method public setCommand(Lorg/apache/tools/ant/types/Commandline;)V
    .locals 2

    .line 225
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getTaskType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " doesn\'t support the command attribute"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw p1
.end method

.method public setDefaultexcludes(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 149
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    .line 150
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/FileSet;->setDefaultexcludes(Z)V

    return-void
.end method

.method public setDir(Ljava/io/File;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/FileSet;->setDir(Ljava/io/File;)V

    return-void
.end method

.method public setExcludes(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 137
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    .line 138
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/FileSet;->setExcludes(Ljava/lang/String;)V

    return-void
.end method

.method public setExecutable(Ljava/lang/String;)V
    .locals 2

    .line 213
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getTaskType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " doesn\'t support the executable attribute"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw p1
.end method

.method public setFile(Ljava/io/File;)V
    .locals 1

    .line 70
    new-instance v0, Lorg/apache/tools/ant/types/FileSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/FileSet;-><init>()V

    .line 71
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/FileSet;->setFile(Ljava/io/File;)V

    .line 72
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Chmod;->addFileset(Lorg/apache/tools/ant/types/FileSet;)V

    return-void
.end method

.method public setIncludes(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 126
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSetDefined:Z

    .line 127
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/FileSet;->setIncludes(Ljava/lang/String;)V

    return-void
.end method

.method public setPerm(Ljava/lang/String;)V
    .locals 1

    .line 88
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->createArg()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 89
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->havePerm:Z

    return-void
.end method

.method public setProject(Lorg/apache/tools/ant/Project;)V
    .locals 1

    .line 61
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/ExecuteOn;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 62
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Chmod;->defaultSet:Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/FileSet;->setProject(Lorg/apache/tools/ant/Project;)V

    return-void
.end method

.method public setSkipEmptyFilesets(Z)V
    .locals 2

    .line 236
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getTaskType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " doesn\'t support the skipemptyfileset attribute"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Chmod;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw p1
.end method
