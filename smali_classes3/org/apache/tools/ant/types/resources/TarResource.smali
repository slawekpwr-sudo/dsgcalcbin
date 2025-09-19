.class public Lorg/apache/tools/ant/types/resources/TarResource;
.super Lorg/apache/tools/ant/types/resources/ArchiveResource;
.source "TarResource.java"


# instance fields
.field private gid:I

.field private groupName:Ljava/lang/String;

.field private uid:I

.field private userName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;-><init>()V

    const-string v0, ""

    .line 38
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/TarResource;->userName:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/TarResource;->groupName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/apache/tools/tar/TarEntry;)V
    .locals 1

    const/4 v0, 0x1

    .line 56
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;-><init>(Ljava/io/File;Z)V

    const-string p1, ""

    .line 38
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/TarResource;->userName:Ljava/lang/String;

    .line 39
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/TarResource;->groupName:Ljava/lang/String;

    .line 57
    invoke-direct {p0, p2}, Lorg/apache/tools/ant/types/resources/TarResource;->setEntry(Lorg/apache/tools/tar/TarEntry;)V

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/tar/TarEntry;)V
    .locals 1

    const/4 v0, 0x1

    .line 67
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;-><init>(Lorg/apache/tools/ant/types/Resource;Z)V

    const-string p1, ""

    .line 38
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/TarResource;->userName:Ljava/lang/String;

    .line 39
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/TarResource;->groupName:Ljava/lang/String;

    .line 68
    invoke-direct {p0, p2}, Lorg/apache/tools/ant/types/resources/TarResource;->setEntry(Lorg/apache/tools/tar/TarEntry;)V

    return-void
.end method

.method private setEntry(Lorg/apache/tools/tar/TarEntry;)V
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 179
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/TarResource;->setExists(Z)V

    return-void

    .line 182
    :cond_0
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/TarResource;->setName(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 183
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/TarResource;->setExists(Z)V

    .line 184
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getModTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/types/resources/TarResource;->setLastModified(J)V

    .line 185
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->isDirectory()Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/TarResource;->setDirectory(Z)V

    .line 186
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getSize()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/types/resources/TarResource;->setSize(J)V

    .line 187
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getMode()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/TarResource;->setMode(I)V

    .line 188
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getUserName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/TarResource;->userName:Ljava/lang/String;

    .line 189
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getGroupName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/TarResource;->groupName:Ljava/lang/String;

    .line 190
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getUserId()I

    move-result v0

    iput v0, p0, Lorg/apache/tools/ant/types/resources/TarResource;->uid:I

    .line 191
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getGroupId()I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/types/resources/TarResource;->gid:I

    return-void
.end method


# virtual methods
.method protected fetchEntry()V
    .locals 5

    .line 155
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    const/4 v1, 0x0

    .line 158
    :try_start_0
    new-instance v2, Lorg/apache/tools/tar/TarInputStream;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Lorg/apache/tools/tar/TarInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 160
    :cond_0
    :try_start_1
    invoke-virtual {v2}, Lorg/apache/tools/tar/TarInputStream;->getNextEntry()Lorg/apache/tools/tar/TarEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 161
    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 162
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/types/resources/TarResource;->setEntry(Lorg/apache/tools/tar/TarEntry;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 171
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    return-void

    :cond_1
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 174
    invoke-direct {p0, v1}, Lorg/apache/tools/ant/types/resources/TarResource;->setEntry(Lorg/apache/tools/tar/TarEntry;)V

    return-void

    :catchall_0
    move-exception v0

    move-object v1, v2

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v1, v2

    goto :goto_0

    :catchall_1
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 167
    :goto_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/types/resources/TarResource;->log(Ljava/lang/String;I)V

    .line 168
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_1
    if-eqz v1, :cond_2

    .line 171
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 170
    :cond_2
    throw v0
.end method

.method public getGid()I
    .locals 1

    .line 145
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/TarResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/TarResource;->getGid()I

    move-result v0

    return v0

    .line 148
    :cond_0
    iget v0, p0, Lorg/apache/tools/ant/types/resources/TarResource;->uid:I

    return v0
.end method

.method public getGroup()Ljava/lang/String;
    .locals 1

    .line 125
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/TarResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/TarResource;->getGroup()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 128
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/TarResource;->groupName:Ljava/lang/String;

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    .line 81
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    .line 82
    new-instance v1, Lorg/apache/tools/tar/TarInputStream;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/apache/tools/tar/TarInputStream;-><init>(Ljava/io/InputStream;)V

    .line 84
    :cond_1
    invoke-virtual {v1}, Lorg/apache/tools/tar/TarInputStream;->getNextEntry()Lorg/apache/tools/tar/TarEntry;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 85
    invoke-virtual {v0}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v1

    .line 90
    :cond_2
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 91
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "no entry "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    return-object v0

    .line 107
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use the tar task for tar output."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getUid()I
    .locals 1

    .line 135
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/TarResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/TarResource;->getUid()I

    move-result v0

    return v0

    .line 138
    :cond_0
    iget v0, p0, Lorg/apache/tools/ant/types/resources/TarResource;->uid:I

    return v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 115
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 116
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/TarResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/TarResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/TarResource;->getUserName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 118
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/TarResource;->userName:Ljava/lang/String;

    return-object v0
.end method
