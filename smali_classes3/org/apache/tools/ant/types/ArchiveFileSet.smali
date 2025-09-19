.class public abstract Lorg/apache/tools/ant/types/ArchiveFileSet;
.super Lorg/apache/tools/ant/types/FileSet;
.source "ArchiveFileSet.java"


# static fields
.field private static final BASE_OCTAL:I = 0x8

.field public static final DEFAULT_DIR_MODE:I = 0x41ed

.field public static final DEFAULT_FILE_MODE:I = 0x81a4


# instance fields
.field private dirMode:I

.field private dirModeHasBeenSet:Z

.field private fileMode:I

.field private fileModeHasBeenSet:Z

.field private fullpath:Ljava/lang/String;

.field private hasDir:Z

.field private prefix:Ljava/lang/String;

.field private src:Lorg/apache/tools/ant/types/Resource;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 70
    invoke-direct {p0}, Lorg/apache/tools/ant/types/FileSet;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    const-string v0, ""

    .line 59
    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->prefix:Ljava/lang/String;

    .line 60
    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fullpath:Ljava/lang/String;

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->hasDir:Z

    const v1, 0x81a4

    .line 62
    iput v1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileMode:I

    const/16 v1, 0x41ed

    .line 63
    iput v1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirMode:I

    .line 65
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileModeHasBeenSet:Z

    .line 66
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirModeHasBeenSet:Z

    return-void
.end method

.method protected constructor <init>(Lorg/apache/tools/ant/types/ArchiveFileSet;)V
    .locals 2

    .line 86
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/FileSet;-><init>(Lorg/apache/tools/ant/types/FileSet;)V

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    const-string v0, ""

    .line 59
    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->prefix:Ljava/lang/String;

    .line 60
    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fullpath:Ljava/lang/String;

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->hasDir:Z

    const v1, 0x81a4

    .line 62
    iput v1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileMode:I

    const/16 v1, 0x41ed

    .line 63
    iput v1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirMode:I

    .line 65
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileModeHasBeenSet:Z

    .line 66
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirModeHasBeenSet:Z

    .line 87
    iget-object v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    .line 88
    iget-object v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->prefix:Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->prefix:Ljava/lang/String;

    .line 89
    iget-object v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->fullpath:Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fullpath:Ljava/lang/String;

    .line 90
    iget-boolean v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->hasDir:Z

    iput-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->hasDir:Z

    .line 91
    iget v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileMode:I

    iput v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileMode:I

    .line 92
    iget v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirMode:I

    iput v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirMode:I

    .line 93
    iget-boolean v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileModeHasBeenSet:Z

    iput-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileModeHasBeenSet:Z

    .line 94
    iget-boolean p1, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirModeHasBeenSet:Z

    iput-boolean p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirModeHasBeenSet:Z

    return-void
.end method

.method protected constructor <init>(Lorg/apache/tools/ant/types/FileSet;)V
    .locals 1

    .line 78
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/FileSet;-><init>(Lorg/apache/tools/ant/types/FileSet;)V

    const/4 p1, 0x0

    .line 58
    iput-object p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    const-string p1, ""

    .line 59
    iput-object p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->prefix:Ljava/lang/String;

    .line 60
    iput-object p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fullpath:Ljava/lang/String;

    const/4 p1, 0x0

    .line 61
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->hasDir:Z

    const v0, 0x81a4

    .line 62
    iput v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileMode:I

    const/16 v0, 0x41ed

    .line 63
    iput v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirMode:I

    .line 65
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileModeHasBeenSet:Z

    .line 66
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirModeHasBeenSet:Z

    return-void
.end method

.method private checkArchiveAttributesAllowed()V
    .locals 2

    .line 485
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRefid()Lorg/apache/tools/ant/types/Reference;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lorg/apache/tools/ant/types/ArchiveFileSet;

    if-eqz v0, :cond_1

    .line 490
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->checkAttributesAllowed()V

    :cond_1
    return-void
.end method


