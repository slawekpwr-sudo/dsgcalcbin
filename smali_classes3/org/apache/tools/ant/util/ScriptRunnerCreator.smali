.class public Lorg/apache/tools/ant/util/ScriptRunnerCreator;
.super Ljava/lang/Object;
.source "ScriptRunnerCreator.java"


# static fields
.field private static final AUTO:Ljava/lang/String; = "auto"

.field private static final BSF:Ljava/lang/String; = "bsf"

.field private static final BSF_MANAGER:Ljava/lang/String; = "org.apache.bsf.BSFManager"

.field private static final BSF_PACK:Ljava/lang/String; = "org.apache.bsf"

.field private static final BSF_RUNNER:Ljava/lang/String; = "org.apache.tools.ant.util.optional.ScriptRunner"

.field private static final JAVAX:Ljava/lang/String; = "javax"

.field private static final JAVAX_MANAGER:Ljava/lang/String; = "javax.script.ScriptEngineManager"

.field private static final JAVAX_RUNNER:Ljava/lang/String; = "org.apache.tools.ant.util.optional.JavaxScriptRunner"

.field private static final OATAU:Ljava/lang/String; = "org.apache.tools.ant.util"

.field private static final UTIL_OPT:Ljava/lang/String; = "org.apache.tools.ant.util.optional"


# instance fields
.field private language:Ljava/lang/String;

.field private manager:Ljava/lang/String;

.field private project:Lorg/apache/tools/ant/Project;

.field private scriptLoader:Ljava/lang/ClassLoader;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/Project;)V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->scriptLoader:Ljava/lang/ClassLoader;

    .line 51
    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->project:Lorg/apache/tools/ant/Project;

    return-void
.end method

.method private createRunner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/apache/tools/ant/util/ScriptRunnerBase;
    .locals 2

    .line 113
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->manager:Ljava/lang/String;

    const-string v1, "auto"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->manager:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-object v1

    .line 116
    :cond_0
    iget-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->scriptLoader:Ljava/lang/ClassLoader;

    invoke-static {p2}, Lorg/apache/tools/ant/util/LoaderUtils;->classNameToResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/ClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v1

    :cond_1
    const-string p1, "org.apache.bsf.BSFManager"

    .line 119
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 120
    new-instance p1, Lorg/apache/tools/ant/util/ScriptFixBSFPath;

    invoke-direct {p1}, Lorg/apache/tools/ant/util/ScriptFixBSFPath;-><init>()V

    iget-object p2, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->scriptLoader:Ljava/lang/ClassLoader;

    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->language:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/apache/tools/ant/util/ScriptFixBSFPath;->fixClassLoader(Ljava/lang/ClassLoader;Ljava/lang/String;)V

    :cond_2
    const/4 p1, 0x1

    .line 123
    :try_start_0
    iget-object p2, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->scriptLoader:Ljava/lang/ClassLoader;

    invoke-static {p3, p1, p2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/util/ScriptRunnerBase;

    .line 125
    iget-object p2, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->setProject(Lorg/apache/tools/ant/Project;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 129
    iget-object p2, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->language:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->setLanguage(Ljava/lang/String;)V

    .line 130
    iget-object p2, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->scriptLoader:Ljava/lang/ClassLoader;

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->setScriptClassLoader(Ljava/lang/ClassLoader;)V

    return-object p1

    :catch_0
    move-exception p1

    .line 127
    invoke-static {p1}, Lorg/apache/tools/ant/util/ReflectUtil;->toBuildException(Ljava/lang/Exception;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method


# virtual methods
.method public declared-synchronized createRunner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lorg/apache/tools/ant/util/ScriptRunnerBase;
    .locals 1

    monitor-enter p0

    .line 64
    :try_start_0
    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->manager:Ljava/lang/String;

    .line 65
    iput-object p2, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->language:Ljava/lang/String;

    .line 66
    iput-object p3, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->scriptLoader:Ljava/lang/ClassLoader;

    if-eqz p2, :cond_6

    const-string p2, "auto"

    .line 71
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "javax"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "bsf"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance p3, Ljava/lang/StringBuffer;

    invoke-direct {p3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "Unsupported language prefix "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    :goto_0
    const-string p2, "bsf"

    const-string p3, "org.apache.bsf.BSFManager"

    const-string v0, "org.apache.tools.ant.util.optional.ScriptRunner"

    .line 80
    invoke-direct {p0, p2, p3, v0}, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->createRunner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/apache/tools/ant/util/ScriptRunnerBase;

    move-result-object p2

    if-nez p2, :cond_2

    const-string p2, "javax"

    const-string p3, "javax.script.ScriptEngineManager"

    const-string v0, "org.apache.tools.ant.util.optional.JavaxScriptRunner"

    .line 82
    invoke-direct {p0, p2, p3, v0}, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->createRunner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/apache/tools/ant/util/ScriptRunnerBase;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    if-eqz p2, :cond_3

    .line 85
    monitor-exit p0

    return-object p2

    :cond_3
    :try_start_1
    const-string p2, "javax"

    .line 87
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    const-string p2, "bsf"

    .line 91
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 92
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "Unable to load the BSF script engine manager (org.apache.bsf.BSFManager)"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 95
    :cond_4
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "Unable to load a script engine manager (org.apache.bsf.BSFManager or javax.script.ScriptEngineManager)"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 88
    :cond_5
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "Unable to load the script engine manager (javax.script.ScriptEngineManager)"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 69
    :cond_6
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "script language must be specified"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
