.class public Lorg/apache/tools/ant/taskdefs/MakeUrl;
.super Lorg/apache/tools/ant/Task;
.source "MakeUrl.java"


# static fields
.field public static final ERROR_MISSING_FILE:Ljava/lang/String; = "A source file is missing :"

.field public static final ERROR_NO_FILES:Ljava/lang/String; = "No files defined"

.field public static final ERROR_NO_PROPERTY:Ljava/lang/String; = "No property defined"


# instance fields
.field private file:Ljava/io/File;

.field private filesets:Ljava/util/List;

.field private paths:Ljava/util/List;

.field private property:Ljava/lang/String;

.field private separator:Ljava/lang/String;

.field private validate:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const-string v0, " "

    .line 59
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->separator:Ljava/lang/String;

    .line 64
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->filesets:Ljava/util/List;

    .line 69
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->paths:Ljava/util/List;

    const/4 v0, 0x1

    .line 74
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->validate:Z

    return-void
.end method

.method private filesetsToURL()Ljava/lang/String;
    .locals 10

    .line 147
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->filesets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 151
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 152
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->filesets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 153
    :goto_0
    invoke-interface {v1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 154
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/types/FileSet;

    .line 155
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/types/FileSet;->getDirectoryScanner(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v4

    .line 156
    invoke-virtual {v4}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v5

    move v6, v3

    const/4 v3, 0x0

    .line 157
    :goto_1
    array-length v7, v5

    if-ge v3, v7, :cond_1

    .line 158
    new-instance v7, Ljava/io/File;

    invoke-virtual {v4}, Lorg/apache/tools/ant/DirectoryScanner;->getBasedir()Ljava/io/File;

    move-result-object v8

    aget-object v9, v5, v3

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 159
    invoke-direct {p0, v7}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->validateFile(Ljava/io/File;)V

    .line 160
    invoke-direct {p0, v7}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->toURL(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    .line 161
    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v8, 0x4

    .line 162
    invoke-virtual {p0, v7, v8}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->log(Ljava/lang/String;I)V

    .line 163
    iget-object v7, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->separator:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    move v3, v6

    goto :goto_0

    .line 168
    :cond_2
    invoke-direct {p0, v0, v3}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->stripTrailingSeparator(Ljava/lang/StringBuffer;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private pathsToURL()Ljava/lang/String;
    .locals 8

    .line 196
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->paths:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 200
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 201
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->paths:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 202
    :goto_0
    invoke-interface {v1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 203
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/types/Path;

    .line 204
    invoke-virtual {v4}, Lorg/apache/tools/ant/types/Path;->list()[Ljava/lang/String;

    move-result-object v4

    move v5, v3

    const/4 v3, 0x0

    .line 205
    :goto_1
    array-length v6, v4

    if-ge v3, v6, :cond_1

    .line 206
    new-instance v6, Ljava/io/File;

    aget-object v7, v4, v3

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 207
    invoke-direct {p0, v6}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->validateFile(Ljava/io/File;)V

    .line 208
    invoke-direct {p0, v6}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->toURL(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    .line 209
    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v7, 0x4

    .line 210
    invoke-virtual {p0, v6, v7}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->log(Ljava/lang/String;I)V

    .line 211
    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->separator:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    move v3, v5

    goto :goto_0

    .line 216
    :cond_2
    invoke-direct {p0, v0, v3}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->stripTrailingSeparator(Ljava/lang/StringBuffer;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private stripTrailingSeparator(Ljava/lang/StringBuffer;I)Ljava/lang/String;
    .locals 1

    if-lez p2, :cond_0

    .line 182
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result p2

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->separator:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    invoke-virtual {p1, p2, v0}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    .line 183
    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, p1}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    return-object p2

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method private toURL(Ljava/io/File;)Ljava/lang/String;
    .locals 1

    .line 292
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/FileUtils;->toURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private validate()V
    .locals 2

    .line 274
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->property:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 277
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->file:Ljava/io/File;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->filesets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->paths:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 278
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No files defined"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void

    .line 275
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No property defined"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private validateFile(Ljava/io/File;)V
    .locals 3

    .line 226
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->validate:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 227
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "A source file is missing :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public addFileSet(Lorg/apache/tools/ant/types/FileSet;)V
    .locals 1

    .line 109
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->filesets:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addPath(Lorg/apache/tools/ant/types/Path;)V
    .locals 1

    .line 138
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->paths:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public execute()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 238
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->validate()V

    .line 240
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->property:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 244
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->filesetsToURL()Ljava/lang/String;

    move-result-object v0

    .line 245
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->file:Ljava/io/File;

    if-eqz v1, :cond_2

    .line 246
    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->validateFile(Ljava/io/File;)V

    .line 247
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->file:Ljava/io/File;

    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->toURL(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 249
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 250
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->separator:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 256
    :cond_2
    :goto_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->pathsToURL()Ljava/lang/String;

    move-result-object v1

    .line 257
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    .line 258
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    .line 259
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->separator:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    move-object v0, v1

    .line 264
    :cond_4
    :goto_1
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Setting "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->property:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " to URL "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->log(Ljava/lang/String;I)V

    .line 265
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/MakeUrl;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->property:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->file:Ljava/io/File;

    return-void
.end method

.method public setProperty(Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->property:Ljava/lang/String;

    return-void
.end method

.method public setSeparator(Ljava/lang/String;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->separator:Ljava/lang/String;

    return-void
.end method

.method public setValidate(Z)V
    .locals 0

    .line 128
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/MakeUrl;->validate:Z

    return-void
.end method
