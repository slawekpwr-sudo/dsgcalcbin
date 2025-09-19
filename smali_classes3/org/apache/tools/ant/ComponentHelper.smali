.class public Lorg/apache/tools/ant/ComponentHelper;
.super Ljava/lang/Object;
.source "ComponentHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;
    }
.end annotation


# static fields
.field private static final ANT_PROPERTY_TASK:Ljava/lang/String; = "property"

.field private static final BUILD_SYSCLASSPATH_ONLY:Ljava/lang/String; = "only"

.field public static final COMPONENT_HELPER_REFERENCE:Ljava/lang/String; = "ant.ComponentHelper"

.field private static final ERROR_NO_TASK_LIST_LOAD:Ljava/lang/String; = "Can\'t load default task list"

.field private static final ERROR_NO_TYPE_LIST_LOAD:Ljava/lang/String; = "Can\'t load default type list"

.field static synthetic class$org$apache$tools$ant$ComponentHelper:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$Task:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$TaskAdapter:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$taskdefs$Property:Ljava/lang/Class;

.field private static defaultDefinitions:[Ljava/util/Properties;


# instance fields
.field private antLibCurrentUri:Ljava/lang/String;

.field private antLibStack:Ljava/util/Stack;

.field private antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

.field private checkedNamespaces:Ljava/util/Set;

.field private next:Lorg/apache/tools/ant/ComponentHelper;

.field private project:Lorg/apache/tools/ant/Project;

.field private rebuildTaskClassDefinitions:Z

.field private rebuildTypeClassDefinitions:Z

.field private taskClassDefinitions:Ljava/util/Hashtable;

.field private typeClassDefinitions:Ljava/util/Hashtable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/util/Properties;

    .line 121
    sput-object v0, Lorg/apache/tools/ant/ComponentHelper;->defaultDefinitions:[Ljava/util/Properties;

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->taskClassDefinitions:Ljava/util/Hashtable;

    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Lorg/apache/tools/ant/ComponentHelper;->rebuildTaskClassDefinitions:Z

    .line 69
    new-instance v1, Ljava/util/Hashtable;

    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/ComponentHelper;->typeClassDefinitions:Ljava/util/Hashtable;

    .line 71
    iput-boolean v0, p0, Lorg/apache/tools/ant/ComponentHelper;->rebuildTypeClassDefinitions:Z

    .line 74
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->checkedNamespaces:Ljava/util/Set;

    .line 80
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antLibStack:Ljava/util/Stack;

    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antLibCurrentUri:Ljava/lang/String;

    return-void
.end method

.method private declared-synchronized checkNamespace(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 768
    :try_start_0
    invoke-static {p1}, Lorg/apache/tools/ant/ProjectHelper;->extractUriFromComponentName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    .line 769
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "antlib:org.apache.tools.ant"

    :cond_0
    const-string v0, "antlib:"

    .line 772
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 773
    monitor-exit p0

    return-void

    .line 775
    :cond_1
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->checkedNamespaces:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    .line 776
    monitor-exit p0

    return-void

    .line 778
    :cond_2
    :try_start_2
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->checkedNamespaces:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 779
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Typedef;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Typedef;-><init>()V

    .line 780
    iget-object v1, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Typedef;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 781
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Typedef;->init()V

    .line 782
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Typedef;->setURI(Ljava/lang/String;)V

    .line 784
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Typedef;->setTaskName(Ljava/lang/String;)V

    .line 787
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Definer;->makeResourceFromURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Typedef;->setResource(Ljava/lang/String;)V

    .line 789
    new-instance p1, Lorg/apache/tools/ant/taskdefs/Definer$OnError;

    const-string v1, "ignore"

    invoke-direct {p1, v1}, Lorg/apache/tools/ant/taskdefs/Definer$OnError;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Typedef;->setOnError(Lorg/apache/tools/ant/taskdefs/Definer$OnError;)V

    .line 790
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Typedef;->execute()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 791
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 298
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private createNewTask(Ljava/lang/String;)Lorg/apache/tools/ant/Task;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 486
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->getComponentClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 487
    sget-object v2, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    if-nez v2, :cond_0

    const-string v2, "org.apache.tools.ant.Task"

    invoke-static {v2}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v2, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 490
    :cond_1
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->createComponent(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v1

    .line 494
    :cond_2
    instance-of v1, v0, Lorg/apache/tools/ant/Task;

    if-eqz v1, :cond_3

    .line 500
    check-cast v0, Lorg/apache/tools/ant/Task;

    .line 501
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Task;->setTaskType(Ljava/lang/String;)V

    .line 504
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Task;->setTaskName(Ljava/lang/String;)V

    .line 506
    iget-object v1, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "   +Task: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x4

    invoke-virtual {v1, p1, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    return-object v0

    .line 495
    :cond_3
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Expected a Task from \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "\' but got an instance of "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " instead"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_0
    return-object v1
.end method

.method private getClassLoader(Ljava/lang/ClassLoader;)Ljava/lang/ClassLoader;
    .locals 2

    .line 697
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    const-string v1, "build.sysclasspath"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 698
    iget-object v1, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v1}, Lorg/apache/tools/ant/Project;->getCoreLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v1, "only"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 700
    iget-object p1, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1}, Lorg/apache/tools/ant/Project;->getCoreLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public static getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "ant.ComponentHelper"

    .line 135
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/ComponentHelper;

    if-eqz v1, :cond_1

    return-object v1

    .line 140
    :cond_1
    new-instance v1, Lorg/apache/tools/ant/ComponentHelper;

    invoke-direct {v1}, Lorg/apache/tools/ant/ComponentHelper;-><init>()V

    .line 141
    invoke-virtual {v1, p0}, Lorg/apache/tools/ant/ComponentHelper;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 143
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v1
.end method

.method private static declared-synchronized getDefaultDefinitions(Z)Ljava/util/Properties;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-class v0, Lorg/apache/tools/ant/ComponentHelper;

    monitor-enter v0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 717
    :goto_0
    :try_start_0
    sget-object v2, Lorg/apache/tools/ant/ComponentHelper;->defaultDefinitions:[Ljava/util/Properties;

    aget-object v2, v2, v1

    if-nez v2, :cond_5

    if-eqz p0, :cond_1

    const-string v2, "/org/apache/tools/ant/types/defaults.properties"

    goto :goto_1

    :cond_1
    const-string v2, "/org/apache/tools/ant/taskdefs/defaults.properties"

    :goto_1
    if-eqz p0, :cond_2

    const-string p0, "Can\'t load default type list"

    goto :goto_2

    :cond_2
    const-string p0, "Can\'t load default task list"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_2
    const/4 v3, 0x0

    .line 726
    :try_start_1
    sget-object v4, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$ComponentHelper:Ljava/lang/Class;

    if-nez v4, :cond_3

    const-string v4, "org.apache.tools.ant.ComponentHelper"

    invoke-static {v4}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    sput-object v4, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$ComponentHelper:Ljava/lang/Class;

    goto :goto_3

    :cond_3
    sget-object v4, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$ComponentHelper:Ljava/lang/Class;

    :goto_3
    invoke-virtual {v4, v2}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 731
    new-instance v2, Ljava/util/Properties;

    invoke-direct {v2}, Ljava/util/Properties;-><init>()V

    .line 732
    invoke-virtual {v2, v3}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 733
    sget-object v4, Lorg/apache/tools/ant/ComponentHelper;->defaultDefinitions:[Ljava/util/Properties;

    aput-object v2, v4, v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 737
    :try_start_2
    invoke-static {v3}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    .line 729
    :cond_4
    :try_start_3
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p0

    goto :goto_4

    :catch_0
    move-exception v1

    .line 735
    :try_start_4
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v2, p0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 737
    :goto_4
    :try_start_5
    invoke-static {v3}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    throw p0

    .line 740
    :cond_5
    :goto_5
    sget-object p0, Lorg/apache/tools/ant/ComponentHelper;->defaultDefinitions:[Ljava/util/Properties;

    aget-object p0, p0, v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    monitor-exit v0

    return-object p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getElementName(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Z)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    .line 583
    invoke-static {p1}, Lorg/apache/tools/ant/Project;->getProject(Ljava/lang/Object;)Lorg/apache/tools/ant/Project;

    move-result-object p0

    :cond_0
    if-nez p0, :cond_1

    .line 585
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0, p2}, Lorg/apache/tools/ant/ComponentHelper;->getUnmappedElementName(Ljava/lang/Class;Z)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/ComponentHelper;->getElementName(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static getUnmappedElementName(Ljava/lang/Class;Z)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 591
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2e

    .line 592
    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 594
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initTasks()V
    .locals 6

    const/4 v0, 0x0

    .line 680
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/ComponentHelper;->getClassLoader(Ljava/lang/ClassLoader;)Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v1, 0x0

    .line 681
    invoke-static {v1}, Lorg/apache/tools/ant/ComponentHelper;->getDefaultDefinitions(Z)Ljava/util/Properties;

    move-result-object v1

    .line 682
    invoke-virtual {v1}, Ljava/util/Properties;->propertyNames()Ljava/util/Enumeration;

    move-result-object v2

    .line 683
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 684
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 685
    invoke-virtual {v1, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 686
    new-instance v5, Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-direct {v5}, Lorg/apache/tools/ant/AntTypeDefinition;-><init>()V

    .line 687
    invoke-virtual {v5, v3}, Lorg/apache/tools/ant/AntTypeDefinition;->setName(Ljava/lang/String;)V

    .line 688
    invoke-virtual {v5, v4}, Lorg/apache/tools/ant/AntTypeDefinition;->setClassName(Ljava/lang/String;)V

    .line 689
    invoke-virtual {v5, v0}, Lorg/apache/tools/ant/AntTypeDefinition;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 690
    sget-object v4, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    if-nez v4, :cond_0

    const-string v4, "org.apache.tools.ant.Task"

    invoke-static {v4}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    sput-object v4, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v5, v4}, Lorg/apache/tools/ant/AntTypeDefinition;->setAdaptToClass(Ljava/lang/Class;)V

    .line 691
    sget-object v4, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$TaskAdapter:Ljava/lang/Class;

    if-nez v4, :cond_1

    const-string v4, "org.apache.tools.ant.TaskAdapter"

    invoke-static {v4}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    sput-object v4, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$TaskAdapter:Ljava/lang/Class;

    :cond_1
    invoke-virtual {v5, v4}, Lorg/apache/tools/ant/AntTypeDefinition;->setAdapterClass(Ljava/lang/Class;)V

    .line 692
    iget-object v4, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v4, v3, v5}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-void
.end method

.method private initTypes()V
    .locals 6

    const/4 v0, 0x0

    .line 747
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/ComponentHelper;->getClassLoader(Ljava/lang/ClassLoader;)Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v1, 0x1

    .line 748
    invoke-static {v1}, Lorg/apache/tools/ant/ComponentHelper;->getDefaultDefinitions(Z)Ljava/util/Properties;

    move-result-object v1

    .line 749
    invoke-virtual {v1}, Ljava/util/Properties;->propertyNames()Ljava/util/Enumeration;

    move-result-object v2

    .line 750
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 751
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 752
    invoke-virtual {v1, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 753
    new-instance v5, Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-direct {v5}, Lorg/apache/tools/ant/AntTypeDefinition;-><init>()V

    .line 754
    invoke-virtual {v5, v3}, Lorg/apache/tools/ant/AntTypeDefinition;->setName(Ljava/lang/String;)V

    .line 755
    invoke-virtual {v5, v4}, Lorg/apache/tools/ant/AntTypeDefinition;->setClassName(Ljava/lang/String;)V

    .line 756
    invoke-virtual {v5, v0}, Lorg/apache/tools/ant/AntTypeDefinition;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 757
    iget-object v4, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v4, v3, v5}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private printClassNotFound(Ljava/io/PrintWriter;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 2

    .line 974
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Cause: the class "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p2, " was not found."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    if-eqz p3, :cond_0

    const-string p2, "        This looks like one of Ant\'s optional components."

    .line 976
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p2, "Action: Check that the appropriate optional JAR exists in"

    .line 977
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 978
    invoke-virtual {p1, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p2, "Action: Check that the component has been correctly declared"

    .line 980
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p2, "        and that the implementing JAR is in one of:"

    .line 981
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 982
    invoke-virtual {p1, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private printNotLoadDependentClass(Ljava/io/PrintWriter;ZLjava/lang/NoClassDefFoundError;Ljava/lang/String;)V
    .locals 2

    .line 992
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Cause: Could not load a dependent class "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3}, Ljava/lang/NoClassDefFoundError;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    const-string p2, "       It is not enough to have Ant\'s optional JARs"

    .line 995
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p2, "       you need the JAR files that the optional tasks depend upon."

    .line 996
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p2, "       Ant\'s optional task dependencies are listed in the manual."

    .line 998
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p2, "       This class may be in a separate JAR that is not installed."

    .line 1001
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_0
    const-string p2, "Action: Determine what extra JAR files are needed, and place them in one of:"

    .line 1004
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1006
    invoke-virtual {p1, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private printUnknownDefinition(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "antlib:"

    .line 939
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 940
    :goto_0
    invoke-static {p2}, Lorg/apache/tools/ant/ProjectHelper;->extractUriFromComponentName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "Cause: The name is undefined."

    .line 941
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "Action: Check the spelling."

    .line 942
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "Action: Check that any custom tasks/types have been declared."

    .line 943
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "Action: Check that any <presetdef>/<macrodef> declarations have taken place."

    .line 944
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 946
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 947
    iget-object v1, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v1, p2}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->findMatches(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 948
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 949
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 950
    new-instance p3, Ljava/lang/StringBuffer;

    invoke-direct {p3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "The definitions in the namespace "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p2, " are:"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 951
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    .line 952
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/apache/tools/ant/AntTypeDefinition;

    .line 953
    invoke-virtual {p3}, Lorg/apache/tools/ant/AntTypeDefinition;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lorg/apache/tools/ant/ProjectHelper;->extractNameFromComponentName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 954
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "    "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const-string p2, "No types or tasks have been defined in this namespace yet"

    .line 957
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    if-eqz v0, :cond_2

    .line 959
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    const-string p2, "This appears to be an antlib declaration. "

    .line 960
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p2, "Action: Check that the implementing library exists in one of:"

    .line 961
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 962
    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private sameDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/AntTypeDefinition;)Z
    .locals 4

    .line 616
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->validDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)Z

    move-result v0

    .line 617
    invoke-direct {p0, p2}, Lorg/apache/tools/ant/ComponentHelper;->validDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    if-eqz v0, :cond_2

    .line 619
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, p2, v0}, Lorg/apache/tools/ant/AntTypeDefinition;->sameDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :cond_2
    :goto_1
    return v2
.end method

.method private updateDataTypeDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)V
    .locals 8

    .line 628
    invoke-virtual {p1}, Lorg/apache/tools/ant/AntTypeDefinition;->getName()Ljava/lang/String;

    move-result-object v0

    .line 629
    iget-object v1, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    monitor-enter v1

    const/4 v2, 0x1

    .line 630
    :try_start_0
    iput-boolean v2, p0, Lorg/apache/tools/ant/ComponentHelper;->rebuildTaskClassDefinitions:Z

    .line 631
    iput-boolean v2, p0, Lorg/apache/tools/ant/ComponentHelper;->rebuildTypeClassDefinitions:Z

    .line 632
    iget-object v3, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v3, v0}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->getDefinition(Ljava/lang/String;)Lorg/apache/tools/ant/AntTypeDefinition;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 634
    invoke-direct {p0, p1, v3}, Lorg/apache/tools/ant/ComponentHelper;->sameDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/AntTypeDefinition;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 635
    monitor-exit v1

    return-void

    .line 637
    :cond_0
    iget-object v4, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v4, v0}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->getExposedClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 638
    sget-object v5, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    if-nez v5, :cond_1

    const-string v5, "org.apache.tools.ant.Task"

    invoke-static {v5}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sput-object v5, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    goto :goto_0

    :cond_1
    sget-object v5, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    :goto_0
    invoke-virtual {v5, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    .line 640
    :goto_1
    iget-object v5, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    const-string v7, "Trying to override old definition of "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz v4, :cond_3

    const-string v4, "task "

    goto :goto_2

    :cond_3
    const-string v4, "datatype "

    :goto_2
    invoke-virtual {v6, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, v3, v6}, Lorg/apache/tools/ant/AntTypeDefinition;->similarDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v2, 0x3

    :cond_4
    invoke-virtual {v5, v4, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 645
    :cond_5
    iget-object v2, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, " +Datatype "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/AntTypeDefinition;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    invoke-virtual {v2, v3, v4}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 647
    iget-object v2, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v2, v0, p1}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 648
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private validDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)Z
    .locals 1

    .line 604
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/AntTypeDefinition;->getTypeClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/AntTypeDefinition;->getExposedClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public addDataTypeDefinition(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 3

    .line 419
    new-instance v0, Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-direct {v0}, Lorg/apache/tools/ant/AntTypeDefinition;-><init>()V

    .line 420
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->setName(Ljava/lang/String;)V

    .line 421
    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->setClass(Ljava/lang/Class;)V

    .line 422
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/ComponentHelper;->updateDataTypeDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)V

    .line 423
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, " +User datatype: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "     "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x4

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    return-void
.end method

.method public addDataTypeDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)V
    .locals 0

    .line 433
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->updateDataTypeDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)V

    return-void
.end method

.method public addTaskDefinition(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 1

    .line 293
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/ComponentHelper;->checkTaskClass(Ljava/lang/Class;)V

    .line 294
    new-instance v0, Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-direct {v0}, Lorg/apache/tools/ant/AntTypeDefinition;-><init>()V

    .line 295
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->setName(Ljava/lang/String;)V

    .line 296
    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 297
    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->setClass(Ljava/lang/Class;)V

    .line 298
    sget-object p1, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$TaskAdapter:Ljava/lang/Class;

    if-nez p1, :cond_0

    const-string p1, "org.apache.tools.ant.TaskAdapter"

    invoke-static {p1}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    sput-object p1, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$TaskAdapter:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->setAdapterClass(Ljava/lang/Class;)V

    .line 299
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->setClassName(Ljava/lang/String;)V

    .line 300
    sget-object p1, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    if-nez p1, :cond_1

    const-string p1, "org.apache.tools.ant.Task"

    invoke-static {p1}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    sput-object p1, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    :cond_1
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->setAdaptToClass(Ljava/lang/Class;)V

    .line 301
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/ComponentHelper;->updateDataTypeDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)V

    return-void
.end method

.method public checkTaskClass(Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 317
    invoke-virtual {p1}, Ljava/lang/Class;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 322
    invoke-virtual {p1}, Ljava/lang/Class;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 328
    :try_start_0
    check-cast v0, [Ljava/lang/Class;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 337
    sget-object v0, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.apache.tools.ant.Task"

    invoke-static {v0}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 338
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-static {p1, v0}, Lorg/apache/tools/ant/TaskAdapter;->checkTaskClass(Ljava/lang/Class;Lorg/apache/tools/ant/Project;)V

    :cond_1
    return-void

    .line 332
    :catch_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "No public no-arg constructor in "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 334
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, p1, v1}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 335
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 323
    :cond_2
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p1, " is abstract"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 324
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, p1, v1}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 325
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 318
    :cond_3
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p1, " is not public"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 319
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, p1, v1}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 320
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public createComponent(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 237
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->getDefinition(Ljava/lang/String;)Lorg/apache/tools/ant/AntTypeDefinition;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 238
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/AntTypeDefinition;->create(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public createComponent(Lorg/apache/tools/ant/UnknownElement;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 216
    invoke-virtual {p0, p3}, Lorg/apache/tools/ant/ComponentHelper;->createComponent(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 217
    instance-of v0, p2, Lorg/apache/tools/ant/Task;

    if-eqz v0, :cond_0

    .line 218
    move-object v0, p2

    check-cast v0, Lorg/apache/tools/ant/Task;

    .line 219
    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Task;->setLocation(Lorg/apache/tools/ant/Location;)V

    .line 220
    invoke-virtual {v0, p3}, Lorg/apache/tools/ant/Task;->setTaskType(Ljava/lang/String;)V

    .line 221
    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getTaskName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Lorg/apache/tools/ant/Task;->setTaskName(Ljava/lang/String;)V

    .line 222
    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Task;->setOwningTarget(Lorg/apache/tools/ant/Target;)V

    .line 223
    invoke-virtual {v0}, Lorg/apache/tools/ant/Task;->init()V

    :cond_0
    return-object p2
.end method

.method public createDataType(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 523
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->createComponent(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public createTask(Ljava/lang/String;)Lorg/apache/tools/ant/Task;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 462
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->createNewTask(Ljava/lang/String;)Lorg/apache/tools/ant/Task;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v1, "property"

    .line 463
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 466
    sget-object v0, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$taskdefs$Property:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.apache.tools.ant.taskdefs.Property"

    invoke-static {v0}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$taskdefs$Property:Ljava/lang/Class;

    :cond_0
    invoke-virtual {p0, v1, v0}, Lorg/apache/tools/ant/ComponentHelper;->addTaskDefinition(Ljava/lang/String;Ljava/lang/Class;)V

    .line 468
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->createNewTask(Ljava/lang/String;)Lorg/apache/tools/ant/Task;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public diagnoseCreationFailure(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    const-string v0, "Cause: The class "

    .line 800
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    .line 801
    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 802
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Problem: failed to create "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v3, "user.home"

    .line 808
    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 809
    new-instance v4, Ljava/io/File;

    sget-object v5, Lorg/apache/tools/ant/launch/Launcher;->USER_LIBDIR:Ljava/lang/String;

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "ant.home"

    .line 812
    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "lib"

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v3, :cond_0

    .line 814
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 815
    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    goto :goto_0

    .line 819
    :cond_0
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v8, "ANT_HOME"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    sget-char v8, Ljava/io/File;->separatorChar:C

    invoke-virtual {v3, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    .line 821
    :goto_0
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    const-string v9, "        -"

    .line 823
    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 824
    invoke-virtual {v8, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/16 v3, 0xa

    .line 825
    invoke-virtual {v8, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    if-eqz v5, :cond_1

    .line 827
    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "the IDE Ant configuration dialogs"

    .line 828
    invoke-virtual {v8, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 830
    :cond_1
    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 831
    invoke-virtual {v8, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 832
    invoke-virtual {v8, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 833
    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "a directory added on the command line with the -lib argument"

    .line 834
    invoke-virtual {v8, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 838
    :goto_1
    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 841
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->getDefinition(Ljava/lang/String;)Lorg/apache/tools/ant/AntTypeDefinition;

    move-result-object v4

    if-nez v4, :cond_2

    .line 844
    invoke-direct {p0, v2, p1, v3}, Lorg/apache/tools/ant/ComponentHelper;->printUnknownDefinition(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 848
    :cond_2
    invoke-virtual {v4}, Lorg/apache/tools/ant/AntTypeDefinition;->getClassName()Ljava/lang/String;

    move-result-object p1

    const-string v5, "org.apache.tools.ant."

    .line 849
    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-string v8, "org.apache.tools.ant.taskdefs.optional"

    .line 850
    invoke-virtual {p1, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    const-string v9, "org.apache.tools.ant.types.optional"

    .line 851
    invoke-virtual {p1, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    or-int/2addr v8, v9

    const/4 v9, 0x0

    .line 856
    :try_start_0
    invoke-virtual {v4}, Lorg/apache/tools/ant/AntTypeDefinition;->innerGetTypeClass()Ljava/lang/Class;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v8, 0x0

    :goto_2
    const/4 v10, 0x0

    goto :goto_3

    :catch_0
    move-exception v10

    .line 865
    invoke-direct {p0, v2, v8, v10, v3}, Lorg/apache/tools/ant/ComponentHelper;->printNotLoadDependentClass(Ljava/io/PrintWriter;ZLjava/lang/NoClassDefFoundError;Ljava/lang/String;)V

    const/4 v8, 0x1

    goto :goto_2

    :catch_1
    xor-int/lit8 v10, v8, 0x1

    .line 862
    invoke-direct {p0, v2, p1, v8, v3}, Lorg/apache/tools/ant/ComponentHelper;->printClassNotFound(Ljava/io/PrintWriter;Ljava/lang/String;ZLjava/lang/String;)V

    const/4 v8, 0x1

    :goto_3
    if-eqz v9, :cond_3

    .line 871
    :try_start_1
    iget-object v11, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v4, v9, v11}, Lorg/apache/tools/ant/AntTypeDefinition;->innerCreateAndSet(Ljava/lang/Class;Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    const-string v4, "The component could be instantiated."

    .line 873
    invoke-virtual {v2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_1 .. :try_end_1} :catch_2

    goto/16 :goto_4

    :catch_2
    move-exception v0

    .line 895
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v8, "Cause:  A class needed by class "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " cannot be found: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 897
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "       "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/NoClassDefFoundError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p1, "Action: Determine what extra JAR files are needed, and place them in:"

    .line 898
    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 900
    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v7, 0x0

    const/4 v8, 0x1

    goto :goto_5

    :catch_3
    move-exception p1

    .line 889
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p1

    const-string v0, "Cause: The constructor threw the exception"

    .line 890
    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 891
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 892
    invoke-virtual {p1, v2}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    goto :goto_5

    .line 885
    :catch_4
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Cause: The constructor for "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " is private and cannot be invoked."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_5

    .line 881
    :catch_5
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " is abstract and cannot be instantiated."

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_5

    .line 876
    :catch_6
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " has no compatible constructor."

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_5

    :cond_3
    :goto_4
    const/4 v7, 0x0

    .line 903
    :goto_5
    invoke-virtual {v2}, Ljava/io/PrintWriter;->println()V

    const-string p1, "Do not panic, this is a common problem."

    .line 904
    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    if-eqz v10, :cond_4

    const-string p1, "It may just be a typographical error in the build file or the task/type declaration."

    .line 906
    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_4
    if-eqz v8, :cond_5

    const-string p1, "The commonest cause is a missing JAR."

    .line 910
    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_5
    if-eqz v7, :cond_7

    const-string p1, "This is quite a low level problem, which may need consultation with the author of the task."

    .line 913
    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    if-eqz v5, :cond_6

    const-string p1, "This may be the Ant team. Please file a defect or contact the developer team."

    .line 916
    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_6

    :cond_6
    const-string p1, "This does not appear to be a task bundled with Ant."

    .line 919
    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 920
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "Please take it up with the supplier of the third-party "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p2, "."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p1, "If you have written it yourself, you probably have a bug to fix."

    .line 922
    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_6

    .line 925
    :cond_7
    invoke-virtual {v2}, Ljava/io/PrintWriter;->println()V

    const-string p1, "This is not a bug; it is a configuration problem"

    .line 926
    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 929
    :goto_6
    invoke-virtual {v2}, Ljava/io/PrintWriter;->flush()V

    .line 930
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V

    .line 931
    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public enterAntLib(Ljava/lang/String;)V
    .locals 1

    .line 656
    iput-object p1, p0, Lorg/apache/tools/ant/ComponentHelper;->antLibCurrentUri:Ljava/lang/String;

    .line 657
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antLibStack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public exitAntLib()V
    .locals 1

    .line 671
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antLibStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 672
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antLibStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antLibStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antLibCurrentUri:Ljava/lang/String;

    return-void
.end method

.method public getAntTypeTable()Ljava/util/Hashtable;
    .locals 1

    .line 444
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    return-object v0
.end method

.method public getComponentClass(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 250
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->getDefinition(Ljava/lang/String;)Lorg/apache/tools/ant/AntTypeDefinition;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 251
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/AntTypeDefinition;->getExposedClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public getCurrentAntlibUri()Ljava/lang/String;
    .locals 1

    .line 664
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antLibCurrentUri:Ljava/lang/String;

    return-object v0
.end method

.method public getDataTypeDefinitions()Ljava/util/Hashtable;
    .locals 6

    .line 382
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->typeClassDefinitions:Ljava/util/Hashtable;

    monitor-enter v0

    .line 383
    :try_start_0
    iget-object v1, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 384
    :try_start_1
    iget-boolean v2, p0, Lorg/apache/tools/ant/ComponentHelper;->rebuildTypeClassDefinitions:Z

    if-eqz v2, :cond_4

    .line 385
    iget-object v2, p0, Lorg/apache/tools/ant/ComponentHelper;->typeClassDefinitions:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->clear()V

    .line 386
    iget-object v2, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v2}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 387
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 388
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 389
    iget-object v4, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v4, v3}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->getExposedClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 393
    :cond_1
    sget-object v5, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    if-nez v5, :cond_2

    const-string v5, "org.apache.tools.ant.Task"

    invoke-static {v5}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sput-object v5, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    goto :goto_1

    :cond_2
    sget-object v5, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    :goto_1
    invoke-virtual {v5, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 394
    iget-object v4, p0, Lorg/apache/tools/ant/ComponentHelper;->typeClassDefinitions:Ljava/util/Hashtable;

    iget-object v5, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v5, v3}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->getTypeClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    .line 398
    iput-boolean v2, p0, Lorg/apache/tools/ant/ComponentHelper;->rebuildTypeClassDefinitions:Z

    .line 400
    :cond_4
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 401
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 402
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->typeClassDefinitions:Ljava/util/Hashtable;

    return-object v0

    :catchall_0
    move-exception v2

    .line 400
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v2

    :catchall_1
    move-exception v1

    .line 401
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1
.end method

.method public getDefinition(Ljava/lang/String;)Lorg/apache/tools/ant/AntTypeDefinition;
    .locals 1

    .line 260
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/ComponentHelper;->checkNamespace(Ljava/lang/String;)V

    .line 261
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->getDefinition(Ljava/lang/String;)Lorg/apache/tools/ant/AntTypeDefinition;

    move-result-object p1

    return-object p1
.end method

.method public getElementName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 539
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/ComponentHelper;->getElementName(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getElementName(Ljava/lang/Object;Z)Ljava/lang/String;
    .locals 5

    .line 558
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 559
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 560
    iget-object v2, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v2}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 561
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/AntTypeDefinition;

    .line 562
    invoke-virtual {v3}, Lorg/apache/tools/ant/AntTypeDefinition;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/AntTypeDefinition;->getExposedClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object v4

    if-ne v0, v4, :cond_0

    .line 564
    invoke-virtual {v3}, Lorg/apache/tools/ant/AntTypeDefinition;->getName()Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_1

    goto :goto_0

    .line 565
    :cond_1
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "The <"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "> type"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1

    .line 568
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1, p2}, Lorg/apache/tools/ant/ComponentHelper;->getUnmappedElementName(Ljava/lang/Class;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getNext()Lorg/apache/tools/ant/ComponentHelper;
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->next:Lorg/apache/tools/ant/ComponentHelper;

    return-object v0
.end method

.method public getTaskDefinitions()Ljava/util/Hashtable;
    .locals 6

    .line 350
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->taskClassDefinitions:Ljava/util/Hashtable;

    monitor-enter v0

    .line 351
    :try_start_0
    iget-object v1, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 352
    :try_start_1
    iget-boolean v2, p0, Lorg/apache/tools/ant/ComponentHelper;->rebuildTaskClassDefinitions:Z

    if-eqz v2, :cond_4

    .line 353
    iget-object v2, p0, Lorg/apache/tools/ant/ComponentHelper;->taskClassDefinitions:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->clear()V

    .line 354
    iget-object v2, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v2}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 355
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 356
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 357
    iget-object v4, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v4, v3}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->getExposedClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 361
    :cond_1
    sget-object v5, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    if-nez v5, :cond_2

    const-string v5, "org.apache.tools.ant.Task"

    invoke-static {v5}, Lorg/apache/tools/ant/ComponentHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sput-object v5, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    goto :goto_1

    :cond_2
    sget-object v5, Lorg/apache/tools/ant/ComponentHelper;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    :goto_1
    invoke-virtual {v5, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 362
    iget-object v4, p0, Lorg/apache/tools/ant/ComponentHelper;->taskClassDefinitions:Ljava/util/Hashtable;

    iget-object v5, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v5, v3}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->getTypeClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    .line 366
    iput-boolean v2, p0, Lorg/apache/tools/ant/ComponentHelper;->rebuildTaskClassDefinitions:Z

    .line 368
    :cond_4
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 369
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 370
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->taskClassDefinitions:Ljava/util/Hashtable;

    return-object v0

    :catchall_0
    move-exception v2

    .line 368
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v2

    :catchall_1
    move-exception v1

    .line 369
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1
.end method

.method public initDefaultDefinitions()V
    .locals 0

    .line 270
    invoke-direct {p0}, Lorg/apache/tools/ant/ComponentHelper;->initTasks()V

    .line 271
    invoke-direct {p0}, Lorg/apache/tools/ant/ComponentHelper;->initTypes()V

    return-void
.end method

.method public initSubProject(Lorg/apache/tools/ant/ComponentHelper;)V
    .locals 4

    .line 189
    iget-object v0, p1, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    .line 190
    invoke-virtual {v0}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 191
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/AntTypeDefinition;

    .line 192
    iget-object v2, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-virtual {v1}, Lorg/apache/tools/ant/AntTypeDefinition;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 195
    :cond_0
    iget-object p1, p1, Lorg/apache/tools/ant/ComponentHelper;->checkedNamespaces:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 196
    iget-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->checkedNamespaces:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    return-void
.end method

.method public setNext(Lorg/apache/tools/ant/ComponentHelper;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lorg/apache/tools/ant/ComponentHelper;->next:Lorg/apache/tools/ant/ComponentHelper;

    return-void
.end method

.method public setProject(Lorg/apache/tools/ant/Project;)V
    .locals 1

    .line 177
    iput-object p1, p0, Lorg/apache/tools/ant/ComponentHelper;->project:Lorg/apache/tools/ant/Project;

    .line 178
    new-instance v0, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/ComponentHelper;->antTypeTable:Lorg/apache/tools/ant/ComponentHelper$AntTypeTable;

    return-void
.end method
