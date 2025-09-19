.class public Lorg/apache/tools/ant/taskdefs/Rmic;
.super Lorg/apache/tools/ant/taskdefs/MatchingTask;
.source "Rmic.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Rmic$ImplementationSpecificArgument;
    }
.end annotation


# static fields
.field public static final ERROR_BASE_NOT_SET:Ljava/lang/String; = "base attribute must be set!"

.field public static final ERROR_LOADING_CAUSED_EXCEPTION:Ljava/lang/String; = ". Loading caused Exception: "

.field public static final ERROR_NOT_A_DIR:Ljava/lang/String; = "base is not a directory:"

.field public static final ERROR_NOT_DEFINED:Ljava/lang/String; = ". It is not defined."

.field public static final ERROR_NOT_FOUND:Ljava/lang/String; = ". It could not be found."

.field public static final ERROR_NO_BASE_EXISTS:Ljava/lang/String; = "base does not exist: "

.field public static final ERROR_RMIC_FAILED:Ljava/lang/String; = "Rmic failed; see the compiler error output for details."

.field public static final ERROR_UNABLE_TO_VERIFY_CLASS:Ljava/lang/String; = "Unable to verify class "

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field static synthetic class$java$rmi$Remote:Ljava/lang/Class;


# instance fields
.field private baseDir:Ljava/io/File;

.field private classname:Ljava/lang/String;

.field private compileClasspath:Lorg/apache/tools/ant/types/Path;

.field private compileList:Ljava/util/Vector;

.field private debug:Z

.field private extDirs:Lorg/apache/tools/ant/types/Path;

.field private facade:Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;

.field private filtering:Z

.field private idl:Z

.field private idlOpts:Ljava/lang/String;

.field private iiop:Z

.field private iiopOpts:Ljava/lang/String;

.field private includeAntRuntime:Z

.field private includeJavaRuntime:Z

.field private loader:Ljava/lang/ClassLoader;

.field private sourceBase:Ljava/io/File;

.field private stubVersion:Ljava/lang/String;

.field private verify:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 124
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Rmic;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 129
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;-><init>()V

    const/4 v0, 0x0

    .line 93
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->verify:Z

    .line 94
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->filtering:Z

    .line 96
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->iiop:Z

    .line 98
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->idl:Z

    .line 100
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->debug:Z

    const/4 v1, 0x1

    .line 101
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->includeAntRuntime:Z

    .line 102
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->includeJavaRuntime:Z

    .line 104
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileList:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 106
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->loader:Ljava/lang/ClassLoader;

    .line 130
    new-instance v0, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;

    const-string v1, "default"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->facade:Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 696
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

