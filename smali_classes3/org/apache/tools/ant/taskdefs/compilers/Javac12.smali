.class public Lorg/apache/tools/ant/taskdefs/compilers/Javac12;
.super Lorg/apache/tools/ant/taskdefs/compilers/DefaultCompilerAdapter;
.source "Javac12.java"


# static fields
.field protected static final CLASSIC_COMPILER_CLASSNAME:Ljava/lang/String; = "sun.tools.javac.Main"

.field static synthetic array$Ljava$lang$String:Ljava/lang/Class;

.field static synthetic class$java$io$OutputStream:Ljava/lang/Class;

.field static synthetic class$java$lang$String:Ljava/lang/Class;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/DefaultCompilerAdapter;-><init>()V

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 56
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


# virtual methods
.method public execute()Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->attributes:Lorg/apache/tools/ant/taskdefs/Javac;

    const-string v1, "Using classic compiler"

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Javac;->log(Ljava/lang/String;I)V

    const/4 v0, 0x1

    .line 48
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->setupJavacCommand(Z)Lorg/apache/tools/ant/types/Commandline;

    move-result-object v1

    .line 50
    new-instance v2, Lorg/apache/tools/ant/taskdefs/LogOutputStream;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->attributes:Lorg/apache/tools/ant/taskdefs/Javac;

    invoke-direct {v2, v3, v0}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;-><init>(Lorg/apache/tools/ant/Task;I)V

    :try_start_0
    const-string v3, "sun.tools.javac.Main"

    .line 54
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    .line 55
    sget-object v6, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->class$java$io$OutputStream:Ljava/lang/Class;

    if-nez v6, :cond_0

    const-string v6, "java.io.OutputStream"

    invoke-static {v6}, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sput-object v6, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->class$java$io$OutputStream:Ljava/lang/Class;

    goto :goto_0

    :cond_0
    sget-object v6, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->class$java$io$OutputStream:Ljava/lang/Class;

    :goto_0
    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->class$java$lang$String:Ljava/lang/Class;

    if-nez v6, :cond_1

    const-string v6, "java.lang.String"

    invoke-static {v6}, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sput-object v6, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->class$java$lang$String:Ljava/lang/Class;

    goto :goto_1

    :cond_1
    sget-object v6, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->class$java$lang$String:Ljava/lang/Class;

    :goto_1
    aput-object v6, v5, v0

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v7

    const-string v6, "javac"

    aput-object v6, v4, v0

    .line 58
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "compile"

    new-array v6, v0, [Ljava/lang/Class;

    .line 62
    sget-object v8, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->array$Ljava$lang$String:Ljava/lang/Class;

    if-nez v8, :cond_2

    const-string v8, "[Ljava.lang.String;"

    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    sput-object v8, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->array$Ljava$lang$String:Ljava/lang/Class;

    goto :goto_2

    :cond_2
    sget-object v8, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->array$Ljava$lang$String:Ljava/lang/Class;

    :goto_2
    aput-object v8, v6, v7

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v0, v0, [Ljava/lang/Object;

    .line 64
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->getArguments()[Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    invoke-virtual {v3, v4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 67
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    return v0

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 79
    :try_start_1
    instance-of v1, v0, Lorg/apache/tools/ant/BuildException;

    if-eqz v1, :cond_3

    .line 80
    check-cast v0, Lorg/apache/tools/ant/BuildException;

    throw v0

    .line 82
    :cond_3
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    const-string v3, "Error starting classic compiler: "

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->location:Lorg/apache/tools/ant/Location;

    invoke-direct {v1, v3, v0, v4}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1

    .line 69
    :catch_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Cannot use classic compiler , as it is not available. \n A common solution is to set the environment variable JAVA_HOME to your jdk directory.\nIt is currently set to \""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJavaHome()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;->location:Lorg/apache/tools/ant/Location;

    invoke-direct {v0, v1, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    :goto_3
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    throw v0
.end method
