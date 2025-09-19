.class public final Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;
.super Ljava/lang/Object;
.source "CompilerAdapterFactory.java"


# static fields
.field private static final MODERN_COMPILER:Ljava/lang/String; = "com.sun.tools.javac.Main"

.field static synthetic class$org$apache$tools$ant$taskdefs$compilers$CompilerAdapter:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$taskdefs$compilers$CompilerAdapterFactory:Ljava/lang/Class;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 149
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

.method private static doesModernCompilerExist()Z
    .locals 3

    const-string v0, "com.sun.tools.javac.Main"

    const/4 v1, 0x1

    .line 145
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 149
    :catch_0
    :try_start_1
    sget-object v2, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->class$org$apache$tools$ant$taskdefs$compilers$CompilerAdapterFactory:Ljava/lang/Class;

    if-nez v2, :cond_0

    const-string v2, "org.apache.tools.ant.taskdefs.compilers.CompilerAdapterFactory"

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->class$org$apache$tools$ant$taskdefs$compilers$CompilerAdapterFactory:Ljava/lang/Class;

    goto :goto_0

    :cond_0
    sget-object v2, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->class$org$apache$tools$ant$taskdefs$compilers$CompilerAdapterFactory:Ljava/lang/Class;

    :goto_0
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 151
    invoke-virtual {v2, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    return v1

    :catch_1
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static getCompiler(Ljava/lang/String;Lorg/apache/tools/ant/Task;)Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "1.2"

    .line 68
    invoke-static {v0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->isJavaVersion(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const-string v0, "1.3"

    invoke-static {v0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->isJavaVersion(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    const-string v2, "jikes"

    .line 73
    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 74
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Jikes;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Jikes;-><init>()V

    return-object p0

    :cond_1
    const-string v2, "extJavac"

    .line 76
    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 77
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/JavacExternal;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/JavacExternal;-><init>()V

    return-object p0

    :cond_2
    const-string v2, "classic"

    .line 79
    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "modern"

    if-nez v2, :cond_3

    const-string v2, "javac1.1"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "javac1.2"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_3
    if-eqz v0, :cond_4

    .line 83
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;-><init>()V

    return-object p0

    :cond_4
    const-string p0, "This version of java does not support the classic compiler; upgrading to modern"

    .line 85
    invoke-virtual {p1, p0, v1}, Lorg/apache/tools/ant/Task;->log(Ljava/lang/String;I)V

    move-object p0, v3

    .line 94
    :cond_5
    invoke-virtual {p0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_d

    const-string v2, "javac1.3"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_d

    const-string v2, "javac1.4"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_d

    const-string v2, "javac1.5"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_d

    const-string v2, "javac1.6"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_3

    :cond_6
    const-string p1, "jvc"

    .line 122
    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_c

    const-string p1, "microsoft"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_2

    :cond_7
    const-string p1, "kjc"

    .line 126
    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 127
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Kjc;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Kjc;-><init>()V

    return-object p0

    :cond_8
    const-string p1, "gcj"

    .line 129
    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 130
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Gcj;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Gcj;-><init>()V

    return-object p0

    :cond_9
    const-string p1, "sj"

    .line 132
    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_b

    const-string p1, "symantec"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_1

    .line 136
    :cond_a
    invoke-static {p0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->resolveClassName(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;

    move-result-object p0

    return-object p0

    .line 134
    :cond_b
    :goto_1
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Sj;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Sj;-><init>()V

    return-object p0

    .line 124
    :cond_c
    :goto_2
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Jvc;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Jvc;-><init>()V

    return-object p0

    .line 100
    :cond_d
    :goto_3
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->doesModernCompilerExist()Z

    move-result p0

    if-eqz p0, :cond_e

    .line 101
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Javac13;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Javac13;-><init>()V

    return-object p0

    :cond_e
    if-eqz v0, :cond_f

    const-string p0, "Modern compiler not found - looking for classic compiler"

    .line 104
    invoke-virtual {p1, p0, v1}, Lorg/apache/tools/ant/Task;->log(Ljava/lang/String;I)V

    .line 106
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Javac12;-><init>()V

    return-object p0

    .line 108
    :cond_f
    new-instance p0, Lorg/apache/tools/ant/BuildException;

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "Unable to find a javac compiler;\ncom.sun.tools.javac.Main is not on the classpath.\nPerhaps JAVA_HOME does not point to the JDK.\nIt is currently set to \""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJavaHome()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static resolveClassName(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 171
    sget-object v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->class$org$apache$tools$ant$taskdefs$compilers$CompilerAdapterFactory:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.apache.tools.ant.taskdefs.compilers.CompilerAdapterFactory"

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->class$org$apache$tools$ant$taskdefs$compilers$CompilerAdapterFactory:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sget-object v1, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->class$org$apache$tools$ant$taskdefs$compilers$CompilerAdapter:Ljava/lang/Class;

    if-nez v1, :cond_1

    const-string v1, "org.apache.tools.ant.taskdefs.compilers.CompilerAdapter"

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->class$org$apache$tools$ant$taskdefs$compilers$CompilerAdapter:Ljava/lang/Class;

    :cond_1
    invoke-static {p0, v0, v1}, Lorg/apache/tools/ant/util/ClasspathUtils;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;

    return-object p0
.end method
