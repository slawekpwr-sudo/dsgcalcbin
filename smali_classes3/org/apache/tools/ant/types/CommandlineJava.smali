.class public Lorg/apache/tools/ant/types/CommandlineJava;
.super Ljava/lang/Object;
.source "CommandlineJava.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;
    }
.end annotation


# instance fields
.field private assertions:Lorg/apache/tools/ant/types/Assertions;

.field private bootclasspath:Lorg/apache/tools/ant/types/Path;

.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private cloneVm:Z

.field private executeJar:Z

.field private javaCommand:Lorg/apache/tools/ant/types/Commandline;

.field private maxMemory:Ljava/lang/String;

.field private sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

.field private vmCommand:Lorg/apache/tools/ant/types/Commandline;

.field private vmVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 228
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lorg/apache/tools/ant/types/Commandline;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Commandline;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->vmCommand:Lorg/apache/tools/ant/types/Commandline;

    .line 48
    new-instance v0, Lorg/apache/tools/ant/types/Commandline;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Commandline;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    .line 52
    new-instance v0, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    const/4 v0, 0x0

    .line 53
    iput-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 54
    iput-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->bootclasspath:Lorg/apache/tools/ant/types/Path;

    .line 56
    iput-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->maxMemory:Ljava/lang/String;

    .line 60
    iput-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->assertions:Lorg/apache/tools/ant/types/Assertions;

    const/4 v0, 0x0

    .line 66
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->executeJar:Z

    .line 72
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->cloneVm:Z

    const-string v0, "java"

    .line 229
    invoke-static {v0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJreExecutable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/CommandlineJava;->setVm(Ljava/lang/String;)V

    .line 230
    invoke-static {}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJavaVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/CommandlineJava;->setVmversion(Ljava/lang/String;)V

    return-void
.end method

.method private addCommandsToList(Ljava/util/ListIterator;)V
    .locals 4

    .line 414
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->getActualVMCommand()Lorg/apache/tools/ant/types/Commandline;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Commandline;->addCommandToList(Ljava/util/ListIterator;)V

    .line 416
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->addDefinitionsToList(Ljava/util/ListIterator;)V

    .line 418
    invoke-direct {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->isCloneVm()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 419
    new-instance v0, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;-><init>()V

    .line 420
    new-instance v1, Lorg/apache/tools/ant/types/PropertySet;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/PropertySet;-><init>()V

    .line 421
    new-instance v2, Lorg/apache/tools/ant/types/PropertySet$BuiltinPropertySetName;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/PropertySet$BuiltinPropertySetName;-><init>()V

    const-string v3, "system"

    .line 423
    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/types/PropertySet$BuiltinPropertySetName;->setValue(Ljava/lang/String;)V

    .line 424
    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/PropertySet;->appendBuiltin(Lorg/apache/tools/ant/types/PropertySet$BuiltinPropertySetName;)V

    .line 425
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->addSyspropertyset(Lorg/apache/tools/ant/types/PropertySet;)V

    .line 426
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->addDefinitionsToList(Ljava/util/ListIterator;)V

    :cond_0
    const/4 v0, 0x1

    .line 429
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/types/CommandlineJava;->calculateBootclasspath(Z)Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    .line 430
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 431
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "-Xbootclasspath:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 434
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->haveClasspath()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "-classpath"

    .line 435
    invoke-interface {p1, v0}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 436
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->classpath:Lorg/apache/tools/ant/types/Path;

    const-string v1, "ignore"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Path;->concatSystemClasspath(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 440
    :cond_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->getAssertions()Lorg/apache/tools/ant/types/Assertions;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 441
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->getAssertions()Lorg/apache/tools/ant/types/Assertions;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Assertions;->applyAssertions(Ljava/util/ListIterator;)V

    .line 447
    :cond_3
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->executeJar:Z

    if-eqz v0, :cond_4

    const-string v0, "-jar"

    .line 448
    invoke-interface {p1, v0}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 452
    :cond_4
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Commandline;->addCommandToList(Ljava/util/ListIterator;)V

    return-void
.end method

.method private calculateBootclasspath(Z)Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 672
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->vmVersion:Ljava/lang/String;

    const-string v1, "1.1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 673
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->bootclasspath:Lorg/apache/tools/ant/types/Path;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    const-string p1, "Ignoring bootclasspath as the target VM doesn\'t support it."

    .line 674
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->log(Ljava/lang/String;)V

    goto :goto_1

    .line 678
    :cond_0
    iget-object p1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->bootclasspath:Lorg/apache/tools/ant/types/Path;

    if-eqz p1, :cond_2

    .line 679
    invoke-direct {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->isCloneVm()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "last"

    goto :goto_0

    :cond_1
    const-string v0, "ignore"

    :goto_0
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/Path;->concatSystemBootClasspath(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object p1

    return-object p1

    .line 682
    :cond_2
    invoke-direct {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->isCloneVm()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 683
    sget-object p1, Lorg/apache/tools/ant/types/Path;->systemBootClasspath:Lorg/apache/tools/ant/types/Path;

    return-object p1

    .line 686
    :cond_3
    :goto_1
    new-instance p1, Lorg/apache/tools/ant/types/Path;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    return-object p1
.end method

.method private isCloneVm()Z
    .locals 2

    .line 696
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->cloneVm:Z

    if-nez v0, :cond_1

    const-string v0, "ant.build.clonevm"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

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


# virtual methods
.method public addSysproperties(Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;)V
    .locals 1

    .line 271
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->addSysproperties(Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;)V

    return-void
.end method

.method public addSysproperty(Lorg/apache/tools/ant/types/Environment$Variable;)V
    .locals 1

    .line 254
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->addVariable(Lorg/apache/tools/ant/types/Environment$Variable;)V

    return-void
.end method

.method public addSyspropertyset(Lorg/apache/tools/ant/types/PropertySet;)V
    .locals 1

    .line 262
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->addSyspropertyset(Lorg/apache/tools/ant/types/PropertySet;)V

    return-void
.end method

.method public clearJavaArgs()V
    .locals 1

    .line 634
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->clearArgs()V

    return-void
.end method

.method public clone()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 611
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/CommandlineJava;

    .line 612
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->vmCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Commandline;

    iput-object v1, v0, Lorg/apache/tools/ant/types/CommandlineJava;->vmCommand:Lorg/apache/tools/ant/types/Commandline;

    .line 613
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Commandline;

    iput-object v1, v0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    .line 614
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    iput-object v1, v0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    .line 615
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->classpath:Lorg/apache/tools/ant/types/Path;

    if-eqz v1, :cond_0

    .line 616
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Path;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Path;

    iput-object v1, v0, Lorg/apache/tools/ant/types/CommandlineJava;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 618
    :cond_0
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->bootclasspath:Lorg/apache/tools/ant/types/Path;

    if-eqz v1, :cond_1

    .line 619
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->bootclasspath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Path;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Path;

    iput-object v1, v0, Lorg/apache/tools/ant/types/CommandlineJava;->bootclasspath:Lorg/apache/tools/ant/types/Path;

    .line 621
    :cond_1
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->assertions:Lorg/apache/tools/ant/types/Assertions;

    if-eqz v1, :cond_2

    .line 622
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->assertions:Lorg/apache/tools/ant/types/Assertions;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Assertions;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Assertions;

    iput-object v1, v0, Lorg/apache/tools/ant/types/CommandlineJava;->assertions:Lorg/apache/tools/ant/types/Assertions;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-object v0

    :catch_0
    move-exception v0

    .line 626
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;
    .locals 1

    .line 238
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    return-object v0
.end method

.method public createBootclasspath(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 379
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->bootclasspath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 380
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->bootclasspath:Lorg/apache/tools/ant/types/Path;

    .line 382
    :cond_0
    iget-object p1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->bootclasspath:Lorg/apache/tools/ant/types/Path;

    return-object p1
.end method

.method public createClasspath(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 366
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 367
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 369
    :cond_0
    iget-object p1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->classpath:Lorg/apache/tools/ant/types/Path;

    return-object p1
.end method

.method public createVmArgument()Lorg/apache/tools/ant/types/Commandline$Argument;
    .locals 1

    .line 246
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->vmCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    return-object v0
.end method

.method public describeCommand()Ljava/lang/String;
    .locals 1

    .line 479
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->getCommandline()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/types/Commandline;->describeCommand([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public describeJavaCommand()Ljava/lang/String;
    .locals 1

    .line 491
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->getJavaCommand()Lorg/apache/tools/ant/types/Commandline;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/types/Commandline;->describeCommand(Lorg/apache/tools/ant/types/Commandline;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getActualVMCommand()Lorg/apache/tools/ant/types/Commandline;
    .locals 4

    .line 499
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->vmCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Commandline;

    .line 500
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->maxMemory:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 501
    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->vmVersion:Ljava/lang/String;

    const-string v2, "1.1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 502
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "-mx"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/types/CommandlineJava;->maxMemory:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    goto :goto_0

    .line 504
    :cond_0
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "-Xmx"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/types/CommandlineJava;->maxMemory:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-object v0
.end method

.method public getAssertions()Lorg/apache/tools/ant/types/Assertions;
    .locals 1

    .line 306
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->assertions:Lorg/apache/tools/ant/types/Assertions;

    return-object v0
.end method

.method public getBootclasspath()Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 574
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->bootclasspath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public getClassname()Ljava/lang/String;
    .locals 1

    .line 354
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->executeJar:Z

    if-nez v0, :cond_0

    .line 355
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->getExecutable()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 566
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->classpath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public getCommandline()[Ljava/lang/String;
    .locals 2

    .line 399
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 400
    invoke-interface {v0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    .line 402
    invoke-direct {p0, v1}, Lorg/apache/tools/ant/types/CommandlineJava;->addCommandsToList(Ljava/util/ListIterator;)V

    .line 404
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getJar()Ljava/lang/String;
    .locals 1

    .line 333
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->executeJar:Z

    if-eqz v0, :cond_0

    .line 334
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->getExecutable()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getJavaCommand()Lorg/apache/tools/ant/types/Commandline;
    .locals 1

    .line 550
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    return-object v0
.end method

.method public getSystemProperties()Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;
    .locals 1

    .line 600
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    return-object v0
.end method

.method public getVmCommand()Lorg/apache/tools/ant/types/Commandline;
    .locals 1

    .line 558
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->getActualVMCommand()Lorg/apache/tools/ant/types/Commandline;

    move-result-object v0

    return-object v0
.end method

.method public getVmversion()Ljava/lang/String;
    .locals 1

    .line 390
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->vmVersion:Ljava/lang/String;

    return-object v0
.end method

.method protected haveBootclasspath(Z)Z
    .locals 0

    .line 661
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/CommandlineJava;->calculateBootclasspath(Z)Lorg/apache/tools/ant/types/Path;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Path;->size()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public haveClasspath()Z
    .locals 2

    .line 644
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->classpath:Lorg/apache/tools/ant/types/Path;

    if-eqz v0, :cond_0

    const-string v1, "ignore"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Path;->concatSystemClasspath(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 646
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public restoreSystemProperties()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 592
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->restoreSystem()V

    return-void
.end method

.method public setAssertions(Lorg/apache/tools/ant/types/Assertions;)V
    .locals 0

    .line 314
    iput-object p1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->assertions:Lorg/apache/tools/ant/types/Assertions;

    return-void
.end method

.method public setClassname(Ljava/lang/String;)V
    .locals 1

    .line 344
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Commandline;->setExecutable(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 345
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->executeJar:Z

    return-void
.end method

.method public setCloneVm(Z)V
    .locals 0

    .line 298
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->cloneVm:Z

    return-void
.end method

.method public setJar(Ljava/lang/String;)V
    .locals 1

    .line 322
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Commandline;->setExecutable(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 323
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->executeJar:Z

    return-void
.end method

.method public setMaxmemory(Ljava/lang/String;)V
    .locals 0

    .line 461
    iput-object p1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->maxMemory:Ljava/lang/String;

    return-void
.end method

.method public setSystemProperties()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 583
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->setSystem()V

    return-void
.end method

.method public setVm(Ljava/lang/String;)V
    .locals 1

    .line 279
    iget-object v0, p0, Lorg/apache/tools/ant/types/CommandlineJava;->vmCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Commandline;->setExecutable(Ljava/lang/String;)V

    return-void
.end method

.method public setVmversion(Ljava/lang/String;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->vmVersion:Ljava/lang/String;

    return-void
.end method

.method public size()I
    .locals 2

    .line 520
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->getActualVMCommand()Lorg/apache/tools/ant/types/Commandline;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->size()I

    move-result v0

    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->size()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->size()I

    move-result v1

    add-int/2addr v0, v1

    .line 523
    invoke-direct {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->isCloneVm()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 524
    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Properties;->size()I

    move-result v1

    add-int/2addr v0, v1

    .line 527
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->haveClasspath()Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x2

    :cond_1
    const/4 v1, 0x1

    .line 531
    invoke-direct {p0, v1}, Lorg/apache/tools/ant/types/CommandlineJava;->calculateBootclasspath(Z)Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Path;->size()I

    move-result v1

    if-lez v1, :cond_2

    add-int/lit8 v0, v0, 0x1

    .line 535
    :cond_2
    iget-boolean v1, p0, Lorg/apache/tools/ant/types/CommandlineJava;->executeJar:Z

    if-eqz v1, :cond_3

    add-int/lit8 v0, v0, 0x1

    .line 539
    :cond_3
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->getAssertions()Lorg/apache/tools/ant/types/Assertions;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 540
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->getAssertions()Lorg/apache/tools/ant/types/Assertions;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Assertions;->size()I

    move-result v1

    add-int/2addr v0, v1

    :cond_4
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 469
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->getCommandline()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/types/Commandline;->toString([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
