.class public Lorg/apache/tools/ant/types/resources/ZipResource;
.super Lorg/apache/tools/ant/types/resources/ArchiveResource;
.source "ZipResource.java"


# instance fields
.field private encoding:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/lang/String;Lorg/apache/tools/zip/ZipEntry;)V
    .locals 1

    const/4 v0, 0x1

    .line 57
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;-><init>(Ljava/io/File;Z)V

    .line 58
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/types/resources/ZipResource;->setEncoding(Ljava/lang/String;)V

    .line 59
    invoke-direct {p0, p3}, Lorg/apache/tools/ant/types/resources/ZipResource;->setEntry(Lorg/apache/tools/zip/ZipEntry;)V

    return-void
.end method

.method private setEntry(Lorg/apache/tools/zip/ZipEntry;)V
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 192
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/ZipResource;->setExists(Z)V

    return-void

    .line 195
    :cond_0
    invoke-virtual {p1}, Lorg/apache/tools/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/ZipResource;->setName(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 196
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/ZipResource;->setExists(Z)V

    .line 197
    invoke-virtual {p1}, Lorg/apache/tools/zip/ZipEntry;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/types/resources/ZipResource;->setLastModified(J)V

    .line 198
    invoke-virtual {p1}, Lorg/apache/tools/zip/ZipEntry;->isDirectory()Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/ZipResource;->setDirectory(Z)V

    .line 199
    invoke-virtual {p1}, Lorg/apache/tools/zip/ZipEntry;->getSize()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/types/resources/ZipResource;->setSize(J)V

    .line 200
    invoke-virtual {p1}, Lorg/apache/tools/zip/ZipEntry;->getUnixMode()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/ZipResource;->setMode(I)V

    return-void
.end method


# virtual methods
.method public addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 1

    .line 85
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 86
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->isFilesystemOnly()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 87
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "only filesystem resources are supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected fetchEntry()V
    .locals 5

    const/4 v0, 0x0

    .line 174
    :try_start_0
    new-instance v1, Lorg/apache/tools/zip/ZipFile;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getZipfile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getEncoding()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lorg/apache/tools/zip/ZipFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 175
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/apache/tools/zip/ZipFile;->getEntry(Ljava/lang/String;)Lorg/apache/tools/zip/ZipEntry;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/types/resources/ZipResource;->setEntry(Lorg/apache/tools/zip/ZipEntry;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 182
    :try_start_2
    invoke-virtual {v1}, Lorg/apache/tools/zip/ZipFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    return-void

    :catchall_0
    move-exception v0

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_1

    :catch_1
    move-exception v0

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_0

    :catchall_1
    move-exception v1

    goto :goto_1

    :catch_2
    move-exception v1

    .line 177
    :goto_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/types/resources/ZipResource;->log(Ljava/lang/String;I)V

    .line 178
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_1
    if-eqz v0, :cond_0

    .line 182
    :try_start_4
    invoke-virtual {v0}, Lorg/apache/tools/zip/ZipFile;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 180
    :catch_3
    :cond_0
    throw v1
.end method

.method public getEncoding()Ljava/lang/String;
    .locals 1

    .line 105
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/ZipResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getEncoding()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ZipResource;->encoding:Ljava/lang/String;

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

    .line 127
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 128
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    .line 130
    :cond_0
    new-instance v0, Lorg/apache/tools/zip/ZipFile;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getZipfile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getEncoding()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/zip/ZipFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 131
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/zip/ZipFile;->getEntry(Ljava/lang/String;)Lorg/apache/tools/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 137
    new-instance v2, Lorg/apache/tools/ant/types/resources/ZipResource$1;

    invoke-virtual {v0, v1}, Lorg/apache/tools/zip/ZipFile;->getInputStream(Lorg/apache/tools/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v2, p0, v1, v0}, Lorg/apache/tools/ant/types/resources/ZipResource$1;-><init>(Lorg/apache/tools/ant/types/resources/ZipResource;Ljava/io/InputStream;Lorg/apache/tools/zip/ZipFile;)V

    return-object v2

    .line 133
    :cond_1
    invoke-virtual {v0}, Lorg/apache/tools/zip/ZipFile;->close()V

    .line 134
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "no entry "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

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

    .line 161
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 162
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    return-object v0

    .line 164
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Use the zip task for zip output."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getZipfile()Ljava/io/File;
    .locals 1

    .line 75
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/FileResource;

    .line 76
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 96
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->checkAttributesAllowed()V

    .line 97
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/ZipResource;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 114
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ZipResource;->encoding:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 117
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 115
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ZipResource;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setZipfile(Ljava/io/File;)V
    .locals 0

    .line 67
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/ZipResource;->setArchive(Ljava/io/File;)V

    return-void
.end method
