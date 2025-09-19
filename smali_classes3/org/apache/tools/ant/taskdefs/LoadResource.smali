.class public Lorg/apache/tools/ant/taskdefs/LoadResource;
.super Lorg/apache/tools/ant/Task;
.source "LoadResource.java"


# instance fields
.field private encoding:Ljava/lang/String;

.field private failOnError:Z

.field private final filterChains:Ljava/util/Vector;

.field private property:Ljava/lang/String;

.field private quiet:Z

.field private src:Lorg/apache/tools/ant/types/Resource;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->failOnError:Z

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->quiet:Z

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->encoding:Ljava/lang/String;

    .line 67
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->property:Ljava/lang/String;

    .line 72
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->filterChains:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 2

    .line 227
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 231
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->src:Lorg/apache/tools/ant/types/Resource;

    return-void

    .line 228
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "only single argument resource collections are supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final addFilterChain(Lorg/apache/tools/ant/types/FilterChain;)V
    .locals 1

    .line 219
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->filterChains:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public final execute()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->src:Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_e

    .line 132
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->property:Ljava/lang/String;

    if-eqz v0, :cond_d

    .line 135
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->quiet:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->failOnError:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "quiet and failonerror cannot both be set to true"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 139
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v0

    if-nez v0, :cond_3

    .line 140
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, " doesn\'t exist"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 141
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->failOnError:Z

    if-nez v1, :cond_2

    .line 144
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->quiet:Z

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/LoadResource;->log(Ljava/lang/String;I)V

    return-void

    .line 142
    :cond_2
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    const/4 v0, 0x0

    .line 151
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "loading "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v2, " into property "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->property:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/LoadResource;->log(Ljava/lang/String;I)V

    const/4 v1, 0x0

    .line 154
    :try_start_0
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Resource;->getSize()J

    move-result-wide v3

    .line 155
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "resource size = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-wide/16 v6, -0x1

    cmp-long v8, v3, v6

    if-eqz v8, :cond_4

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_4
    const-string v6, "unknown"

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    invoke-virtual {p0, v5, v6}, Lorg/apache/tools/ant/taskdefs/LoadResource;->log(Ljava/lang/String;I)V

    long-to-int v4, v3

    .line 161
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 162
    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-direct {v3, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 163
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->encoding:Ljava/lang/String;

    if-nez v5, :cond_5

    .line 164
    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    goto :goto_2

    .line 166
    :cond_5
    new-instance v5, Ljava/io/InputStreamReader;

    iget-object v7, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->encoding:Ljava/lang/String;

    invoke-direct {v5, v3, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    :goto_2
    const-string v3, ""

    if-eqz v4, :cond_7

    .line 171
    new-instance v3, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;

    invoke-direct {v3}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;-><init>()V

    if-eqz v8, :cond_6

    .line 173
    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setBufferSize(I)V

    .line 175
    :cond_6
    invoke-virtual {v3, v5}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setPrimaryReader(Ljava/io/Reader;)V

    .line 176
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->filterChains:Ljava/util/Vector;

    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setFilterChains(Ljava/util/Vector;)V

    .line 177
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/LoadResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 178
    invoke-virtual {v3}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->getAssembledReader()Ljava/io/Reader;

    move-result-object v4

    .line 180
    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->readFully(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    .line 182
    :cond_7
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "Do not set property "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->property:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v5, " as its length is 0."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lorg/apache/tools/ant/taskdefs/LoadResource;->log(Ljava/lang/String;)V

    :goto_3
    if-eqz v3, :cond_9

    .line 186
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_9

    .line 187
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/LoadResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->property:Ljava/lang/String;

    invoke-virtual {v4, v5, v3}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "loaded "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v5, " characters"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4, v2}, Lorg/apache/tools/ant/taskdefs/LoadResource;->log(Ljava/lang/String;I)V

    .line 190
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->property:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v5, " := "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v6}, Lorg/apache/tools/ant/taskdefs/LoadResource;->log(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v1

    goto :goto_6

    :catch_0
    move-exception v3

    .line 203
    :try_start_1
    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->failOnError:Z

    if-nez v4, :cond_a

    .line 206
    invoke-virtual {v3}, Lorg/apache/tools/ant/BuildException;->getMessage()Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->quiet:Z

    if-eqz v4, :cond_8

    const/4 v1, 0x3

    :cond_8
    invoke-virtual {p0, v3, v1}, Lorg/apache/tools/ant/taskdefs/LoadResource;->log(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 210
    :cond_9
    :goto_4
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    goto :goto_5

    .line 204
    :cond_a
    :try_start_2
    throw v3

    :catch_1
    move-exception v3

    .line 195
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "Unable to load resource: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    .line 197
    iget-boolean v5, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->failOnError:Z

    if-nez v5, :cond_c

    .line 200
    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->quiet:Z

    if-eqz v3, :cond_b

    const/4 v1, 0x3

    :cond_b
    invoke-virtual {p0, v4, v1}, Lorg/apache/tools/ant/taskdefs/LoadResource;->log(Ljava/lang/String;I)V

    goto :goto_4

    :goto_5
    return-void

    .line 198
    :cond_c
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/LoadResource;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v1, v4, v3, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 210
    :goto_6
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    throw v1

    .line 133
    :cond_d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "output property not defined"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 130
    :cond_e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "source resource not defined"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->encoding:Ljava/lang/String;

    return-void
.end method

.method public final setFailonerror(Z)V
    .locals 0

    .line 106
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->failOnError:Z

    return-void
.end method

.method public final setProperty(Ljava/lang/String;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->property:Ljava/lang/String;

    return-void
.end method

.method public setQuiet(Z)V
    .locals 0

    .line 115
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->quiet:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 117
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/LoadResource;->failOnError:Z

    :cond_0
    return-void
.end method
