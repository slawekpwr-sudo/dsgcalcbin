.class public Lorg/apache/tools/ant/Target;
.super Ljava/lang/Object;
.source "Target.java"

# interfaces
.implements Lorg/apache/tools/ant/TaskContainer;


# instance fields
.field private children:Ljava/util/List;

.field private dependencies:Ljava/util/List;

.field private description:Ljava/lang/String;

.field private ifCondition:Ljava/lang/String;

.field private location:Lorg/apache/tools/ant/Location;

.field private name:Ljava/lang/String;

.field private project:Lorg/apache/tools/ant/Project;

.field private unlessCondition:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 40
    iput-object v0, p0, Lorg/apache/tools/ant/Target;->ifCondition:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lorg/apache/tools/ant/Target;->unlessCondition:Ljava/lang/String;

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lorg/apache/tools/ant/Target;->dependencies:Ljava/util/List;

    .line 46
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    .line 48
    sget-object v1, Lorg/apache/tools/ant/Location;->UNKNOWN_LOCATION:Lorg/apache/tools/ant/Location;

    iput-object v1, p0, Lorg/apache/tools/ant/Target;->location:Lorg/apache/tools/ant/Location;

    .line 54
    iput-object v0, p0, Lorg/apache/tools/ant/Target;->description:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/Target;)V
    .locals 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 40
    iput-object v0, p0, Lorg/apache/tools/ant/Target;->ifCondition:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lorg/apache/tools/ant/Target;->unlessCondition:Ljava/lang/String;

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lorg/apache/tools/ant/Target;->dependencies:Ljava/util/List;

    .line 46
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    .line 48
    sget-object v1, Lorg/apache/tools/ant/Location;->UNKNOWN_LOCATION:Lorg/apache/tools/ant/Location;

    iput-object v1, p0, Lorg/apache/tools/ant/Target;->location:Lorg/apache/tools/ant/Location;

    .line 54
    iput-object v0, p0, Lorg/apache/tools/ant/Target;->description:Ljava/lang/String;

    .line 66
    iget-object v0, p1, Lorg/apache/tools/ant/Target;->name:Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/Target;->name:Ljava/lang/String;

    .line 67
    iget-object v0, p1, Lorg/apache/tools/ant/Target;->ifCondition:Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/Target;->ifCondition:Ljava/lang/String;

    .line 68
    iget-object v0, p1, Lorg/apache/tools/ant/Target;->unlessCondition:Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/Target;->unlessCondition:Ljava/lang/String;

    .line 69
    iget-object v0, p1, Lorg/apache/tools/ant/Target;->dependencies:Ljava/util/List;

    iput-object v0, p0, Lorg/apache/tools/ant/Target;->dependencies:Ljava/util/List;

    .line 70
    iget-object v0, p1, Lorg/apache/tools/ant/Target;->location:Lorg/apache/tools/ant/Location;

    iput-object v0, p0, Lorg/apache/tools/ant/Target;->location:Lorg/apache/tools/ant/Location;

    .line 71
    iget-object v0, p1, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    iput-object v0, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    .line 72
    iget-object v0, p1, Lorg/apache/tools/ant/Target;->description:Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/Target;->description:Ljava/lang/String;

    .line 74
    iget-object p1, p1, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    iput-object p1, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    return-void
.end method

.method private testIfCondition()Z
    .locals 3

    .line 434
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->ifCondition:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 438
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    iget-object v2, p0, Lorg/apache/tools/ant/Target;->ifCondition:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 439
    iget-object v2, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v2, v0}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private testUnlessCondition()Z
    .locals 3

    .line 452
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->unlessCondition:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 455
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    iget-object v2, p0, Lorg/apache/tools/ant/Target;->unlessCondition:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 456
    iget-object v2, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v2, v0}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method


# virtual methods
.method public addDataType(Lorg/apache/tools/ant/RuntimeConfigurable;)V
    .locals 1

    .line 189
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addDependency(Ljava/lang/String;)V
    .locals 2

    .line 217
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->dependencies:Ljava/util/List;

    if-nez v0, :cond_0

    .line 218
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/apache/tools/ant/Target;->dependencies:Ljava/util/List;

    .line 220
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->dependencies:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addTask(Lorg/apache/tools/ant/Task;)V
    .locals 1

    .line 179
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public dependsOn(Ljava/lang/String;)Z
    .locals 4

    .line 240
    invoke-virtual {p0}, Lorg/apache/tools/ant/Target;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 241
    :cond_0
    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getTargets()Ljava/util/Hashtable;

    move-result-object v1

    :goto_0
    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 242
    invoke-virtual {p0}, Lorg/apache/tools/ant/Target;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v1, v2}, Lorg/apache/tools/ant/Project;->topoSort(Ljava/lang/String;Ljava/util/Hashtable;Z)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v1, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method

