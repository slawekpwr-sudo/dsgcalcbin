.class public Lorg/apache/tools/ant/types/resources/JavaResource;
.super Lorg/apache/tools/ant/types/Resource;
.source "JavaResource.java"


# static fields
.field static synthetic class$org$apache$tools$ant$types$resources$JavaResource:Ljava/lang/Class;


# instance fields
.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private loader:Lorg/apache/tools/ant/types/Reference;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/apache/tools/ant/types/Path;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    .line 51
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/JavaResource;->setName(Ljava/lang/String;)V

    .line 52
    iput-object p2, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->classpath:Lorg/apache/tools/ant/types/Path;

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 159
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
.method public compareTo(Ljava/lang/Object;)I
    .locals 4

    .line 178
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 179
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    invoke-interface {v0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 181
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 182
    check-cast p1, Lorg/apache/tools/ant/types/resources/JavaResource;

    .line 183
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/JavaResource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 184
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/JavaResource;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 186
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->loader:Lorg/apache/tools/ant/types/Reference;

    iget-object v1, p1, Lorg/apache/tools/ant/types/resources/JavaResource;->loader:Lorg/apache/tools/ant/types/Reference;

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eq v0, v1, :cond_4

    if-nez v0, :cond_2

    return v3

    :cond_2
    if-nez v1, :cond_3

    return v2

    .line 193
    :cond_3
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lorg/apache/tools/ant/types/resources/JavaResource;->loader:Lorg/apache/tools/ant/types/Reference;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 195
    :cond_4
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    .line 196
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/JavaResource;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object p1

    if-eq v0, p1, :cond_7

    if-nez v0, :cond_5

    return v3

    :cond_5
    if-nez p1, :cond_6

    return v2

    .line 204
    :cond_6
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Path;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_7
    const/4 p1, 0x0

    return p1

    .line 208
    :cond_8
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/Resource;->compareTo(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 73
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->checkChildrenAllowed()V

    .line 74
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 75
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 77
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public getClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 95
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/JavaResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->classpath:Lorg/apache/tools/ant/types/Path;

    :goto_0
    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 149
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 152
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->loader:Lorg/apache/tools/ant/types/Reference;

    if-eqz v1, :cond_1

    .line 153
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ClassLoader;

    :cond_1
    if-nez v0, :cond_4

    .line 156
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 157
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v0

    goto :goto_0

    .line 159
    :cond_2
    sget-object v0, Lorg/apache/tools/ant/types/resources/JavaResource;->class$org$apache$tools$ant$types$resources$JavaResource:Ljava/lang/Class;

    if-nez v0, :cond_3

    const-string v0, "org.apache.tools.ant.types.resources.JavaResource"

    invoke-static {v0}, Lorg/apache/tools/ant/types/resources/JavaResource;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/resources/JavaResource;->class$org$apache$tools$ant$types$resources$JavaResource:Ljava/lang/Class;

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 161
    :goto_0
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->loader:Lorg/apache/tools/ant/types/Reference;

    if-eqz v1, :cond_4

    if-eqz v0, :cond_4

    .line 162
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->loader:Lorg/apache/tools/ant/types/Reference;

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    if-nez v0, :cond_5

    .line 166
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/ClassLoader;->getSystemResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto :goto_1

    :cond_5
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method public isExists()Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 133
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->isReference()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    .line 138
    :cond_1
    :goto_0
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    return v0

    :catchall_0
    move-exception v0

    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    throw v0

    :catch_0
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    return v0
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .locals 1

    .line 60
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->checkAttributesAllowed()V

    .line 61
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 62
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->classpath:Lorg/apache/tools/ant/types/Path;

    goto :goto_0

    .line 64
    :cond_0
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_0
    return-void
.end method

.method public setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 86
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->checkAttributesAllowed()V

    .line 87
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public setLoaderRef(Lorg/apache/tools/ant/types/Reference;)V
    .locals 0

    .line 111
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->checkAttributesAllowed()V

    .line 112
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->loader:Lorg/apache/tools/ant/types/Reference;

    return-void
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 120
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->loader:Lorg/apache/tools/ant/types/Reference;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/JavaResource;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 123
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/Resource;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 121
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/JavaResource;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method
