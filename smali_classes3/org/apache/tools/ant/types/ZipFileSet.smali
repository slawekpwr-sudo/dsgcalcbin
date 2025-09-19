.class public Lorg/apache/tools/ant/types/ZipFileSet;
.super Lorg/apache/tools/ant/types/ArchiveFileSet;
.source "ZipFileSet.java"


# instance fields
.field private encoding:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lorg/apache/tools/ant/types/ZipFileSet;->encoding:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Lorg/apache/tools/ant/types/FileSet;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;-><init>(Lorg/apache/tools/ant/types/FileSet;)V

    const/4 p1, 0x0

    .line 36
    iput-object p1, p0, Lorg/apache/tools/ant/types/ZipFileSet;->encoding:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Lorg/apache/tools/ant/types/ZipFileSet;)V
    .locals 1

    .line 56
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/ArchiveFileSet;-><init>(Lorg/apache/tools/ant/types/ArchiveFileSet;)V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lorg/apache/tools/ant/types/ZipFileSet;->encoding:Ljava/lang/String;

    .line 57
    iget-object p1, p1, Lorg/apache/tools/ant/types/ZipFileSet;->encoding:Ljava/lang/String;

    iput-object p1, p0, Lorg/apache/tools/ant/types/ZipFileSet;->encoding:Ljava/lang/String;

    return-void
.end method

.method private checkZipFileSetAttributesAllowed()V
    .locals 2

    .line 138
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->getRefid()Lorg/apache/tools/ant/types/Reference;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lorg/apache/tools/ant/types/ZipFileSet;

    if-eqz v0, :cond_1

    .line 143
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->checkAttributesAllowed()V

    :cond_1
    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1

    .line 124
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ZipFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/ZipFileSet;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ZipFileSet;->clone()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 127
    :cond_0
    invoke-super {p0}, Lorg/apache/tools/ant/types/ArchiveFileSet;->clone()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getEncoding()Ljava/lang/String;
    .locals 2

    .line 76
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 77
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ZipFileSet;->getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;

    move-result-object v0

    .line 78
    instance-of v1, v0, Lorg/apache/tools/ant/types/ZipFileSet;

    if-eqz v1, :cond_0

    .line 79
    check-cast v0, Lorg/apache/tools/ant/types/ZipFileSet;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ZipFileSet;->getEncoding()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0

    .line 84
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/ZipFileSet;->encoding:Ljava/lang/String;

    return-object v0
.end method

.method protected getRef(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/AbstractFileSet;
    .locals 1

    .line 104
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/ZipFileSet;->dieOnCircularReference(Lorg/apache/tools/ant/Project;)V

    .line 105
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->getRefid()Lorg/apache/tools/ant/types/Reference;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p1

    .line 106
    instance-of v0, p1, Lorg/apache/tools/ant/types/ZipFileSet;

    if-eqz v0, :cond_0

    .line 107
    check-cast p1, Lorg/apache/tools/ant/types/AbstractFileSet;

    return-object p1

    .line 108
    :cond_0
    instance-of v0, p1, Lorg/apache/tools/ant/types/FileSet;

    if-eqz v0, :cond_1

    .line 109
    new-instance v0, Lorg/apache/tools/ant/types/ZipFileSet;

    check-cast p1, Lorg/apache/tools/ant/types/FileSet;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/ZipFileSet;-><init>(Lorg/apache/tools/ant/types/FileSet;)V

    .line 110
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/ZipFileSet;->configureFileSet(Lorg/apache/tools/ant/types/ArchiveFileSet;)V

    return-object v0

    .line 113
    :cond_1
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->getRefid()Lorg/apache/tools/ant/types/Reference;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, " doesn\'t denote a zipfileset or a fileset"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 114
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected newArchiveScanner()Lorg/apache/tools/ant/types/ArchiveScanner;
    .locals 2

    .line 92
    new-instance v0, Lorg/apache/tools/ant/types/ZipScanner;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/ZipScanner;-><init>()V

    .line 93
    iget-object v1, p0, Lorg/apache/tools/ant/types/ZipFileSet;->encoding:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/ZipScanner;->setEncoding(Ljava/lang/String;)V

    return-object v0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lorg/apache/tools/ant/types/ZipFileSet;->checkZipFileSetAttributesAllowed()V

    .line 67
    iput-object p1, p0, Lorg/apache/tools/ant/types/ZipFileSet;->encoding:Ljava/lang/String;

    return-void
.end method
