.class public abstract Lorg/apache/tools/ant/types/resources/ArchiveResource;
.super Lorg/apache/tools/ant/types/Resource;
.source "ArchiveResource.java"


# static fields
.field private static final NULL_ARCHIVE:I


# instance fields
.field private archive:Lorg/apache/tools/ant/types/Resource;

.field private haveEntry:Z

.field private mode:I

.field private modeSet:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "null archive"

    .line 32
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/types/Resource;->getMagicNumber([B)I

    move-result v0

    sput v0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->NULL_ARCHIVE:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->haveEntry:Z

    .line 37
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->modeSet:Z

    .line 38
    iput v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->mode:I

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;-><init>(Ljava/io/File;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Z)V
    .locals 1

    .line 61
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->haveEntry:Z

    .line 37
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->modeSet:Z

    .line 38
    iput v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->mode:I

    .line 62
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->setArchive(Ljava/io/File;)V

    .line 63
    iput-boolean p2, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->haveEntry:Z

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/types/Resource;Z)V
    .locals 1

    .line 72
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->haveEntry:Z

    .line 37
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->modeSet:Z

    .line 38
    iput v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->mode:I

    .line 73
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 74
    iput-boolean p2, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->haveEntry:Z

    return-void
.end method

.method private declared-synchronized checkEntry()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    monitor-enter p0

    .line 244
    :try_start_0
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->haveEntry:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 245
    monitor-exit p0

    return-void

    .line 247
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 251
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 255
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 258
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1

    .line 261
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->fetchEntry()V

    const/4 v0, 0x1

    .line 262
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->haveEntry:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 263
    monitor-exit p0

    return-void

    .line 259
    :cond_1
    :try_start_2
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v0, " denotes a directory."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 256
    :cond_2
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, " does not exist."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 253
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "archive attribute not set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 249
    :cond_4
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "entry name not set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 2

    .line 102
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->checkChildrenAllowed()V

    .line 103
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->archive:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_1

    .line 107
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 111
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->archive:Lorg/apache/tools/ant/types/Resource;

    return-void

    .line 108
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "only single argument resource collections are supported as archives"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 104
    :cond_1
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "you must not specify more than one archive"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    .line 201
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/Resource;->compareTo(Ljava/lang/Object;)I

    move-result p1

    :goto_0
    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 214
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->isReference()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 215
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 217
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    return v2

    .line 220
    :cond_2
    check-cast p1, Lorg/apache/tools/ant/types/resources/ArchiveResource;

    .line 221
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/apache/tools/ant/types/Resource;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected abstract fetchEntry()V
.end method

.method public getArchive()Lorg/apache/tools/ant/types/Resource;
    .locals 1

    .line 119
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/ArchiveResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->archive:Lorg/apache/tools/ant/types/Resource;

    :goto_0
    return-object v0
.end method

.method public getLastModified()J
    .locals 2

    .line 128
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 129
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v0

    return-wide v0

    .line 131
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->checkEntry()V

    .line 132
    invoke-super {p0}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMode()I
    .locals 1

    .line 176
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/ArchiveResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getMode()I

    move-result v0

    return v0

    .line 179
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->checkEntry()V

    .line 180
    iget v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->mode:I

    return v0
.end method

.method public getSize()J
    .locals 2

    .line 140
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getSize()J

    move-result-wide v0

    return-wide v0

    .line 143
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->checkEntry()V

    .line 144
    invoke-super {p0}, Lorg/apache/tools/ant/types/Resource;->getSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    .line 230
    invoke-super {p0}, Lorg/apache/tools/ant/types/Resource;->hashCode()I

    move-result v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v1

    if-nez v1, :cond_0

    sget v1, Lorg/apache/tools/ant/types/resources/ArchiveResource;->NULL_ARCHIVE:I

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->hashCode()I

    move-result v1

    :goto_0
    mul-int v0, v0, v1

    return v0
.end method

.method public isDirectory()Z
    .locals 1

    .line 152
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 153
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isDirectory()Z

    move-result v0

    return v0

    .line 155
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->checkEntry()V

    .line 156
    invoke-super {p0}, Lorg/apache/tools/ant/types/Resource;->isDirectory()Z

    move-result v0

    return v0
.end method

.method public isExists()Z
    .locals 1

    .line 164
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v0

    return v0

    .line 167
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->checkEntry()V

    .line 168
    invoke-super {p0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v0

    return v0
.end method

.method public setArchive(Ljava/io/File;)V
    .locals 1

    .line 82
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->checkAttributesAllowed()V

    .line 83
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->archive:Lorg/apache/tools/ant/types/Resource;

    return-void
.end method

.method public setMode(I)V
    .locals 0

    .line 91
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->checkAttributesAllowed()V

    .line 92
    iput p1, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->mode:I

    const/4 p1, 0x1

    .line 93
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->modeSet:Z

    return-void
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 188
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->archive:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;->modeSet:Z

    if-nez v0, :cond_0

    .line 191
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/Resource;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 189
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 239
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getArchive()Lorg/apache/tools/ant/types/Resource;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