.method private isValidRmiRemote(Ljava/lang/Class;)Z
    .locals 0

    .line 714
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getRemoteInterface(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private moveGeneratedFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 589
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget-char v1, Ljava/io/File;->separatorChar:C

    const/16 v2, 0x2e

    invoke-virtual {p3, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p3, ".class"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 591
    invoke-interface {p4}, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;->getMapper()Lorg/apache/tools/ant/util/FileNameMapper;

    move-result-object p4

    invoke-interface {p4, v0}, Lorg/apache/tools/ant/util/FileNameMapper;->mapFileName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 594
    :goto_0
    array-length v2, p4

    if-ge v1, v2, :cond_3

    .line 595
    aget-object v2, p4, v1

    .line 596
    invoke-virtual {v2, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_2

    .line 602
    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x6

    .line 603
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, ".java"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 606
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 607
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_2

    .line 612
    :cond_1
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 614
    :try_start_0
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->filtering:Z

    if-eqz v2, :cond_2

    .line 615
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Rmic;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    new-instance v5, Lorg/apache/tools/ant/types/FilterSetCollection;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v6

    invoke-virtual {v6}, Lorg/apache/tools/ant/Project;->getGlobalFilterSet()Lorg/apache/tools/ant/types/FilterSet;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/apache/tools/ant/types/FilterSetCollection;-><init>(Lorg/apache/tools/ant/types/FilterSet;)V

    invoke-virtual {v2, v3, v4, v5}, Lorg/apache/tools/ant/util/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/types/FilterSetCollection;)V

    goto :goto_1

    .line 619
    :cond_2
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Rmic;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v2, v3, v4}, Lorg/apache/tools/ant/util/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 621
    :goto_1
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 623
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    const-string p3, "Failed to copy "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p3, " to "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p3, " due to "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    .line 625
    new-instance p3, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p4

    invoke-direct {p3, p2, p1, p4}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw p3

    :cond_3
    return-void
.end method


# virtual methods
.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 250
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileClasspath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 251
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileClasspath:Lorg/apache/tools/ant/types/Path;

    .line 253
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileClasspath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public createCompilerArg()Lorg/apache/tools/ant/taskdefs/Rmic$ImplementationSpecificArgument;
    .locals 2

    .line 477
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Rmic$ImplementationSpecificArgument;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Rmic$ImplementationSpecificArgument;-><init>(Lorg/apache/tools/ant/taskdefs/Rmic;)V

    .line 479
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->facade:Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->addImplementationArgument(Lorg/apache/tools/ant/util/facade/ImplementationSpecificArgument;)V

    return-object v0
.end method

.method public createExtdirs()Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 426
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->extDirs:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 427
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->extDirs:Lorg/apache/tools/ant/types/Path;

    .line 429
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->extDirs:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public execute()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 500
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    if-eqz v0, :cond_a

    .line 503
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 506
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 509
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->verify:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    const-string v1, "Verify has been turned on."

    .line 510
    invoke-virtual {p0, v1, v0}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    .line 513
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getCompiler()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapterFactory;->getRmic(Ljava/lang/String;Lorg/apache/tools/ant/Task;)Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;

    move-result-object v0

    .line 516
    invoke-interface {v0, p0}, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;->setRmic(Lorg/apache/tools/ant/taskdefs/Rmic;)V

    .line 518
    invoke-interface {v0}, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    .line 519
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->loader:Ljava/lang/ClassLoader;

    .line 524
    :try_start_0
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->classname:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1

    .line 525
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getDirectoryScanner(Ljava/io/File;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v1

    .line 526
    invoke-virtual {v1}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v1

    .line 527
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    invoke-interface {v0}, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;->getMapper()Lorg/apache/tools/ant/util/FileNameMapper;

    move-result-object v5

    invoke-virtual {p0, v4, v1, v5}, Lorg/apache/tools/ant/taskdefs/Rmic;->scanDir(Ljava/io/File;[Ljava/lang/String;Lorg/apache/tools/ant/util/FileNameMapper;)V

    goto :goto_0

    .line 530
    :cond_1
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->classname:Ljava/lang/String;

    const/16 v5, 0x2e

    sget-char v6, Ljava/io/File;->separatorChar:C

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v4, ".class"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 531
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    invoke-direct {v4, v5, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 532
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 533
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    new-array v5, v3, [Ljava/lang/String;

    aput-object v1, v5, v2

    invoke-interface {v0}, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;->getMapper()Lorg/apache/tools/ant/util/FileNameMapper;

    move-result-object v1

    invoke-virtual {p0, v4, v5, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->scanDir(Ljava/io/File;[Ljava/lang/String;Lorg/apache/tools/ant/util/FileNameMapper;)V

    goto :goto_0

    .line 537
    :cond_2
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileList:Ljava/util/Vector;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->classname:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 541
    :goto_0
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileList:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-lez v1, :cond_5

    .line 543
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "RMI Compiling "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v5, " class"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-le v1, v3, :cond_3

    const-string v5, "es"

    goto :goto_1

    :cond_3
    const-string v5, ""

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v5, " to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {p0, v4, v5}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    .line 548
    invoke-interface {v0}, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;->execute()Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_2

    .line 549
    :cond_4
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Rmic failed; see the compiler error output for details."

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 558
    :cond_5
    :goto_2
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->sourceBase:Ljava/io/File;

    if-eqz v4, :cond_7

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->sourceBase:Ljava/io/File;

    invoke-virtual {v4, v5}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    if-lez v1, :cond_7

    .line 560
    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->idl:Z

    if-eqz v4, :cond_6

    const-string v0, "Cannot determine sourcefiles in idl mode, "

    .line 561
    invoke-virtual {p0, v0, v3}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    const-string v0, "sourcebase attribute will be ignored."

    .line 563
    invoke-virtual {p0, v0, v3}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    goto :goto_4

    :cond_6
    :goto_3
    if-ge v2, v1, :cond_7

    .line 567
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->sourceBase:Ljava/io/File;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileList:Ljava/util/Vector;

    invoke-virtual {v5, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {p0, v3, v4, v5, v0}, Lorg/apache/tools/ant/taskdefs/Rmic;->moveGeneratedFile(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 574
    :cond_7
    :goto_4
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileList:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileList:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->removeAllElements()V

    throw v0

    .line 507
    :cond_8
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "base is not a directory:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 504
    :cond_9
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "base does not exist: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 501
    :cond_a
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "base attribute must be set!"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public getBase()Ljava/io/File;
    .locals 1

    .line 147
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    return-object v0
.end method

.method public getClassname()Ljava/lang/String;
    .locals 1

    .line 164
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->classname:Ljava/lang/String;

    return-object v0
.end method

.method public getClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 270
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileClasspath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public getCompileList()Ljava/util/Vector;
    .locals 1

    .line 445
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileList:Ljava/util/Vector;

    return-object v0
.end method

.method public getCompiler()Ljava/lang/String;
    .locals 3

    .line 467
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->facade:Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    const-string v2, "build.rmic"

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->setMagicValue(Ljava/lang/String;)V

    .line 468
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->facade:Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;

    invoke-virtual {v0}, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->getImplementation()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentCompilerArgs()[Ljava/lang/String;
    .locals 1

    .line 489
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getCompiler()Ljava/lang/String;

    .line 490
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->facade:Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;

    invoke-virtual {v0}, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->getArgs()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDebug()Z
    .locals 1

    .line 230
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->debug:Z

    return v0
.end method

.method public getExtdirs()Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 438
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->extDirs:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public getFileList()Ljava/util/Vector;
    .locals 1

    .line 366
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileList:Ljava/util/Vector;

    return-object v0
.end method

.method public getFiltering()Z
    .locals 1

    .line 213
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->filtering:Z

    return v0
.end method

.method public getIdl()Z
    .locals 1

    .line 342
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->idl:Z

    return v0
.end method

.method public getIdlopts()Ljava/lang/String;
    .locals 1

    .line 358
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->idlOpts:Ljava/lang/String;

    return-object v0
.end method

.method public getIiop()Z
    .locals 1

    .line 308
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->iiop:Z

    return v0
.end method

.method public getIiopopts()Ljava/lang/String;
    .locals 1

    .line 324
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->iiopOpts:Ljava/lang/String;

    return-object v0
.end method

.method public getIncludeantruntime()Z
    .locals 1

    .line 385
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->includeAntRuntime:Z

    return v0
.end method

.method public getIncludejavaruntime()Z
    .locals 1

    .line 405
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->includeJavaRuntime:Z

    return v0
.end method

.method public getLoader()Ljava/lang/ClassLoader;
    .locals 1

    .line 722
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->loader:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method public getRemoteInterface(Ljava/lang/Class;)Ljava/lang/Class;
    .locals 4

    .line 696
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Rmic;->class$java$rmi$Remote:Ljava/lang/Class;

    const-string v1, "java.rmi.Remote"

    if-nez v0, :cond_0

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Rmic;->class$java$rmi$Remote:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 697
    invoke-virtual {p1}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_3

    const/4 v0, 0x0

    .line 699
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_3

    .line 700
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Rmic;->class$java$rmi$Remote:Ljava/lang/Class;

    if-nez v2, :cond_1

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/apache/tools/ant/taskdefs/Rmic;->class$java$rmi$Remote:Ljava/lang/Class;

    :cond_1
    aget-object v3, p1, v0

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 701
    aget-object p1, p1, v0

    return-object p1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public getSourceBase()Ljava/io/File;
    .locals 1

    .line 180
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->sourceBase:Ljava/io/File;

    return-object v0
.end method

.method public getStubVersion()Ljava/lang/String;
    .locals 1

    .line 197
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->stubVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getVerify()Z
    .locals 1

    .line 290
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->verify:Z

    return v0
.end method

.method public isValidRmiRemote(Ljava/lang/String;)Z
    .locals 5

    const-string v0, "Unable to verify class "

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 667
    :try_start_0
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->loader:Ljava/lang/ClassLoader;

    invoke-virtual {v3, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 669
    invoke-virtual {v3}, Ljava/lang/Class;->isInterface()Z

    move-result v4

    if-eqz v4, :cond_0

    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->iiop:Z

    if-nez v4, :cond_0

    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->idl:Z

    if-nez v4, :cond_0

    return v1

    .line 672
    :cond_0
    invoke-direct {p0, v3}, Lorg/apache/tools/ant/taskdefs/Rmic;->isValidRmiRemote(Ljava/lang/Class;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception v3

    .line 680
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, ". Loading caused Exception: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 677
    :catch_0
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, ". It is not defined."

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 674
    :catch_1
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, ". It could not be found."

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    :goto_0
    return v1
.end method

.method protected scanDir(Ljava/io/File;[Ljava/lang/String;Lorg/apache/tools/ant/util/FileNameMapper;)V
    .locals 3

    .line 641
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->idl:Z

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    const-string p1, "will leave uptodate test to rmic implementation in idl mode."

    .line 642
    invoke-virtual {p0, p1, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 644
    :cond_0
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->iiop:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->iiopOpts:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v2, "-always"

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v2, -0x1

    if-le v0, v2, :cond_1

    const-string p1, "no uptodate test as -always option has been specified"

    .line 646
    invoke-virtual {p0, p1, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 649
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/util/SourceFileScanner;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/util/SourceFileScanner;-><init>(Lorg/apache/tools/ant/Task;)V

    .line 650
    invoke-virtual {v0, p2, p1, p1, p3}, Lorg/apache/tools/ant/util/SourceFileScanner;->restrict([Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/util/FileNameMapper;)[Ljava/lang/String;

    move-result-object p2

    :goto_0
    const/4 p1, 0x0

    const/4 p3, 0x0

    .line 653
    :goto_1
    array-length v0, p2

    if-ge p3, v0, :cond_2

    .line 654
    aget-object v0, p2, p3

    sget-char v1, Ljava/io/File;->separatorChar:C

    const/16 v2, 0x2e

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".class"

    .line 655
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 656
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileList:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public setBase(Ljava/io/File;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->baseDir:Ljava/io/File;

    return-void
.end method

.method public setClassname(Ljava/lang/String;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->classname:Ljava/lang/String;

    return-void
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .locals 1

    .line 238
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileClasspath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 239
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->compileClasspath:Lorg/apache/tools/ant/types/Path;

    goto :goto_0

    .line 241
    :cond_0
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_0
    return-void
.end method

.method public setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 262
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Rmic;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public setCompiler(Ljava/lang/String;)V
    .locals 1

    .line 456
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 457
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->facade:Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/facade/FacadeTaskHelper;->setImplementation(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setDebug(Z)V
    .locals 0

    .line 222
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->debug:Z

    return-void
.end method

.method public setExtdirs(Lorg/apache/tools/ant/types/Path;)V
    .locals 1

    .line 414
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->extDirs:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 415
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->extDirs:Lorg/apache/tools/ant/types/Path;

    goto :goto_0

    .line 417
    :cond_0
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_0
    return-void
.end method

.method public setFiltering(Z)V
    .locals 0

    .line 205
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->filtering:Z

    return-void
.end method

.method public setIdl(Z)V
    .locals 0

    .line 334
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->idl:Z

    return-void
.end method

.method public setIdlopts(Ljava/lang/String;)V
    .locals 0

    .line 350
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->idlOpts:Ljava/lang/String;

    return-void
.end method

.method public setIiop(Z)V
    .locals 0

    .line 300
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->iiop:Z

    return-void
.end method

.method public setIiopopts(Ljava/lang/String;)V
    .locals 0

    .line 316
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->iiopOpts:Ljava/lang/String;

    return-void
.end method

.method public setIncludeantruntime(Z)V
    .locals 0

    .line 376
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->includeAntRuntime:Z

    return-void
.end method

.method public setIncludejavaruntime(Z)V
    .locals 0

    .line 396
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->includeJavaRuntime:Z

    return-void
.end method

.method public setSourceBase(Ljava/io/File;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->sourceBase:Ljava/io/File;

    return-void
.end method

.method public setStubVersion(Ljava/lang/String;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->stubVersion:Ljava/lang/String;

    return-void
.end method

.method public setVerify(Z)V
    .locals 0

    .line 282
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Rmic;->verify:Z

    return-void
.end method
