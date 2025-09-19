.class public Lorg/apache/tools/ant/taskdefs/Sync;
.super Lorg/apache/tools/ant/Task;
.source "Sync.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;,
        Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;
    }
.end annotation


# instance fields
.field private myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

.field private syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Z)V
    .locals 0

    .line 55
    invoke-static {p0, p1}, Lorg/apache/tools/ant/taskdefs/Sync;->assertTrue(Ljava/lang/String;Z)V

    return-void
.end method

.method private static assertTrue(Ljava/lang/String;Z)V
    .locals 2

    if-eqz p1, :cond_0

    return-void

    .line 468
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Assertion Error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private configureTask(Lorg/apache/tools/ant/Task;)V
    .locals 1

    .line 82
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Task;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 83
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getTaskName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Task;->setTaskName(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Task;->setOwningTarget(Lorg/apache/tools/ant/Target;)V

    .line 85
    invoke-virtual {p1}, Lorg/apache/tools/ant/Task;->init()V

    return-void
.end method

.method private logRemovedCount(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 133
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->getToDir()Ljava/io/File;

    move-result-object v0

    if-nez p2, :cond_0

    const-string p2, ""

    .line 136
    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p2, 0x2

    if-ge p1, p2, :cond_1

    goto :goto_0

    :cond_1
    move-object p3, p4

    :goto_0
    invoke-virtual {v1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p3

    if-lez p1, :cond_2

    .line 139
    new-instance p4, Ljava/lang/StringBuffer;

    invoke-direct {p4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Removed "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p1, " "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " from "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {p4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    goto :goto_1

    .line 142
    :cond_2
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string p2, "NO "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p2, " to remove from "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x3

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    :goto_1
    return-void
.end method

.method private removeEmptyDirectories(Ljava/io/File;Z)I
    .locals 6

    .line 245
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 246
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v2, 0x0

    .line 247
    :goto_0
    array-length v3, v0

    const/4 v4, 0x1

    if-ge v1, v3, :cond_1

    .line 248
    aget-object v3, v0, v1

    .line 250
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 251
    invoke-direct {p0, v3, v4}, Lorg/apache/tools/ant/taskdefs/Sync;->removeEmptyDirectories(Ljava/io/File;Z)I

    move-result v3

    add-int/2addr v2, v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 254
    :cond_1
    array-length v1, v0

    if-lez v1, :cond_2

    .line 257
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 259
    :cond_2
    array-length v0, v0

    if-ge v0, v4, :cond_3

    if-eqz p2, :cond_3

    .line 260
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "Removing empty directory: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x4

    invoke-virtual {p0, p2, v0}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 261
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    add-int/lit8 v1, v2, 0x1

    goto :goto_1

    :cond_3
    move v1, v2

    :cond_4
    :goto_1
    return v1
.end method

.method private removeOrphanFiles(Ljava/util/Set;Ljava/io/File;)[I
    .locals 9

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 163
    fill-array-data v0, :array_0

    .line 164
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    check-cast v1, [Ljava/lang/String;

    .line 167
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    const-string v3, ""

    aput-object v3, v1, p1

    .line 170
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    const/4 v3, 0x0

    if-eqz p1, :cond_2

    .line 171
    new-instance p1, Lorg/apache/tools/ant/types/FileSet;

    invoke-direct {p1}, Lorg/apache/tools/ant/types/FileSet;-><init>()V

    .line 172
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/types/FileSet;->setDir(Ljava/io/File;)V

    .line 173
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->isCaseSensitive()Z

    move-result v4

    invoke-virtual {p1, v4}, Lorg/apache/tools/ant/types/FileSet;->setCaseSensitive(Z)V

    .line 174
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->isFollowSymlinks()Z

    move-result v4

    invoke-virtual {p1, v4}, Lorg/apache/tools/ant/types/FileSet;->setFollowSymlinks(Z)V

    .line 179
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->mergePatterns(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/PatternSet;

    move-result-object v4

    .line 180
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/types/PatternSet;->getIncludePatterns(Lorg/apache/tools/ant/Project;)[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lorg/apache/tools/ant/types/FileSet;->appendExcludes([Ljava/lang/String;)V

    .line 181
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/types/PatternSet;->getExcludePatterns(Lorg/apache/tools/ant/Project;)[Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lorg/apache/tools/ant/types/FileSet;->appendIncludes([Ljava/lang/String;)V

    .line 182
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getDefaultexcludes()Z

    move-result v4

    xor-int/2addr v4, v2

    invoke-virtual {p1, v4}, Lorg/apache/tools/ant/types/FileSet;->setDefaultexcludes(Z)V

    .line 187
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getSelectors(Lorg/apache/tools/ant/Project;)[Lorg/apache/tools/ant/types/selectors/FileSelector;

    move-result-object v4

    .line 188
    array-length v5, v4

    if-lez v5, :cond_1

    .line 189
    new-instance v5, Lorg/apache/tools/ant/types/selectors/NoneSelector;

    invoke-direct {v5}, Lorg/apache/tools/ant/types/selectors/NoneSelector;-><init>()V

    const/4 v6, 0x0

    .line 190
    :goto_0
    array-length v7, v4

    if-ge v6, v7, :cond_0

    .line 191
    aget-object v7, v4, v6

    invoke-virtual {v5, v7}, Lorg/apache/tools/ant/types/selectors/NoneSelector;->appendSelector(Lorg/apache/tools/ant/types/selectors/FileSelector;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 193
    :cond_0
    invoke-virtual {p1, v5}, Lorg/apache/tools/ant/types/FileSet;->appendSelector(Lorg/apache/tools/ant/types/selectors/FileSelector;)V

    .line 195
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-virtual {p1, v4}, Lorg/apache/tools/ant/types/FileSet;->getDirectoryScanner(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object p1

    goto :goto_1

    .line 197
    :cond_2
    new-instance p1, Lorg/apache/tools/ant/DirectoryScanner;

    invoke-direct {p1}, Lorg/apache/tools/ant/DirectoryScanner;-><init>()V

    .line 198
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/DirectoryScanner;->setBasedir(Ljava/io/File;)V

    .line 200
    :goto_1
    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/DirectoryScanner;->addExcludes([Ljava/lang/String;)V

    .line 202
    invoke-virtual {p1}, Lorg/apache/tools/ant/DirectoryScanner;->scan()V

    .line 203
    invoke-virtual {p1}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    .line 204
    :goto_2
    array-length v5, v1

    const/4 v6, 0x4

    if-ge v4, v5, :cond_3

    .line 205
    new-instance v5, Ljava/io/File;

    aget-object v7, v1, v4

    invoke-direct {v5, p2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 206
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    const-string v8, "Removing orphan file: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 207
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 208
    aget v5, v0, v2

    add-int/2addr v5, v2

    aput v5, v0, v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 210
    :cond_3
    invoke-virtual {p1}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedDirectories()[Ljava/lang/String;

    move-result-object p1

    .line 216
    array-length v1, p1

    sub-int/2addr v1, v2

    :goto_3
    if-ltz v1, :cond_5

    .line 217
    new-instance v4, Ljava/io/File;

    aget-object v5, p1, v1

    invoke-direct {v4, p2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 218
    invoke-virtual {v4}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v5

    array-length v5, v5

    if-ge v5, v2, :cond_4

    .line 219
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v7, "Removing orphan directory: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 220
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 221
    aget v4, v0, v3

    add-int/2addr v4, v2

    aput v4, v0, v3

    :cond_4
    add-int/lit8 v1, v1, -0x1

    goto :goto_3

    :cond_5
    return-object v0

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 1

    .line 327
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addFileset(Lorg/apache/tools/ant/types/FileSet;)V
    .locals 0

    .line 318
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Sync;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addPreserveInTarget(Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;)V
    .locals 1

    .line 352
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    if-nez v0, :cond_0

    .line 356
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    return-void

    .line 353
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "you must not specify multiple preserveintarget elements."

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public execute()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->getToDir()Ljava/io/File;

    move-result-object v0

    .line 100
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->access$000(Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;)Ljava/util/Set;

    move-result-object v1

    .line 104
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-ge v2, v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    .line 107
    :goto_1
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "PASS#1: Copying files to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    invoke-virtual {p0, v5, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 108
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v5}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->execute()V

    if-eqz v2, :cond_2

    .line 112
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "NO removing necessary in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    return-void

    .line 117
    :cond_2
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "PASS#2: Removing orphan files from "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 118
    invoke-direct {p0, v1, v0}, Lorg/apache/tools/ant/taskdefs/Sync;->removeOrphanFiles(Ljava/util/Set;Ljava/io/File;)[I

    move-result-object v1

    .line 119
    aget v2, v1, v3

    const-string v5, "ies"

    const-string v7, "y"

    const-string v8, "dangling director"

    invoke-direct {p0, v2, v8, v7, v5}, Lorg/apache/tools/ant/taskdefs/Sync;->logRemovedCount(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    aget v1, v1, v4

    const-string v2, "dangling file"

    const-string v4, ""

    const-string v8, "s"

    invoke-direct {p0, v1, v2, v4, v8}, Lorg/apache/tools/ant/taskdefs/Sync;->logRemovedCount(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->getIncludeEmptyDirs()Z

    move-result v1

    if-nez v1, :cond_3

    .line 124
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "PASS#3: Removing empty directories from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 126
    invoke-direct {p0, v0, v3}, Lorg/apache/tools/ant/taskdefs/Sync;->removeEmptyDirectories(Ljava/io/File;Z)I

    move-result v0

    const-string v1, "empty director"

    .line 127
    invoke-direct {p0, v0, v1, v7, v5}, Lorg/apache/tools/ant/taskdefs/Sync;->logRemovedCount(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public init()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 72
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    .line 73
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Sync;->configureTask(Lorg/apache/tools/ant/Task;)V

    .line 76
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setFiltering(Z)V

    .line 77
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setIncludeEmptyDirs(Z)V

    .line 78
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setPreserveLastModified(Z)V

    return-void
.end method

.method public setFailOnError(Z)V
    .locals 1

    .line 310
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setFailOnError(Z)V

    return-void
.end method

.method public setGranularity(J)V
    .locals 1

    .line 339
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setGranularity(J)V

    return-void
.end method

.method public setIncludeEmptyDirs(Z)V
    .locals 1

    .line 302
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setIncludeEmptyDirs(Z)V

    return-void
.end method

.method public setOverwrite(Z)V
    .locals 1

    .line 294
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setOverwrite(Z)V

    return-void
.end method

.method public setTodir(Ljava/io/File;)V
    .locals 1

    .line 278
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setTodir(Ljava/io/File;)V

    return-void
.end method

.method public setVerbose(Z)V
    .locals 1

    .line 286
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setVerbose(Z)V

    return-void
.end method