# virtual methods
.method public addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 2

    .line 117
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->checkChildrenAllowed()V

    .line 118
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 122
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->setSrcResource(Lorg/apache/tools/ant/types/Resource;)V

    return-void

    .line 119
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "only single argument resource collections are supported as archives"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public clone()Ljava/lang/Object;
    .locals 1

    .line 423
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 424
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ArchiveFileSet;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->clone()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 426
    :cond_0
    invoke-super {p0}, Lorg/apache/tools/ant/types/FileSet;->clone()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected configureFileSet(Lorg/apache/tools/ant/types/ArchiveFileSet;)V
    .locals 1

    .line 408
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->prefix:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->setPrefix(Ljava/lang/String;)V

    .line 409
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fullpath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->setFullpath(Ljava/lang/String;)V

    .line 410
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileModeHasBeenSet:Z

    iput-boolean v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileModeHasBeenSet:Z

    .line 411
    iget v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileMode:I

    iput v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileMode:I

    .line 412
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirModeHasBeenSet:Z

    iput-boolean v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirModeHasBeenSet:Z

    .line 413
    iget v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirMode:I

    iput v0, p1, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirMode:I

    return-void
.end method

.method public getDirMode()I
    .locals 1

    .line 473
    iget v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirMode:I

    return v0
.end method

.method public getDirMode(Lorg/apache/tools/ant/Project;)I
    .locals 1

    .line 384
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 385
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ArchiveFileSet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getDirMode(Lorg/apache/tools/ant/Project;)I

    move-result p1

    return p1

    .line 387
    :cond_0
    iget p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirMode:I

    return p1
.end method

