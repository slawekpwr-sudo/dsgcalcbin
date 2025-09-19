.class public abstract Lorg/apache/tools/ant/types/resources/CompressedResource;
.super Lorg/apache/tools/ant/types/Resource;
.source "CompressedResource.java"


# static fields
.field private static final BUFFER_SIZE:I = 0x2000


# instance fields
.field private resource:Lorg/apache/tools/ant/types/Resource;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    .line 54
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/CompressedResource;->addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method private getResource()Lorg/apache/tools/ant/types/Resource;
    .locals 2

    .line 298
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 299
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    return-object v0

    .line 300
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/CompressedResource;->resource:Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_1

    return-object v0

    .line 301
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "no resource specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 2

    .line 62
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->checkChildrenAllowed()V

    .line 63
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/CompressedResource;->resource:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_1

    .line 67
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 71
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/CompressedResource;->resource:Lorg/apache/tools/ant/types/Resource;

    return-void

    .line 68
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "only single argument resource collections are supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 64
    :cond_1
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "you must not specify more than one resource"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 196
    :cond_0
    instance-of v0, p1, Lorg/apache/tools/ant/types/resources/CompressedResource;

    if-eqz v0, :cond_1

    .line 197
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    check-cast p1, Lorg/apache/tools/ant/types/resources/CompressedResource;

    invoke-direct {p1}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Resource;->compareTo(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 200
    :cond_1
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Resource;->compareTo(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method protected abstract getCompressionName()Ljava/lang/String;
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 222
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->wrapStream(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getLastModified()J
    .locals 2

    .line 117
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v0

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 79
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 236
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 238
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->wrapStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getSize()J
    .locals 5

    .line 154
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->isExists()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 157
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const/16 v1, 0x2000

    new-array v1, v1, [B

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 161
    :goto_0
    array-length v4, v1

    invoke-virtual {v0, v1, v2, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v4, :cond_0

    add-int/2addr v3, v4

    goto :goto_0

    :cond_0
    int-to-long v1, v3

    .line 172
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    return-wide v1

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 166
    :try_start_1
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "caught exception while reading "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 172
    :goto_1
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 169
    throw v1

    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public hashCode()I
    .locals 1

    .line 208
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->hashCode()I

    move-result v0

    return v0
.end method

.method public isDirectory()Z
    .locals 1

    .line 135
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isDirectory()Z

    move-result v0

    return v0
.end method

.method public isExists()Z
    .locals 1

    .line 98
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v0

    return v0
.end method

.method public isFilesystemOnly()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setDirectory(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 144
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "you can\'t change the directory state of a  compressed resource"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setExists(Z)V
    .locals 1

    .line 106
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "you can\'t change the exists state of a  compressed resource"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setLastModified(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 126
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "you can\'t change the timestamp of a  compressed resource"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 89
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "you can\'t change the name of a compressed resource"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 266
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/CompressedResource;->resource:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    .line 269
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/Resource;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 267
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setSize(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 182
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "you can\'t change the size of a  compressed resource"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 257
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getCompressionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " compressed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/CompressedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected abstract wrapStream(Ljava/io/InputStream;)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract wrapStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
