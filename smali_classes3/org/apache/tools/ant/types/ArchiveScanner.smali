.class public abstract Lorg/apache/tools/ant/types/ArchiveScanner;
.super Lorg/apache/tools/ant/DirectoryScanner;
.source "ArchiveScanner.java"


# instance fields
.field private dirEntries:Ljava/util/TreeMap;

.field private encoding:Ljava/lang/String;

.field private fileEntries:Ljava/util/TreeMap;

.field private lastScannedResource:Lorg/apache/tools/ant/types/Resource;

.field private matchDirEntries:Ljava/util/TreeMap;

.field private matchFileEntries:Ljava/util/TreeMap;

.field private src:Lorg/apache/tools/ant/types/Resource;

.field protected srcFile:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lorg/apache/tools/ant/DirectoryScanner;-><init>()V

    .line 63
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->fileEntries:Ljava/util/TreeMap;

    .line 68
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->dirEntries:Ljava/util/TreeMap;

    .line 73
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchFileEntries:Ljava/util/TreeMap;

    .line 78
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchDirEntries:Ljava/util/TreeMap;

    return-void
.end method

.method private scanme()V
    .locals 9

    .line 303
    new-instance v0, Lorg/apache/tools/ant/types/Resource;

    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v2

    iget-object v3, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/apache/tools/ant/types/Resource;-><init>(Ljava/lang/String;ZJ)V

    .line 307
    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->lastScannedResource:Lorg/apache/tools/ant/types/Resource;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->lastScannedResource:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v1

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    return-void

    .line 313
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->init()V

    .line 315
    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->fileEntries:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->clear()V

    .line 316
    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->dirEntries:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->clear()V

    .line 317
    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchFileEntries:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->clear()V

    .line 318
    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchDirEntries:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->clear()V

    .line 319
    iget-object v3, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    iget-object v4, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->encoding:Ljava/lang/String;

    iget-object v5, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->fileEntries:Ljava/util/TreeMap;

    iget-object v6, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchFileEntries:Ljava/util/TreeMap;

    iget-object v7, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->dirEntries:Ljava/util/TreeMap;

    iget-object v8, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchDirEntries:Ljava/util/TreeMap;

    move-object v2, p0

    invoke-virtual/range {v2 .. v8}, Lorg/apache/tools/ant/types/ArchiveScanner;->fillMapsFromArchive(Lorg/apache/tools/ant/types/Resource;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    .line 323
    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->lastScannedResource:Lorg/apache/tools/ant/types/Resource;

    return-void
.end method

.method protected static final trimSeparator(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "/"

    .line 332
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method


# virtual methods
.method protected abstract fillMapsFromArchive(Lorg/apache/tools/ant/types/Resource;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V
.end method

.method public getIncludedDirectories()[Ljava/lang/String;
    .locals 2

    .line 169
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    .line 170
    invoke-super {p0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedDirectories()[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 172
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->scanme()V

    .line 173
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchDirEntries:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 174
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getIncludedDirsCount()I
    .locals 1

    .line 183
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    .line 184
    invoke-super {p0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedDirsCount()I

    move-result v0

    return v0

    .line 186
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->scanme()V

    .line 187
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchDirEntries:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v0

    return v0
.end method

.method public getIncludedFiles()[Ljava/lang/String;
    .locals 2

    .line 139
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    .line 140
    invoke-super {p0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 142
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->scanme()V

    .line 143
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchFileEntries:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 144
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getIncludedFilesCount()I
    .locals 1

    .line 153
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    .line 154
    invoke-super {p0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFilesCount()I

    move-result v0

    return v0

    .line 156
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->scanme()V

    .line 157
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchFileEntries:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v0

    return v0
.end method

.method public getResource(Ljava/lang/String;)Lorg/apache/tools/ant/types/Resource;
    .locals 7

    .line 252
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    .line 253
    invoke-super {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->getResource(Ljava/lang/String;)Lorg/apache/tools/ant/types/Resource;

    move-result-object p1

    return-object p1

    :cond_0
    const-string v0, ""

    .line 255
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 257
    new-instance p1, Lorg/apache/tools/ant/types/Resource;

    const/4 v3, 0x1

    const-wide v4, 0x7fffffffffffffffL

    const/4 v6, 0x1

    const-string v2, ""

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lorg/apache/tools/ant/types/Resource;-><init>(Ljava/lang/String;ZJZ)V

    return-object p1

    .line 260
    :cond_1
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->scanme()V

    .line 261
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->fileEntries:Ljava/util/TreeMap;

    invoke-virtual {v0, p1}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 262
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->fileEntries:Ljava/util/TreeMap;

    invoke-virtual {v0, p1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    return-object p1

    .line 264
    :cond_2
    invoke-static {p1}, Lorg/apache/tools/ant/types/ArchiveScanner;->trimSeparator(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 266
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->dirEntries:Ljava/util/TreeMap;

    invoke-virtual {v0, p1}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 267
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->dirEntries:Ljava/util/TreeMap;

    invoke-virtual {v0, p1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    return-object p1

    .line 269
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/types/Resource;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/Resource;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method getResourceDirectories()Ljava/util/Iterator;
    .locals 3

    .line 209
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    .line 210
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->getBasedir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->getIncludedDirectories()[Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/types/resources/FileResourceIterator;-><init>(Ljava/io/File;[Ljava/lang/String;)V

    return-object v0

    .line 212
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->scanme()V

    .line 213
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchDirEntries:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method getResourceFiles()Ljava/util/Iterator;
    .locals 3

    .line 196
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    .line 197
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->getBasedir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/types/resources/FileResourceIterator;-><init>(Ljava/io/File;[Ljava/lang/String;)V

    return-object v0

    .line 199
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveScanner;->scanme()V

    .line 200
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->matchFileEntries:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public init()V
    .locals 3

    .line 220
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->includes:[Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 222
    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->includes:[Ljava/lang/String;

    .line 223
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->includes:[Ljava/lang/String;

    const-string v2, "**"

    aput-object v2, v0, v1

    .line 225
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->excludes:[Ljava/lang/String;

    if-nez v0, :cond_1

    new-array v0, v1, [Ljava/lang/String;

    .line 226
    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->excludes:[Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public match(Ljava/lang/String;)Z
    .locals 2

    .line 240
    sget-char v0, Ljava/io/File;->separatorChar:C

    const/16 v1, 0x2f

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    sget-char v0, Ljava/io/File;->separatorChar:C

    const/16 v1, 0x5c

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 242
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveScanner;->isIncluded(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveScanner;->isExcluded(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public scan()V
    .locals 1

    .line 92
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    return-void

    .line 95
    :cond_0
    invoke-super {p0}, Lorg/apache/tools/ant/DirectoryScanner;->scan()V

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setSrc(Ljava/io/File;)V
    .locals 1

    .line 105
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ArchiveScanner;->setSrc(Lorg/apache/tools/ant/types/Resource;)V

    return-void
.end method

.method public setSrc(Lorg/apache/tools/ant/types/Resource;)V
    .locals 1

    .line 115
    iput-object p1, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->src:Lorg/apache/tools/ant/types/Resource;

    .line 116
    instance-of v0, p1, Lorg/apache/tools/ant/types/resources/FileResource;

    if-eqz v0, :cond_0

    .line 117
    check-cast p1, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/types/ArchiveScanner;->srcFile:Ljava/io/File;

    :cond_0
    return-void
.end method