.method public getDirectoryScanner(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/DirectoryScanner;
    .locals 2

    .line 238
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 239
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/AbstractFileSet;->getDirectoryScanner(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object p1

    return-object p1

    .line 241
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_1

    .line 242
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/FileSet;->getDirectoryScanner(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object p1

    return-object p1

    .line 244
    :cond_1
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v0

    const-string v1, "the archive "

    if-eqz v0, :cond_3

    .line 248
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_2

    .line 252
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->newArchiveScanner()Lorg/apache/tools/ant/types/ArchiveScanner;

    move-result-object v0

    .line 253
    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/ArchiveScanner;->setSrc(Lorg/apache/tools/ant/types/Resource;)V

    .line 254
    invoke-virtual {p1}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object v1

    invoke-super {p0, v1}, Lorg/apache/tools/ant/types/FileSet;->setDir(Ljava/io/File;)V

    .line 255
    invoke-virtual {p0, v0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->setupDirectoryScanner(Lorg/apache/tools/ant/FileScanner;Lorg/apache/tools/ant/Project;)V

    .line 256
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ArchiveScanner;->init()V

    return-object v0

    .line 249
    :cond_2
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " can\'t be a directory"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 245
    :cond_3
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " doesn\'t exist"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getFileMode()I
    .locals 1

    .line 465
    iget v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileMode:I

    return v0
.end method

.method public getFileMode(Lorg/apache/tools/ant/Project;)I
    .locals 1

    .line 336
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 337
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ArchiveFileSet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getFileMode(Lorg/apache/tools/ant/Project;)I

    move-result p1

    return p1

    .line 339
    :cond_0
    iget p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileMode:I

    return p1
.end method

.method public getFullpath()Ljava/lang/String;
    .locals 1

    .line 457
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fullpath:Ljava/lang/String;

    return-object v0
.end method

.method public getFullpath(Lorg/apache/tools/ant/Project;)Ljava/lang/String;
    .locals 1

    .line 218
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 219
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ArchiveFileSet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getFullpath(Lorg/apache/tools/ant/Project;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 221
    :cond_0
    iget-object p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fullpath:Ljava/lang/String;

    return-object p1
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 1

    .line 448
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->prefix:Ljava/lang/String;

    return-object v0
.end method

.method public getPrefix(Lorg/apache/tools/ant/Project;)Ljava/lang/String;
    .locals 1

    .line 192
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 193
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ArchiveFileSet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getPrefix(Lorg/apache/tools/ant/Project;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 195
    :cond_0
    iget-object p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->prefix:Ljava/lang/String;

    return-object p1
.end method

.method public getSrc()Ljava/io/File;
    .locals 2

    .line 166
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    instance-of v1, v0, Lorg/apache/tools/ant/types/resources/FileResource;

    if-eqz v1, :cond_0

    .line 167
    check-cast v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSrc(Lorg/apache/tools/ant/Project;)Ljava/io/File;
    .locals 1

    .line 155
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ArchiveFileSet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getSrc(Lorg/apache/tools/ant/Project;)Ljava/io/File;

    move-result-object p1

    return-object p1

    .line 158
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getSrc()Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public hasDirModeBeenSet()Z
    .locals 1

    .line 396
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 397
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ArchiveFileSet;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->hasDirModeBeenSet()Z

    move-result v0

    return v0

    .line 399
    :cond_0
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirModeHasBeenSet:Z

    return v0
.end method

.method public hasFileModeBeenSet()Z
    .locals 1

    .line 347
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 348
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ArchiveFileSet;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->hasFileModeBeenSet()Z

    move-result v0

    return v0

    .line 350
    :cond_0
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileModeHasBeenSet:Z

    return v0
.end method

.method public integerSetDirMode(I)V
    .locals 1

    const/4 v0, 0x1

    .line 374
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirModeHasBeenSet:Z

    or-int/lit16 p1, p1, 0x4000

    .line 375
    iput p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->dirMode:I

    return-void
.end method

.method public integerSetFileMode(I)V
    .locals 1

    const/4 v0, 0x1

    .line 326
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileModeHasBeenSet:Z

    const v0, 0x8000

    or-int/2addr p1, v0

    .line 327
    iput p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fileMode:I

    return-void
.end method

.method public isFilesystemOnly()Z
    .locals 1

    .line 301
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1

    .line 266
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 267
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ResourceCollection;

    check-cast v0, Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-interface {v0}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    .line 269
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_1

    .line 270
    invoke-super {p0}, Lorg/apache/tools/ant/types/FileSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    .line 272
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getDirectoryScanner(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ArchiveScanner;

    .line 273
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ArchiveScanner;->getResourceFiles()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method protected abstract newArchiveScanner()Lorg/apache/tools/ant/types/ArchiveScanner;
.end method

.method public setDir(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->checkAttributesAllowed()V

    .line 104
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_0

    .line 107
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/FileSet;->setDir(Ljava/io/File;)V

    const/4 p1, 0x1

    .line 108
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->hasDir:Z

    return-void

    .line 105
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Cannot set both dir and src attributes"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDirMode(Ljava/lang/String;)V
    .locals 1

    .line 360
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->checkArchiveAttributesAllowed()V

    const/16 v0, 0x8

    .line 361
    invoke-static {p1, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->integerSetDirMode(I)V

    return-void
.end method

.method public setFileMode(Ljava/lang/String;)V
    .locals 1

    .line 311
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->checkArchiveAttributesAllowed()V

    const/16 v0, 0x8

    .line 312
    invoke-static {p1, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;->integerSetFileMode(I)V

    return-void
.end method

.method public setFullpath(Ljava/lang/String;)V
    .locals 2

    .line 205
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->checkArchiveAttributesAllowed()V

    .line 206
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->prefix:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 207
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Cannot set both fullpath and prefix attributes"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 209
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fullpath:Ljava/lang/String;

    return-void
.end method

.method public setPrefix(Ljava/lang/String;)V
    .locals 2

    .line 179
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->checkArchiveAttributesAllowed()V

    const-string v0, ""

    .line 180
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->fullpath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 181
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Cannot set both fullpath and prefix attributes"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 183
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->prefix:Ljava/lang/String;

    return-void
.end method

.method public setSrc(Ljava/io/File;)V
    .locals 1

    .line 132
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->setSrcResource(Lorg/apache/tools/ant/types/Resource;)V

    return-void
.end method

.method public setSrcResource(Lorg/apache/tools/ant/types/Resource;)V
    .locals 1

    .line 142
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->checkArchiveAttributesAllowed()V

    .line 143
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->hasDir:Z

    if-nez v0, :cond_0

    .line 146
    iput-object p1, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    return-void

    .line 144
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Cannot set both dir and src attributes"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public size()I
    .locals 1

    .line 282
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 283
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ResourceCollection;

    check-cast v0, Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-interface {v0}, Lorg/apache/tools/ant/types/ResourceCollection;->size()I

    move-result v0

    return v0

    .line 285
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_1

    .line 286
    invoke-super {p0}, Lorg/apache/tools/ant/types/FileSet;->size()I

    move-result v0

    return v0

    .line 288
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getDirectoryScanner(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ArchiveScanner;

    .line 289
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ArchiveScanner;->getIncludedFilesCount()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 436
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->hasDir:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 437
    invoke-super {p0}, Lorg/apache/tools/ant/types/FileSet;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 439
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/ArchiveFileSet;->src:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
