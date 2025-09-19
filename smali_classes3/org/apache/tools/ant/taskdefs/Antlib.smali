.class public Lorg/apache/tools/ant/taskdefs/Antlib;
.super Lorg/apache/tools/ant/Task;
.source "Antlib.java"

# interfaces
.implements Lorg/apache/tools/ant/TaskContainer;


# static fields
.field public static final TAG:Ljava/lang/String; = "antlib"

.field static synthetic class$org$apache$tools$ant$taskdefs$Antlib:Ljava/lang/Class;


# instance fields
.field private classLoader:Ljava/lang/ClassLoader;

.field private tasks:Ljava/util/List;

.field private uri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const-string v0, ""

    .line 100
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Antlib;->uri:Ljava/lang/String;

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Antlib;->tasks:Ljava/util/List;

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 124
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

.method public static createAntlib(Lorg/apache/tools/ant/Project;Ljava/net/URL;Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/Antlib;
    .locals 3

    const-string v0, "antlib"

    .line 64
    :try_start_0
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URLConnection;->connect()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    invoke-static {p0}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object v1

    .line 71
    invoke-virtual {v1, p2}, Lorg/apache/tools/ant/ComponentHelper;->enterAntLib(Ljava/lang/String;)V

    .line 74
    :try_start_1
    new-instance p2, Lorg/apache/tools/ant/helper/ProjectHelper2;

    invoke-direct {p2}, Lorg/apache/tools/ant/helper/ProjectHelper2;-><init>()V

    .line 75
    invoke-virtual {p2, p0, p1}, Lorg/apache/tools/ant/helper/ProjectHelper2;->parseUnknownElement(Lorg/apache/tools/ant/Project;Ljava/net/URL;)Lorg/apache/tools/ant/UnknownElement;

    move-result-object p1

    .line 78
    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getTag()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 83
    new-instance p2, Lorg/apache/tools/ant/taskdefs/Antlib;

    invoke-direct {p2}, Lorg/apache/tools/ant/taskdefs/Antlib;-><init>()V

    .line 84
    invoke-virtual {p2, p0}, Lorg/apache/tools/ant/taskdefs/Antlib;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 85
    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p0

    invoke-virtual {p2, p0}, Lorg/apache/tools/ant/taskdefs/Antlib;->setLocation(Lorg/apache/tools/ant/Location;)V

    .line 86
    invoke-virtual {p2, v0}, Lorg/apache/tools/ant/taskdefs/Antlib;->setTaskName(Ljava/lang/String;)V

    .line 87
    invoke-virtual {p2}, Lorg/apache/tools/ant/taskdefs/Antlib;->init()V

    .line 88
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/UnknownElement;->configure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 91
    invoke-virtual {v1}, Lorg/apache/tools/ant/ComponentHelper;->exitAntLib()V

    return-object p2

    .line 79
    :cond_0
    :try_start_2
    new-instance p0, Lorg/apache/tools/ant/BuildException;

    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Unexpected tag "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " expecting "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lorg/apache/tools/ant/UnknownElement;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    .line 91
    invoke-virtual {v1}, Lorg/apache/tools/ant/ComponentHelper;->exitAntLib()V

    throw p0

    :catch_0
    move-exception p0

    .line 66
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Unable to find "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private getClassLoader()Ljava/lang/ClassLoader;
    .locals 1

    .line 123
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Antlib;->classLoader:Ljava/lang/ClassLoader;

    if-nez v0, :cond_1

    .line 124
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Antlib;->class$org$apache$tools$ant$taskdefs$Antlib:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.apache.tools.ant.taskdefs.Antlib"

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Antlib;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Antlib;->class$org$apache$tools$ant$taskdefs$Antlib:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Antlib;->classLoader:Ljava/lang/ClassLoader;

    .line 126
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Antlib;->classLoader:Ljava/lang/ClassLoader;

    return-object v0
.end method


# virtual methods
.method public addTask(Lorg/apache/tools/ant/Task;)V
    .locals 1

    .line 135
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Antlib;->tasks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public execute()V
    .locals 5

    .line 143
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Antlib;->tasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 144
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/UnknownElement;

    .line 145
    invoke-virtual {v1}, Lorg/apache/tools/ant/UnknownElement;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/Antlib;->setLocation(Lorg/apache/tools/ant/Location;)V

    .line 146
    invoke-virtual {v1}, Lorg/apache/tools/ant/UnknownElement;->maybeConfigure()V

    .line 147
    invoke-virtual {v1}, Lorg/apache/tools/ant/UnknownElement;->getRealThing()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 151
    :cond_0
    instance-of v3, v2, Lorg/apache/tools/ant/taskdefs/AntlibDefinition;

    if-eqz v3, :cond_1

    .line 157
    check-cast v2, Lorg/apache/tools/ant/taskdefs/AntlibDefinition;

    .line 158
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Antlib;->uri:Ljava/lang/String;

    invoke-virtual {v2, v1}, Lorg/apache/tools/ant/taskdefs/AntlibDefinition;->setURI(Ljava/lang/String;)V

    .line 159
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Antlib;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/apache/tools/ant/taskdefs/AntlibDefinition;->setAntlibClassLoader(Ljava/lang/ClassLoader;)V

    .line 160
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/AntlibDefinition;->init()V

    .line 161
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/AntlibDefinition;->execute()V

    goto :goto_0

    .line 152
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Invalid task in antlib "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Lorg/apache/tools/ant/UnknownElement;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, " does not "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "extend org.apache.tools.ant.taskdefs.AntlibDefinition"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    return-void
.end method

.method protected setClassLoader(Ljava/lang/ClassLoader;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Antlib;->classLoader:Ljava/lang/ClassLoader;

    return-void
.end method

.method protected setURI(Ljava/lang/String;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Antlib;->uri:Ljava/lang/String;

    return-void
.end method
