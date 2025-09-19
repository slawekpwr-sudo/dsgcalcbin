.class public abstract Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;
.super Lorg/apache/tools/ant/Task;
.source "AbstractJarSignerTask.java"


# static fields
.field public static final ERROR_NO_SOURCE:Ljava/lang/String; = "jar must be set through jar attribute or nested filesets"

.field protected static final JARSIGNER_COMMAND:Ljava/lang/String; = "jarsigner"


# instance fields
.field protected alias:Ljava/lang/String;

.field protected filesets:Ljava/util/Vector;

.field protected jar:Ljava/io/File;

.field protected keypass:Ljava/lang/String;

.field protected keystore:Ljava/lang/String;

.field protected maxMemory:Ljava/lang/String;

.field private path:Lorg/apache/tools/ant/types/Path;

.field private redirector:Lorg/apache/tools/ant/types/RedirectorElement;

.field protected storepass:Ljava/lang/String;

.field protected storetype:Ljava/lang/String;

.field private sysProperties:Lorg/apache/tools/ant/types/Environment;

.field protected verbose:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 75
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->filesets:Ljava/util/Vector;

    .line 91
    new-instance v0, Lorg/apache/tools/ant/types/Environment;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Environment;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->sysProperties:Lorg/apache/tools/ant/types/Environment;

    const/4 v0, 0x0

    .line 104
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->path:Lorg/apache/tools/ant/types/Path;

    return-void
.end method

.method private createRedirector()Lorg/apache/tools/ant/types/RedirectorElement;
    .locals 4

    .line 232
    new-instance v0, Lorg/apache/tools/ant/types/RedirectorElement;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/RedirectorElement;-><init>()V

    .line 233
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->storepass:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 234
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/16 v1, 0xa

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 235
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->keypass:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 236
    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 238
    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/RedirectorElement;->setInputString(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 239
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/RedirectorElement;->setLogInputString(Z)V

    :cond_1
    return-object v0
.end method


# virtual methods
.method public addFileset(Lorg/apache/tools/ant/types/FileSet;)V
    .locals 1

    .line 186
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->filesets:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addSysproperty(Lorg/apache/tools/ant/types/Environment$Variable;)V
    .locals 1

    .line 195
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->sysProperties:Lorg/apache/tools/ant/types/Environment;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Environment;->addVariable(Lorg/apache/tools/ant/types/Environment$Variable;)V

    return-void
.end method

.method protected addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V
    .locals 0

    .line 377
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->createArg()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method protected beginExecution()V
    .locals 1

    .line 216
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->createRedirector()Lorg/apache/tools/ant/types/RedirectorElement;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->redirector:Lorg/apache/tools/ant/types/RedirectorElement;

    return-void
.end method

.method protected bindToKeystore(Lorg/apache/tools/ant/taskdefs/ExecTask;)V
    .locals 2

    .line 292
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->keystore:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v0, "-keystore"

    .line 294
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 296
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->keystore:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->resolveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 297
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 298
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 301
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->keystore:Ljava/lang/String;

    .line 303
    :goto_0
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 305
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->storetype:Ljava/lang/String;

    if-eqz v0, :cond_2

    const-string v0, "-storetype"

    .line 306
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 307
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->storetype:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method protected createJarSigner()Lorg/apache/tools/ant/taskdefs/ExecTask;
    .locals 3

    .line 317
    new-instance v0, Lorg/apache/tools/ant/taskdefs/ExecTask;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/ExecTask;-><init>(Lorg/apache/tools/ant/Task;)V

    const-string v1, "jarsigner"

    .line 318
    invoke-static {v1}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJdkExecutable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/ExecTask;->setExecutable(Ljava/lang/String;)V

    .line 319
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->setTaskType(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 320
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->setFailonerror(Z)V

    .line 321
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->redirector:Lorg/apache/tools/ant/types/RedirectorElement;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/ExecTask;->addConfiguredRedirector(Lorg/apache/tools/ant/types/RedirectorElement;)V

    return-object v0
.end method

.method public createPath()Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 205
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->path:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 206
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->path:Lorg/apache/tools/ant/types/Path;

    .line 208
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->path:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method protected createUnifiedSourcePath()Lorg/apache/tools/ant/types/Path;
    .locals 3

    .line 353
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->path:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Path;

    .line 354
    :goto_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->createUnifiedSources()Ljava/util/Vector;

    move-result-object v1

    .line 355
    invoke-virtual {v1}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .line 356
    :goto_1
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 357
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/types/FileSet;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/Path;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    goto :goto_1

    :cond_1
    return-object v0
.end method

.method protected createUnifiedSources()Ljava/util/Vector;
    .locals 3

    .line 331
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->filesets:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Vector;

    .line 332
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->jar:Ljava/io/File;

    if-eqz v1, :cond_0

    .line 336
    new-instance v1, Lorg/apache/tools/ant/types/FileSet;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/FileSet;-><init>()V

    .line 337
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/FileSet;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 338
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->jar:Ljava/io/File;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/FileSet;->setFile(Ljava/io/File;)V

    .line 339
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->jar:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/FileSet;->setDir(Ljava/io/File;)V

    .line 340
    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object v0
.end method

.method protected declareSysProperty(Lorg/apache/tools/ant/taskdefs/ExecTask;Lorg/apache/tools/ant/types/Environment$Variable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 283
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "-J-D"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Lorg/apache/tools/ant/types/Environment$Variable;->getContent()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    return-void
.end method

.method protected endExecution()V
    .locals 1

    const/4 v0, 0x0

    .line 223
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->redirector:Lorg/apache/tools/ant/types/RedirectorElement;

    return-void
.end method

.method public getRedirector()Lorg/apache/tools/ant/types/RedirectorElement;
    .locals 1

    .line 250
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->redirector:Lorg/apache/tools/ant/types/RedirectorElement;

    return-object v0
.end method

.method protected hasResources()Z
    .locals 1

    .line 368
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->path:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->filesets:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public setAlias(Ljava/lang/String;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->alias:Ljava/lang/String;

    return-void
.end method

.method protected setCommonOptions(Lorg/apache/tools/ant/taskdefs/ExecTask;)V
    .locals 2

    .line 258
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->maxMemory:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 259
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "-J-Xmx"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->maxMemory:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 262
    :cond_0
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->verbose:Z

    if-eqz v0, :cond_1

    const-string v0, "-verbose"

    .line 263
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 267
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->sysProperties:Lorg/apache/tools/ant/types/Environment;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Environment;->getVariablesVector()Ljava/util/Vector;

    move-result-object v0

    .line 268
    invoke-virtual {v0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 269
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 270
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Environment$Variable;

    .line 271
    invoke-virtual {p0, p1, v1}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->declareSysProperty(Lorg/apache/tools/ant/taskdefs/ExecTask;Lorg/apache/tools/ant/types/Environment$Variable;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public setJar(Ljava/io/File;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->jar:Ljava/io/File;

    return-void
.end method

.method public setKeypass(Ljava/lang/String;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->keypass:Ljava/lang/String;

    return-void
.end method

.method public setKeystore(Ljava/lang/String;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->keystore:Ljava/lang/String;

    return-void
.end method

.method public setMaxmemory(Ljava/lang/String;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->maxMemory:Ljava/lang/String;

    return-void
.end method

.method public setStorepass(Ljava/lang/String;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->storepass:Ljava/lang/String;

    return-void
.end method

.method public setStoretype(Ljava/lang/String;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->storetype:Ljava/lang/String;

    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 176
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->verbose:Z

    return-void
.end method