.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 350
    invoke-direct {p0}, Lorg/apache/tools/ant/Target;->testIfCondition()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lorg/apache/tools/ant/Target;->testUnlessCondition()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 352
    :goto_0
    iget-object v1, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 354
    iget-object v1, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 355
    instance-of v2, v1, Lorg/apache/tools/ant/Task;

    if-eqz v2, :cond_0

    .line 356
    check-cast v1, Lorg/apache/tools/ant/Task;

    .line 357
    invoke-virtual {v1}, Lorg/apache/tools/ant/Task;->perform()V

    goto :goto_1

    .line 359
    :cond_0
    check-cast v1, Lorg/apache/tools/ant/RuntimeConfigurable;

    .line 360
    iget-object v2, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/RuntimeConfigurable;->maybeConfigure(Lorg/apache/tools/ant/Project;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 363
    :cond_1
    invoke-direct {p0}, Lorg/apache/tools/ant/Target;->testIfCondition()Z

    move-result v0

    const/4 v1, 0x3

    const-string v2, "Skipped because property \'"

    if-nez v0, :cond_2

    .line 364
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    iget-object v4, p0, Lorg/apache/tools/ant/Target;->ifCondition:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "\' not set."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p0, v2, v1}, Lorg/apache/tools/ant/Project;->log(Lorg/apache/tools/ant/Target;Ljava/lang/String;I)V

    goto :goto_2

    .line 368
    :cond_2
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    iget-object v4, p0, Lorg/apache/tools/ant/Target;->unlessCondition:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "\' set."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p0, v2, v1}, Lorg/apache/tools/ant/Project;->log(Lorg/apache/tools/ant/Target;Ljava/lang/String;I)V

    :cond_3
    :goto_2
    return-void
.end method

.method public getDependencies()Ljava/util/Enumeration;
    .locals 1

    .line 229
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->dependencies:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-static {v0}, Ljava/util/Collections;->enumeration(Ljava/util/Collection;)Ljava/util/Enumeration;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Lorg/apache/tools/ant/util/CollectionUtils$EmptyEnumeration;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/CollectionUtils$EmptyEnumeration;-><init>()V

    :goto_0
    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 320
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getIf()Ljava/lang/String;
    .locals 2

    .line 271
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->ifCondition:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->ifCondition:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getLocation()Lorg/apache/tools/ant/Location;
    .locals 1

    .line 114
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->location:Lorg/apache/tools/ant/Location;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 170
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getProject()Lorg/apache/tools/ant/Project;
    .locals 1

    .line 94
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    return-object v0
.end method

.method public getTasks()[Lorg/apache/tools/ant/Task;
    .locals 4

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 199
    iget-object v1, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 200
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 201
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 202
    instance-of v3, v2, Lorg/apache/tools/ant/Task;

    if-eqz v3, :cond_0

    .line 203
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 207
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lorg/apache/tools/ant/Task;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/tools/ant/Task;

    check-cast v0, [Lorg/apache/tools/ant/Task;

    return-object v0
.end method

.method public getUnless()Ljava/lang/String;
    .locals 2

    .line 299
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->unlessCondition:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->unlessCondition:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public final performTasks()V
    .locals 3

    .line 383
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/Project;->fireTargetStarted(Lorg/apache/tools/ant/Target;)V

    const/4 v0, 0x0

    .line 385
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/Target;->execute()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 390
    iget-object v1, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v1, p0, v0}, Lorg/apache/tools/ant/Project;->fireTargetFinished(Lorg/apache/tools/ant/Target;Ljava/lang/Throwable;)V

    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 388
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 390
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v2, p0, v0}, Lorg/apache/tools/ant/Project;->fireTargetFinished(Lorg/apache/tools/ant/Target;Ljava/lang/Throwable;)V

    throw v1
.end method

.method replaceChild(Lorg/apache/tools/ant/Task;Lorg/apache/tools/ant/RuntimeConfigurable;)V
    .locals 2

    .line 404
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 405
    iget-object v1, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    invoke-interface {v1, v0, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method replaceChild(Lorg/apache/tools/ant/Task;Lorg/apache/tools/ant/Task;)V
    .locals 2

    .line 419
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 420
    iget-object v1, p0, Lorg/apache/tools/ant/Target;->children:Ljava/util/List;

    invoke-interface {v1, v0, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setDepends(Ljava/lang/String;)V
    .locals 3

    .line 125
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 126
    new-instance v0, Ljava/util/StringTokenizer;

    const/4 v1, 0x1

    const-string v2, ","

    invoke-direct {v0, p1, v2, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 128
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 129
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    .line 132
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 138
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/Target;->addDependency(Ljava/lang/String;)V

    .line 142
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 143
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 144
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 145
    :cond_1
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Syntax Error: Depend attribute for target \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/Target;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\" ends with a , character"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 133
    :cond_2
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Syntax Error: depends attribute of target \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/Target;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\" has an empty string as dependency."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 310
    iput-object p1, p0, Lorg/apache/tools/ant/Target;->description:Ljava/lang/String;

    return-void
.end method

.method public setIf(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    .line 260
    :cond_0
    iput-object p1, p0, Lorg/apache/tools/ant/Target;->ifCondition:Ljava/lang/String;

    return-void
.end method

.method public setLocation(Lorg/apache/tools/ant/Location;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lorg/apache/tools/ant/Target;->location:Lorg/apache/tools/ant/Location;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lorg/apache/tools/ant/Target;->name:Ljava/lang/String;

    return-void
.end method

.method public setProject(Lorg/apache/tools/ant/Project;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lorg/apache/tools/ant/Target;->project:Lorg/apache/tools/ant/Project;

    return-void
.end method

.method public setUnless(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    .line 288
    :cond_0
    iput-object p1, p0, Lorg/apache/tools/ant/Target;->unlessCondition:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 330
    iget-object v0, p0, Lorg/apache/tools/ant/Target;->name:Ljava/lang/String;

    return-object v0
.end method
