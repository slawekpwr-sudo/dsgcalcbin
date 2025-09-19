.class public Lorg/apache/tools/ant/taskdefs/Apt;
.super Lorg/apache/tools/ant/taskdefs/Javac;
.source "Apt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Apt$Option;
    }
.end annotation


# static fields
.field public static final ERROR_IGNORING_COMPILER_OPTION:Ljava/lang/String; = "Ignoring compiler attribute for the APT task, as it is fixed"

.field public static final ERROR_WRONG_JAVA_VERSION:Ljava/lang/String; = "Apt task requires Java 1.5+"

.field public static final EXECUTABLE_NAME:Ljava/lang/String; = "apt"

.field public static final WARNING_IGNORING_FORK:Ljava/lang/String; = "Apt only runs in its own JVM; fork=false option ignored"

.field static synthetic class$org$apache$tools$ant$taskdefs$compilers$AptExternalCompilerAdapter:Ljava/lang/Class;


# instance fields
.field private compile:Z

.field private factory:Ljava/lang/String;

.field private factoryPath:Lorg/apache/tools/ant/types/Path;

.field private options:Ljava/util/Vector;

.field private preprocessDir:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 111
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Javac;-><init>()V

    const/4 v0, 0x1

    .line 41
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Apt;->compile:Z

    .line 44
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Apt;->options:Ljava/util/Vector;

    .line 112
    sget-object v1, Lorg/apache/tools/ant/taskdefs/Apt;->class$org$apache$tools$ant$taskdefs$compilers$AptExternalCompilerAdapter:Ljava/lang/Class;

    if-nez v1, :cond_0

    const-string v1, "org.apache.tools.ant.taskdefs.compilers.AptExternalCompilerAdapter"

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Apt;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/taskdefs/Apt;->class$org$apache$tools$ant$taskdefs$compilers$AptExternalCompilerAdapter:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-super {p0, v1}, Lorg/apache/tools/ant/taskdefs/Javac;->setCompiler(Ljava/lang/String;)V

    .line 113
    invoke-super {p0, v0}, Lorg/apache/tools/ant/taskdefs/Javac;->setFork(Z)V

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 112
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
.method public createFactoryPath()Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 204
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Apt;->factoryPath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 205
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Apt;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Apt;->factoryPath:Lorg/apache/tools/ant/types/Path;

    .line 207
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Apt;->factoryPath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public createOption()Lorg/apache/tools/ant/taskdefs/Apt$Option;
    .locals 2

    .line 225
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Apt$Option;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Apt$Option;-><init>()V

    .line 226
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Apt;->options:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public execute()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 263
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/Javac;->execute()V

    return-void
.end method

.method public getAptExecutable()Ljava/lang/String;
    .locals 1

    const-string v0, "apt"

    .line 122
    invoke-static {v0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJdkExecutable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCompiler()Ljava/lang/String;
    .locals 1

    .line 152
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/Javac;->getCompiler()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getFactory()Ljava/lang/String;
    .locals 1

    .line 179
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Apt;->factory:Ljava/lang/String;

    return-object v0
.end method

.method public getFactoryPath()Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 217
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Apt;->factoryPath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public getOptions()Ljava/util/Vector;
    .locals 1

    .line 236
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Apt;->options:Ljava/util/Vector;

    return-object v0
.end method

.method public getPreprocessDir()Ljava/io/File;
    .locals 1

    .line 246
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Apt;->preprocessDir:Ljava/io/File;

    return-object v0
.end method

.method public isCompile()Z
    .locals 1

    .line 161
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Apt;->compile:Z

    return v0
.end method

.method public setCompile(Z)V
    .locals 0

    .line 170
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Apt;->compile:Z

    return-void
.end method

.method public setCompiler(Ljava/lang/String;)V
    .locals 1

    const-string p1, "Ignoring compiler attribute for the APT task, as it is fixed"

    const/4 v0, 0x1

    .line 131
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Apt;->log(Ljava/lang/String;I)V

    return-void
.end method

.method public setFactory(Ljava/lang/String;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Apt;->factory:Ljava/lang/String;

    return-void
.end method

.method public setFactoryPathRef(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 196
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Apt;->createFactoryPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public setFork(Z)V
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    const-string v0, "Apt only runs in its own JVM; fork=false option ignored"

    .line 143
    invoke-virtual {p0, v0, p1}, Lorg/apache/tools/ant/taskdefs/Apt;->log(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public setPreprocessDir(Ljava/io/File;)V
    .locals 0

    .line 254
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Apt;->preprocessDir:Ljava/io/File;

    return-void
.end method
