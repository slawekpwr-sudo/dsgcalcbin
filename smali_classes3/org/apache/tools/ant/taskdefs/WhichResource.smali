.class public Lorg/apache/tools/ant/taskdefs/WhichResource;
.super Lorg/apache/tools/ant/Task;
.source "WhichResource.java"


# instance fields
.field private classname:Ljava/lang/String;

.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private property:Ljava/lang/String;

.field private resource:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    return-void
.end method

.method private validate()V
    .locals 3

    .line 101
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classname:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 104
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->resource:Ljava/lang/String;

    if-eqz v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    :cond_1
    if-eqz v0, :cond_4

    if-gt v0, v1, :cond_3

    .line 117
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->property:Ljava/lang/String;

    if-eqz v0, :cond_2

    return-void

    .line 118
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No property defined"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 114
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Only one of classname or resource can be specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 110
    :cond_4
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "One of classname or resource must be specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 80
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 81
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WhichResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 83
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 127
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/WhichResource;->validate()V

    .line 128
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    .line 129
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WhichResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "using user supplied classpath: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 131
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    const-string v1, "ignore"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Path;->concatSystemClasspath(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    goto :goto_0

    .line 133
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WhichResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 134
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    const-string v2, "only"

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/Path;->concatSystemClasspath(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 135
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WhichResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "using system classpath: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 138
    :goto_0
    new-instance v0, Lorg/apache/tools/ant/AntClassLoader;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WhichResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/Project;->getCoreLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WhichResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/apache/tools/ant/AntClassLoader;-><init>(Ljava/lang/ClassLoader;Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Z)V

    .line 142
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classname:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 144
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classname:Ljava/lang/String;

    const/16 v3, 0x2e

    const/16 v4, 0x2f

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, ".class"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->resource:Ljava/lang/String;

    .line 147
    :cond_1
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->resource:Ljava/lang/String;

    if-eqz v1, :cond_4

    const-string v2, "/"

    .line 151
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 152
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->resource:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->resource:Ljava/lang/String;

    .line 155
    :cond_2
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Searching for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->resource:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/WhichResource;->log(Ljava/lang/String;I)V

    .line 157
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->resource:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/AntClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 160
    invoke-virtual {v0}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    .line 161
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WhichResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->property:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void

    .line 148
    :cond_4
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "One of class or resource is required"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setClass(Ljava/lang/String;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classname:Ljava/lang/String;

    return-void
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .locals 1

    .line 68
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 69
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->classpath:Lorg/apache/tools/ant/types/Path;

    goto :goto_0

    .line 71
    :cond_0
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_0
    return-void
.end method

.method public setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 93
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WhichResource;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public setProperty(Ljava/lang/String;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->property:Ljava/lang/String;

    return-void
.end method

.method public setResource(Ljava/lang/String;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/WhichResource;->resource:Ljava/lang/String;

    return-void
.end method
