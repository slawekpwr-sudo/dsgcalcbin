.class public Lorg/apache/tools/ant/taskdefs/DependSet;
.super Lorg/apache/tools/ant/taskdefs/MatchingTask;
.source "DependSet.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/DependSet$HideMissingBasedir;,
        Lorg/apache/tools/ant/taskdefs/DependSet$NonExistent;
    }
.end annotation


# static fields
.field private static final DATE:Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;

.field private static final NOT_EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

.field private static final REVERSE_DATE:Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;


# instance fields
.field private sources:Lorg/apache/tools/ant/types/resources/Union;

.field private targets:Lorg/apache/tools/ant/types/Path;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 85
    new-instance v0, Lorg/apache/tools/ant/types/resources/selectors/Not;

    new-instance v1, Lorg/apache/tools/ant/types/resources/selectors/Exists;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/resources/selectors/Exists;-><init>()V

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/resources/selectors/Not;-><init>(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/DependSet;->NOT_EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    .line 86
    new-instance v0, Lorg/apache/tools/ant/types/resources/comparators/Date;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/comparators/Date;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/DependSet;->DATE:Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;

    .line 88
    new-instance v0, Lorg/apache/tools/ant/types/resources/comparators/Reverse;

    sget-object v1, Lorg/apache/tools/ant/taskdefs/DependSet;->DATE:Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/resources/comparators/Reverse;-><init>(Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/DependSet;->REVERSE_DATE:Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 83
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;-><init>()V

    const/4 v0, 0x0

    .line 120
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->sources:Lorg/apache/tools/ant/types/resources/Union;

    .line 121
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    return-void
.end method

.method static synthetic access$000()Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;
    .locals 1

    .line 83
    sget-object v0, Lorg/apache/tools/ant/taskdefs/DependSet;->NOT_EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    return-object v0
.end method

.method private getNewest(Lorg/apache/tools/ant/types/ResourceCollection;)Lorg/apache/tools/ant/types/Resource;
    .locals 1

    .line 253
    sget-object v0, Lorg/apache/tools/ant/taskdefs/DependSet;->DATE:Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;

    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/DependSet;->getXest(Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;)Lorg/apache/tools/ant/types/Resource;

    move-result-object p1

    return-object p1
.end method

.method private getOldest(Lorg/apache/tools/ant/types/ResourceCollection;)Lorg/apache/tools/ant/types/Resource;
    .locals 1

    .line 249
    sget-object v0, Lorg/apache/tools/ant/taskdefs/DependSet;->REVERSE_DATE:Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;

    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/DependSet;->getXest(Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;)Lorg/apache/tools/ant/types/Resource;

    move-result-object p1

    return-object p1
.end method

.method private getXest(Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;)Lorg/apache/tools/ant/types/Resource;
    .locals 3

    .line 233
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 234
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 238
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    .line 239
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 240
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Resource;

    .line 241
    invoke-virtual {p2, v0, v1}, Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private logFuture(Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V
    .locals 1

    .line 224
    new-instance v0, Lorg/apache/tools/ant/types/resources/Restrict;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Restrict;-><init>()V

    .line 225
    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    .line 226
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 227
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Restrict;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 228
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "Warning: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v0, " modified in the future."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p0, p2, v0}, Lorg/apache/tools/ant/taskdefs/DependSet;->log(Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private uptodate(Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/types/ResourceCollection;)Z
    .locals 5

    .line 197
    new-instance p1, Lorg/apache/tools/ant/types/resources/selectors/Date;

    invoke-direct {p1}, Lorg/apache/tools/ant/types/resources/selectors/Date;-><init>()V

    .line 199
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/apache/tools/ant/types/resources/selectors/Date;->setMillis(J)V

    .line 200
    sget-object p2, Lorg/apache/tools/ant/types/TimeComparison;->AFTER:Lorg/apache/tools/ant/types/TimeComparison;

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/types/resources/selectors/Date;->setWhen(Lorg/apache/tools/ant/types/TimeComparison;)V

    .line 201
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    invoke-direct {p0, p2, p1}, Lorg/apache/tools/ant/taskdefs/DependSet;->logFuture(Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    .line 203
    new-instance p2, Lorg/apache/tools/ant/taskdefs/DependSet$NonExistent;

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    const/4 v1, 0x0

    invoke-direct {p2, v0, v1}, Lorg/apache/tools/ant/taskdefs/DependSet$NonExistent;-><init>(Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/taskdefs/DependSet$1;)V

    invoke-virtual {p2}, Lorg/apache/tools/ant/taskdefs/DependSet$NonExistent;->size()I

    move-result p2

    const/4 v0, 0x0

    const/4 v2, 0x3

    if-lez p2, :cond_0

    .line 205
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p2, " nonexistent targets"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lorg/apache/tools/ant/taskdefs/DependSet;->log(Ljava/lang/String;I)V

    return v0

    .line 208
    :cond_0
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    invoke-direct {p0, p2}, Lorg/apache/tools/ant/taskdefs/DependSet;->getOldest(Lorg/apache/tools/ant/types/ResourceCollection;)Lorg/apache/tools/ant/types/Resource;

    move-result-object p2

    check-cast p2, Lorg/apache/tools/ant/types/resources/FileResource;

    .line 209
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v4, " is oldest target file"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v2}, Lorg/apache/tools/ant/taskdefs/DependSet;->log(Ljava/lang/String;I)V

    .line 211
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->sources:Lorg/apache/tools/ant/types/resources/Union;

    invoke-direct {p0, v3, p1}, Lorg/apache/tools/ant/taskdefs/DependSet;->logFuture(Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    .line 213
    new-instance p1, Lorg/apache/tools/ant/taskdefs/DependSet$NonExistent;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->sources:Lorg/apache/tools/ant/types/resources/Union;

    invoke-direct {p1, v3, v1}, Lorg/apache/tools/ant/taskdefs/DependSet$NonExistent;-><init>(Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/taskdefs/DependSet$1;)V

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/DependSet$NonExistent;->size()I

    move-result p1

    if-lez p1, :cond_1

    .line 215
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p1, " nonexistent sources"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lorg/apache/tools/ant/taskdefs/DependSet;->log(Ljava/lang/String;I)V

    return v0

    .line 218
    :cond_1
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->sources:Lorg/apache/tools/ant/types/resources/Union;

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/DependSet;->getNewest(Lorg/apache/tools/ant/types/ResourceCollection;)Lorg/apache/tools/ant/types/Resource;

    move-result-object p1

    .line 219
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->toLongString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, " is newest source"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/DependSet;->log(Ljava/lang/String;I)V

    .line 220
    invoke-virtual {p2}, Lorg/apache/tools/ant/types/resources/FileResource;->getLastModified()J

    move-result-wide v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide p1

    cmp-long v3, v1, p1

    if-ltz v3, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method


# virtual methods
.method public addSrcfilelist(Lorg/apache/tools/ant/types/FileList;)V
    .locals 1

    .line 145
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/DependSet;->createSources()Lorg/apache/tools/ant/types/resources/Union;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Union;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addSrcfileset(Lorg/apache/tools/ant/types/FileSet;)V
    .locals 1

    .line 137
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/DependSet;->createSources()Lorg/apache/tools/ant/types/resources/Union;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Union;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addTargetfilelist(Lorg/apache/tools/ant/types/FileList;)V
    .locals 1

    .line 170
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/DependSet;->createTargets()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addTargetfileset(Lorg/apache/tools/ant/types/FileSet;)V
    .locals 3

    .line 162
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/DependSet;->createTargets()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/DependSet$HideMissingBasedir;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lorg/apache/tools/ant/taskdefs/DependSet$HideMissingBasedir;-><init>(Lorg/apache/tools/ant/types/FileSet;Lorg/apache/tools/ant/taskdefs/DependSet$1;)V

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Path;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public declared-synchronized createSources()Lorg/apache/tools/ant/types/resources/Union;
    .locals 1

    monitor-enter p0

    .line 128
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->sources:Lorg/apache/tools/ant/types/resources/Union;

    if-nez v0, :cond_0

    new-instance v0, Lorg/apache/tools/ant/types/resources/Union;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Union;-><init>()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->sources:Lorg/apache/tools/ant/types/resources/Union;

    :goto_0
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->sources:Lorg/apache/tools/ant/types/resources/Union;

    .line 129
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->sources:Lorg/apache/tools/ant/types/resources/Union;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized createTargets()Lorg/apache/tools/ant/types/Path;
    .locals 2

    monitor-enter p0

    .line 153
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/DependSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    :goto_0
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    .line 154
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public execute()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 178
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->sources:Lorg/apache/tools/ant/types/resources/Union;

    if-eqz v0, :cond_2

    .line 182
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    if-eqz v1, :cond_1

    .line 187
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Union;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->sources:Lorg/apache/tools/ant/types/resources/Union;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/DependSet;->uptodate(Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/types/ResourceCollection;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x3

    const-string v1, "Deleting all target files."

    .line 188
    invoke-virtual {p0, v1, v0}, Lorg/apache/tools/ant/taskdefs/DependSet;->log(Ljava/lang/String;I)V

    .line 189
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Delete;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Delete;-><init>()V

    .line 190
    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/taskdefs/Delete;->bindToOwner(Lorg/apache/tools/ant/Task;)V

    .line 191
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/DependSet;->targets:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Delete;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 192
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Delete;->perform()V

    :cond_0
    return-void

    .line 183
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "At least one set of target files must be specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 179
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "At least one set of source resources must be specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
