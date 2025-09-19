.class public Lorg/apache/tools/ant/taskdefs/compilers/AptExternalCompilerAdapter;
.super Lorg/apache/tools/ant/taskdefs/compilers/DefaultCompilerAdapter;
.source "AptExternalCompilerAdapter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/DefaultCompilerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/compilers/AptExternalCompilerAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Javac;

    const-string v1, "Using external apt compiler"

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Javac;->log(Ljava/lang/String;I)V

    .line 54
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/compilers/AptExternalCompilerAdapter;->getApt()Lorg/apache/tools/ant/taskdefs/Apt;

    move-result-object v0

    .line 55
    new-instance v1, Lorg/apache/tools/ant/types/Commandline;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/Commandline;-><init>()V

    .line 56
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Apt;->getAptExecutable()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline;->setExecutable(Ljava/lang/String;)V

    .line 57
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/compilers/AptExternalCompilerAdapter;->setupModernJavacCommandlineSwitches(Lorg/apache/tools/ant/types/Commandline;)Lorg/apache/tools/ant/types/Commandline;

    .line 58
    invoke-static {v0, v1}, Lorg/apache/tools/ant/taskdefs/compilers/AptCompilerAdapter;->setAptCommandlineSwitches(Lorg/apache/tools/ant/taskdefs/Apt;Lorg/apache/tools/ant/types/Commandline;)V

    .line 59
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->size()I

    move-result v0

    .line 61
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/compilers/AptExternalCompilerAdapter;->logAndAddFilesToCompile(Lorg/apache/tools/ant/types/Commandline;)V

    .line 64
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->getCommandline()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Lorg/apache/tools/ant/taskdefs/compilers/AptExternalCompilerAdapter;->executeExternalCompile([Ljava/lang/String;IZ)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method protected getApt()Lorg/apache/tools/ant/taskdefs/Apt;
    .locals 1

    .line 41
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/compilers/AptExternalCompilerAdapter;->getJavac()Lorg/apache/tools/ant/taskdefs/Javac;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/taskdefs/Apt;

    return-object v0
.end method
