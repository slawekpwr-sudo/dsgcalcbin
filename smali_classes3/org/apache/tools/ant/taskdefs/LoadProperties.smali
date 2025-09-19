.class public Lorg/apache/tools/ant/taskdefs/LoadProperties;
.super Lorg/apache/tools/ant/Task;
.source "LoadProperties.java"


# instance fields
.field private encoding:Ljava/lang/String;

.field private final filterChains:Ljava/util/Vector;

.field private src:Lorg/apache/tools/ant/types/Resource;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 52
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    .line 57
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->filterChains:Ljava/util/Vector;

    .line 62
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->encoding:Ljava/lang/String;

    return-void
.end method

.method private assertSrcIsJavaResource()V
    .locals 2

    .line 226
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    .line 227
    new-instance v0, Lorg/apache/tools/ant/types/resources/JavaResource;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/JavaResource;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    .line 228
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/LoadProperties;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Resource;->setProject(Lorg/apache/tools/ant/Project;)V

    goto :goto_0

    .line 229
    :cond_0
    instance-of v0, v0, Lorg/apache/tools/ant/types/resources/JavaResource;

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 230
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "expected a java resource as source"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 2

    .line 215
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_1

    .line 218
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 222
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    return-void

    .line 219
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "only single argument resource collections are supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 216
    :cond_1
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "only a single source is supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final addFilterChain(Lorg/apache/tools/ant/types/FilterChain;)V
    .locals 1

    .line 206
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->filterChains:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 112
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/LoadProperties;->assertSrcIsJavaResource()V

    .line 113
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    check-cast v0, Lorg/apache/tools/ant/types/resources/JavaResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/JavaResource;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public final execute()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "\n"

    .line 142
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    if-eqz v1, :cond_6

    .line 145
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 146
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    instance-of v0, v0, Lorg/apache/tools/ant/types/resources/JavaResource;

    if-eqz v0, :cond_0

    .line 148
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Unable to find resource "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/LoadProperties;->log(Ljava/lang/String;I)V

    return-void

    .line 151
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Source resource does not exist: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/4 v1, 0x0

    .line 159
    :try_start_0
    new-instance v2, Ljava/io/BufferedInputStream;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 160
    :try_start_1
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->encoding:Ljava/lang/String;

    if-nez v3, :cond_2

    .line 161
    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    goto :goto_0

    .line 163
    :cond_2
    new-instance v3, Ljava/io/InputStreamReader;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->encoding:Ljava/lang/String;

    invoke-direct {v3, v2, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 166
    :goto_0
    new-instance v4, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;

    invoke-direct {v4}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;-><init>()V

    .line 167
    invoke-virtual {v4, v3}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setPrimaryReader(Ljava/io/Reader;)V

    .line 168
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->filterChains:Ljava/util/Vector;

    invoke-virtual {v4, v3}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setFilterChains(Ljava/util/Vector;)V

    .line 169
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/LoadProperties;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    invoke-virtual {v4, v3}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 170
    invoke-virtual {v4}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->getAssembledReader()Ljava/io/Reader;

    move-result-object v3

    .line 172
    invoke-virtual {v4, v3}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->readFully(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 174
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_5

    .line 175
    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 176
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 179
    :cond_3
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->encoding:Ljava/lang/String;

    if-nez v0, :cond_4

    .line 180
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    :goto_1
    move-object v1, v0

    goto :goto_2

    .line 182
    :cond_4
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->encoding:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    goto :goto_1

    .line 184
    :goto_2
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 185
    invoke-virtual {v0, v1}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 187
    new-instance v3, Lorg/apache/tools/ant/taskdefs/Property;

    invoke-direct {v3}, Lorg/apache/tools/ant/taskdefs/Property;-><init>()V

    .line 188
    invoke-virtual {v3, p0}, Lorg/apache/tools/ant/taskdefs/Property;->bindToOwner(Lorg/apache/tools/ant/Task;)V

    .line 189
    invoke-virtual {v3, v0}, Lorg/apache/tools/ant/taskdefs/Property;->addProperties(Ljava/util/Properties;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 196
    :cond_5
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 197
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_4

    :catch_0
    move-exception v0

    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v2, v1

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v2, v1

    .line 193
    :goto_3
    :try_start_2
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Unable to load file: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 194
    new-instance v4, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/LoadProperties;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v5

    invoke-direct {v4, v3, v0, v5}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    move-exception v0

    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    .line 196
    :goto_4
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 197
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    throw v0

    .line 143
    :cond_6
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "A source resource is required."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 131
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/LoadProperties;->assertSrcIsJavaResource()V

    .line 132
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    check-cast v0, Lorg/apache/tools/ant/types/resources/JavaResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/JavaResource;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .locals 1

    .line 103
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/LoadProperties;->assertSrcIsJavaResource()V

    .line 104
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    check-cast v0, Lorg/apache/tools/ant/types/resources/JavaResource;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/JavaResource;->setClasspath(Lorg/apache/tools/ant/types/Path;)V

    return-void
.end method

.method public setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 122
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/LoadProperties;->assertSrcIsJavaResource()V

    .line 123
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    check-cast v0, Lorg/apache/tools/ant/types/resources/JavaResource;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/JavaResource;->setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public final setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setResource(Ljava/lang/String;)V
    .locals 1

    .line 79
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/LoadProperties;->assertSrcIsJavaResource()V

    .line 80
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadProperties;->src:Lorg/apache/tools/ant/types/Resource;

    check-cast v0, Lorg/apache/tools/ant/types/resources/JavaResource;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/JavaResource;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public final setSrcFile(Ljava/io/File;)V
    .locals 1

    .line 70
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/LoadProperties;->addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method
