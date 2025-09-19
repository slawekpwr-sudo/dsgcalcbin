.class public Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;
.super Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;
.source "SunRmic.java"


# static fields
.field public static final COMPILER_NAME:Ljava/lang/String; = "sun"

.field public static final ERROR_NO_RMIC_ON_CLASSPATH:Ljava/lang/String; = "Cannot use SUN rmic, as it is not available.  A common solution is to set the environment variable JAVA_HOME"

.field public static final ERROR_RMIC_FAILED:Ljava/lang/String; = "Error starting SUN rmic: "

.field public static final RMIC_CLASSNAME:Ljava/lang/String; = "sun.rmi.rmic.Main"

.field public static final RMIC_EXECUTABLE:Ljava/lang/String; = "rmic"

.field static synthetic array$Ljava$lang$String:Ljava/lang/Class;

.field static synthetic class$java$io$OutputStream:Ljava/lang/Class;

.field static synthetic class$java$lang$String:Ljava/lang/Class;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;-><init>()V

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 76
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

    .line 65
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->getRmic()Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object v0

    const-string v1, "Using SUN rmic compiler"

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    .line 66
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->setupRmicCommand()Lorg/apache/tools/ant/types/Commandline;

    move-result-object v0

    .line 70
    new-instance v1, Lorg/apache/tools/ant/taskdefs/LogOutputStream;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->getRmic()Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;-><init>(Lorg/apache/tools/ant/Task;I)V

    :try_start_0
    const-string v2, "sun.rmi.rmic.Main"

    .line 74
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    .line 75
    sget-object v6, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->class$java$io$OutputStream:Ljava/lang/Class;

    if-nez v6, :cond_0

    const-string v6, "java.io.OutputStream"

    invoke-static {v6}, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sput-object v6, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->class$java$io$OutputStream:Ljava/lang/Class;

    goto :goto_0

    :cond_0
    sget-object v6, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->class$java$io$OutputStream:Ljava/lang/Class;

    :goto_0
    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->class$java$lang$String:Ljava/lang/Class;

    if-nez v6, :cond_1

    const-string v6, "java.lang.String"

    invoke-static {v6}, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sput-object v6, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->class$java$lang$String:Ljava/lang/Class;

    goto :goto_1

    :cond_1
    sget-object v6, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->class$java$lang$String:Ljava/lang/Class;

    :goto_1
    aput-object v6, v5, v3

    invoke-virtual {v2, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v7

    const-string v6, "rmic"

    aput-object v6, v4, v3

    .line 77
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "compile"

    new-array v6, v3, [Ljava/lang/Class;

    .line 79
    sget-object v8, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->array$Ljava$lang$String:Ljava/lang/Class;

    if-nez v8, :cond_2

    const-string v8, "[Ljava.lang.String;"

    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    sput-object v8, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->array$Ljava$lang$String:Ljava/lang/Class;

    goto :goto_2

    :cond_2
    sget-object v8, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->array$Ljava$lang$String:Ljava/lang/Class;

    :goto_2
    aput-object v8, v6, v7

    invoke-virtual {v2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    .line 81
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->getArguments()[Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v7

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 84
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    :try_start_1
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 99
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    .line 89
    :try_start_2
    instance-of v2, v0, Lorg/apache/tools/ant/BuildException;

    if-eqz v2, :cond_3

    .line 90
    check-cast v0, Lorg/apache/tools/ant/BuildException;

    throw v0

    .line 92
    :cond_3
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    const-string v3, "Error starting SUN rmic: "

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->getRmic()Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object v4

    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/Rmic;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v4

    invoke-direct {v2, v3, v0, v4}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v2

    .line 86
    :catch_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v2, "Cannot use SUN rmic, as it is not available.  A common solution is to set the environment variable JAVA_HOME"

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->getRmic()Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object v3

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Rmic;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 97
    :goto_3
    :try_start_3
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    .line 96
    throw v0

    :catch_3
    move-exception v0

    .line 99
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method protected preprocessCompilerArgs([Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 111
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;->filterJvmCompilerArgs([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
