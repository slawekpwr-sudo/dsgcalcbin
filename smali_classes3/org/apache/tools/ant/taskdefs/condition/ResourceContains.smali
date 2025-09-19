.class public Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;
.super Ljava/lang/Object;
.source "ResourceContains.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/condition/Condition;


# instance fields
.field private casesensitive:Z

.field private project:Lorg/apache/tools/ant/Project;

.field private refid:Ljava/lang/String;

.field private resource:Lorg/apache/tools/ant/types/Resource;

.field private substring:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 43
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->casesensitive:Z

    return-void
.end method

.method private resolveRefid()V
    .locals 5

    const/4 v0, 0x0

    .line 80
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 83
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->refid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 84
    instance-of v2, v1, Lorg/apache/tools/ant/types/Resource;

    if-nez v2, :cond_1

    .line 85
    instance-of v2, v1, Lorg/apache/tools/ant/types/ResourceCollection;

    if-eqz v2, :cond_0

    .line 86
    move-object v2, v1

    check-cast v2, Lorg/apache/tools/ant/types/ResourceCollection;

    .line 87
    invoke-interface {v2}, Lorg/apache/tools/ant/types/ResourceCollection;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    .line 88
    invoke-interface {v2}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    .line 91
    :cond_0
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Illegal value at \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->refid:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v4, "\': "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 95
    :cond_1
    :goto_0
    check-cast v1, Lorg/apache/tools/ant/types/Resource;

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->resource:Lorg/apache/tools/ant/types/Resource;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->refid:Ljava/lang/String;

    return-void

    .line 81
    :cond_2
    :try_start_1
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    const-string v2, "Cannot retrieve refid; project unset"

    invoke-direct {v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v1

    .line 97
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->refid:Ljava/lang/String;

    throw v1
.end method

.method private validate()V
    .locals 2

    .line 118
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->resource:Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->refid:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Cannot set both resource and refid"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 121
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->resource:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->refid:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 122
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->resolveRefid()V

    .line 124
    :cond_2
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->resource:Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->substring:Ljava/lang/String;

    if-eqz v0, :cond_3

    return-void

    .line 125
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "both resource and substring are required in <resourcecontains>"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public declared-synchronized eval()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    monitor-enter p0

    .line 136
    :try_start_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->validate()V

    .line 138
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->substring:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 139
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    const-string v2, "Substring is empty; returning true"

    const/4 v3, 0x3

    invoke-virtual {v0, v2, v3}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 143
    :cond_0
    monitor-exit p0

    return v1

    .line 145
    :cond_1
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->resource:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getSize()J

    move-result-wide v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const-wide/16 v4, 0x0

    const/4 v0, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_2

    .line 146
    monitor-exit p0

    return v0

    :cond_2
    const/4 v2, 0x0

    .line 151
    :try_start_2
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->resource:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v5}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 152
    :try_start_3
    invoke-static {v3}, Lorg/apache/tools/ant/util/FileUtils;->safeReadFully(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v2

    .line 153
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->substring:Ljava/lang/String;

    .line 154
    iget-boolean v5, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->casesensitive:Z

    if-nez v5, :cond_3

    .line 155
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 156
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 158
    :cond_3
    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-ltz v2, :cond_4

    const/4 v0, 0x1

    .line 162
    :cond_4
    :try_start_4
    invoke-static {v3}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    move-object v2, v3

    goto :goto_1

    :catch_0
    move-object v2, v3

    goto :goto_0

    :catchall_1
    move-exception v0

    goto :goto_1

    .line 160
    :catch_1
    :goto_0
    :try_start_5
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "There was a problem accessing resource : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->resource:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 162
    :goto_1
    :try_start_6
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getProject()Lorg/apache/tools/ant/Project;
    .locals 1

    .line 58
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->project:Lorg/apache/tools/ant/Project;

    return-object v0
.end method

.method public setCasesensitive(Z)V
    .locals 0

    .line 114
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->casesensitive:Z

    return-void
.end method

.method public setProject(Lorg/apache/tools/ant/Project;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->project:Lorg/apache/tools/ant/Project;

    return-void
.end method

.method public setRefid(Ljava/lang/String;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->refid:Ljava/lang/String;

    return-void
.end method

.method public setResource(Ljava/lang/String;)V
    .locals 2

    .line 66
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->resource:Lorg/apache/tools/ant/types/Resource;

    return-void
.end method

.method public setSubstring(Ljava/lang/String;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/condition/ResourceContains;->substring:Ljava/lang/String;

    return-void
.end method
