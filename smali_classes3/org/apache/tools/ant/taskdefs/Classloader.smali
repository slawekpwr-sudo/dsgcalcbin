.class public Lorg/apache/tools/ant/taskdefs/Classloader;
.super Lorg/apache/tools/ant/Task;
.source "Classloader.java"


# static fields
.field public static final SYSTEM_LOADER_REF:Ljava/lang/String; = "ant.coreLoader"


# instance fields
.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private name:Ljava/lang/String;

.field private parentFirst:Z

.field private parentName:Ljava/lang/String;

.field private reset:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 75
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->name:Ljava/lang/String;

    const/4 v1, 0x0

    .line 68
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->reset:Z

    const/4 v1, 0x1

    .line 69
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->parentFirst:Z

    .line 70
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->parentName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 151
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 152
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 154
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public execute()V
    .locals 9

    :try_start_0
    const-string v0, "only"

    .line 164
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Classloader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    const-string v2, "build.sysclasspath"

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "ant.coreLoader"

    if-eqz v0, :cond_1

    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string v0, "Changing the system loader is disabled by build.sysclasspath=only"

    const/4 v1, 0x1

    .line 166
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Classloader;->log(Ljava/lang/String;I)V

    return-void

    .line 171
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->name:Ljava/lang/String;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->name:Ljava/lang/String;

    .line 173
    :goto_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Classloader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 174
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->reset:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    move-object v0, v3

    :cond_3
    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 181
    instance-of v4, v0, Lorg/apache/tools/ant/AntClassLoader;

    if-nez v4, :cond_4

    const-string v0, "Referenced object is not an AntClassLoader"

    .line 182
    invoke-virtual {p0, v0, v2}, Lorg/apache/tools/ant/taskdefs/Classloader;->log(Ljava/lang/String;I)V

    return-void

    .line 187
    :cond_4
    check-cast v0, Lorg/apache/tools/ant/AntClassLoader;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v4, 0x4

    const-string v5, " "

    if-nez v0, :cond_8

    .line 192
    :try_start_2
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->parentName:Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 193
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Classloader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->parentName:Ljava/lang/String;

    invoke-virtual {v0, v6}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 194
    instance-of v6, v0, Ljava/lang/ClassLoader;

    if-nez v6, :cond_5

    goto :goto_1

    :cond_5
    move-object v3, v0

    :cond_6
    :goto_1
    if-nez v3, :cond_7

    .line 200
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 203
    :cond_7
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->name:Ljava/lang/String;

    .line 207
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Classloader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    const-string v7, "Setting parent loader "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v7, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-boolean v7, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->parentFirst:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v4}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 211
    new-instance v0, Lorg/apache/tools/ant/AntClassLoader;

    check-cast v3, Ljava/lang/ClassLoader;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Classloader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v6

    iget-object v7, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->classpath:Lorg/apache/tools/ant/types/Path;

    iget-boolean v8, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->parentFirst:Z

    invoke-direct {v0, v3, v6, v7, v8}, Lorg/apache/tools/ant/AntClassLoader;-><init>(Ljava/lang/ClassLoader;Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Z)V

    .line 214
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Classloader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    .line 216
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->name:Ljava/lang/String;

    if-nez v1, :cond_8

    const-string v1, "org.apache.tools.ant.taskdefs.optional"

    .line 219
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/AntClassLoader;->addLoaderPackageRoot(Ljava/lang/String;)V

    .line 220
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Classloader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/Project;->setCoreLoader(Ljava/lang/ClassLoader;)V

    .line 223
    :cond_8
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->classpath:Lorg/apache/tools/ant/types/Path;

    if-eqz v1, :cond_a

    .line 224
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Path;->list()[Ljava/lang/String;

    move-result-object v1

    .line 225
    :goto_2
    array-length v3, v1

    if-ge v2, v3, :cond_a

    .line 226
    new-instance v3, Ljava/io/File;

    aget-object v6, v1, v2

    invoke-direct {v3, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 227
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_9

    .line 228
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lorg/apache/tools/ant/AntClassLoader;->addPathElement(Ljava/lang/String;)V

    .line 229
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    const-string v7, "Adding to class loader "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v4}, Lorg/apache/tools/ant/taskdefs/Classloader;->log(Ljava/lang/String;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :catch_0
    move-exception v0

    .line 238
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_a
    return-void
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .locals 1

    .line 139
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 140
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->classpath:Lorg/apache/tools/ant/types/Path;

    goto :goto_0

    .line 142
    :cond_0
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_0
    return-void
.end method

.method public setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 130
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Classloader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/types/Path;

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->classpath:Lorg/apache/tools/ant/types/Path;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->name:Ljava/lang/String;

    return-void
.end method

.method public setParentFirst(Z)V
    .locals 0

    .line 111
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->parentFirst:Z

    return-void
.end method

.method public setParentName(Ljava/lang/String;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->parentName:Ljava/lang/String;

    return-void
.end method

.method public setReset(Z)V
    .locals 0

    .line 95
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->reset:Z

    return-void
.end method

.method public setReverse(Z)V
    .locals 0

    xor-int/lit8 p1, p1, 0x1

    .line 103
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Classloader;->parentFirst:Z

    return-void
.end method
