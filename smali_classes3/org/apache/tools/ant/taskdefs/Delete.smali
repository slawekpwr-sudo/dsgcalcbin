.class public Lorg/apache/tools/ant/taskdefs/Delete;
.super Lorg/apache/tools/ant/taskdefs/MatchingTask;
.source "Delete.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Delete$ReverseDirs;
    }
.end annotation


# static fields
.field private static final DELETE_RETRY_SLEEP_MILLIS:I = 0xa

.field private static final EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

.field private static final REVERSE_FILESYSTEM:Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;


# instance fields
.field private deleteOnExit:Z

.field protected dir:Ljava/io/File;

.field private failonerror:Z

.field protected file:Ljava/io/File;

.field protected filesets:Ljava/util/Vector;

.field protected includeEmpty:Z

.field private quiet:Z

.field private rcs:Lorg/apache/tools/ant/types/resources/Resources;

.field protected usedMatchingTask:Z

.field private verbosity:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 77
    new-instance v0, Lorg/apache/tools/ant/types/resources/comparators/Reverse;

    new-instance v1, Lorg/apache/tools/ant/types/resources/comparators/FileSystem;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/resources/comparators/FileSystem;-><init>()V

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/resources/comparators/Reverse;-><init>(Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Delete;->REVERSE_FILESYSTEM:Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;

    .line 78
    new-instance v0, Lorg/apache/tools/ant/types/resources/selectors/Exists;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/selectors/Exists;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Delete;->EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 75
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;-><init>()V

    const/4 v0, 0x0

    .line 101
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->file:Ljava/io/File;

    .line 102
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->dir:Ljava/io/File;

    .line 103
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->filesets:Ljava/util/Vector;

    const/4 v1, 0x0

    .line 104
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 106
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->includeEmpty:Z

    const/4 v2, 0x3

    .line 108
    iput v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    .line 109
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    const/4 v2, 0x1

    .line 110
    iput-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->failonerror:Z

    .line 111
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->deleteOnExit:Z

    .line 112
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->rcs:Lorg/apache/tools/ant/types/resources/Resources;

    return-void
.end method

.method private delete(Ljava/io/File;)Z
    .locals 4

    .line 641
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    const-string v0, "windows"

    .line 642
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 643
    invoke-static {}, Ljava/lang/System;->gc()V

    :cond_0
    const-wide/16 v2, 0xa

    .line 646
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 650
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_3

    .line 651
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->deleteOnExit:Z

    if-eqz v0, :cond_2

    .line 652
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    goto :goto_1

    :cond_1
    const/4 v0, 0x2

    .line 653
    :goto_1
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Failed to delete "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v3, ", calling deleteOnExit."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, " This attempts to delete the file when the Ant jvm"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, " has exited and might not succeed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    .line 656
    invoke-virtual {p1}, Ljava/io/File;->deleteOnExit()V

    return v1

    :cond_2
    const/4 p1, 0x0

    return p1

    :cond_3
    return v1
.end method

.method private handle(Ljava/lang/Exception;)V
    .locals 1

    .line 628
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->failonerror:Z

    if-eqz v0, :cond_1

    .line 629
    instance-of v0, p1, Lorg/apache/tools/ant/BuildException;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/apache/tools/ant/BuildException;

    goto :goto_0

    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    move-object p1, v0

    :goto_0
    throw p1

    .line 632
    :cond_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    goto :goto_1

    :cond_2
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    :goto_1
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/Throwable;I)V

    return-void
.end method

.method private handle(Ljava/lang/String;)V
    .locals 1

    .line 624
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->handle(Ljava/lang/Exception;)V

    return-void
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 208
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->rcs:Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_1

    new-instance v0, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Resources;-><init>()V

    :cond_1
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->rcs:Lorg/apache/tools/ant/types/resources/Resources;

    .line 209
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->rcs:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public add(Lorg/apache/tools/ant/types/selectors/FileSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 485
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 486
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->add(Lorg/apache/tools/ant/types/selectors/FileSelector;)V

    return-void
.end method

.method public addAnd(Lorg/apache/tools/ant/types/selectors/AndSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 348
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 349
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addAnd(Lorg/apache/tools/ant/types/selectors/AndSelector;)V

    return-void
.end method

.method public addContains(Lorg/apache/tools/ant/types/selectors/ContainsSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 429
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 430
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addContains(Lorg/apache/tools/ant/types/selectors/ContainsSelector;)V

    return-void
.end method

.method public addContainsRegexp(Lorg/apache/tools/ant/types/selectors/ContainsRegexpSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 465
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 466
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addContainsRegexp(Lorg/apache/tools/ant/types/selectors/ContainsRegexpSelector;)V

    return-void
.end method

.method public addCustom(Lorg/apache/tools/ant/types/selectors/ExtendSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 420
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 421
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addCustom(Lorg/apache/tools/ant/types/selectors/ExtendSelector;)V

    return-void
.end method

.method public addDate(Lorg/apache/tools/ant/types/selectors/DateSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 393
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 394
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addDate(Lorg/apache/tools/ant/types/selectors/DateSelector;)V

    return-void
.end method

.method public addDepend(Lorg/apache/tools/ant/types/selectors/DependSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 456
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 457
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addDepend(Lorg/apache/tools/ant/types/selectors/DependSelector;)V

    return-void
.end method

.method public addDepth(Lorg/apache/tools/ant/types/selectors/DepthSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 447
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 448
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addDepth(Lorg/apache/tools/ant/types/selectors/DepthSelector;)V

    return-void
.end method

.method public addFilename(Lorg/apache/tools/ant/types/selectors/FilenameSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 411
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 412
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addFilename(Lorg/apache/tools/ant/types/selectors/FilenameSelector;)V

    return-void
.end method

.method public addFileset(Lorg/apache/tools/ant/types/FileSet;)V
    .locals 1

    .line 197
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->filesets:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addMajority(Lorg/apache/tools/ant/types/selectors/MajoritySelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 384
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 385
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addMajority(Lorg/apache/tools/ant/types/selectors/MajoritySelector;)V

    return-void
.end method

.method public addModified(Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 475
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 476
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addModified(Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;)V

    return-void
.end method

.method public addNone(Lorg/apache/tools/ant/types/selectors/NoneSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 375
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 376
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addNone(Lorg/apache/tools/ant/types/selectors/NoneSelector;)V

    return-void
.end method

.method public addNot(Lorg/apache/tools/ant/types/selectors/NotSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 366
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 367
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addNot(Lorg/apache/tools/ant/types/selectors/NotSelector;)V

    return-void
.end method

.method public addOr(Lorg/apache/tools/ant/types/selectors/OrSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 357
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 358
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addOr(Lorg/apache/tools/ant/types/selectors/OrSelector;)V

    return-void
.end method

.method public addPresent(Lorg/apache/tools/ant/types/selectors/PresentSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 438
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 439
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addPresent(Lorg/apache/tools/ant/types/selectors/PresentSelector;)V

    return-void
.end method

.method public addSelector(Lorg/apache/tools/ant/types/selectors/SelectSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 339
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 340
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addSelector(Lorg/apache/tools/ant/types/selectors/SelectSelector;)V

    return-void
.end method

.method public addSize(Lorg/apache/tools/ant/types/selectors/SizeSelector;)V
    .locals 1

    const/4 v0, 0x1

    .line 402
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 403
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->addSize(Lorg/apache/tools/ant/types/selectors/SizeSelector;)V

    return-void
.end method

.method public createExclude()Lorg/apache/tools/ant/types/PatternSet$NameEntry;
    .locals 1

    const/4 v0, 0x1

    .line 235
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 236
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->createExclude()Lorg/apache/tools/ant/types/PatternSet$NameEntry;

    move-result-object v0

    return-object v0
.end method

.method public createExcludesFile()Lorg/apache/tools/ant/types/PatternSet$NameEntry;
    .locals 1

    const/4 v0, 0x1

    .line 244
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 245
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->createExcludesFile()Lorg/apache/tools/ant/types/PatternSet$NameEntry;

    move-result-object v0

    return-object v0
.end method

.method public createInclude()Lorg/apache/tools/ant/types/PatternSet$NameEntry;
    .locals 1

    const/4 v0, 0x1

    .line 217
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 218
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->createInclude()Lorg/apache/tools/ant/types/PatternSet$NameEntry;

    move-result-object v0

    return-object v0
.end method

.method public createIncludesFile()Lorg/apache/tools/ant/types/PatternSet$NameEntry;
    .locals 1

    const/4 v0, 0x1

    .line 226
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 227
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->createIncludesFile()Lorg/apache/tools/ant/types/PatternSet$NameEntry;

    move-result-object v0

    return-object v0
.end method

.method public createPatternSet()Lorg/apache/tools/ant/types/PatternSet;
    .locals 1

    const/4 v0, 0x1

    .line 253
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 254
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->createPatternSet()Lorg/apache/tools/ant/types/PatternSet;

    move-result-object v0

    return-object v0
.end method

.method public execute()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 494
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    const/4 v1, 0x3

    if-eqz v0, :cond_1

    .line 495
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    :goto_0
    const-string v2, "DEPRECATED - Use of the implicit FileSet is deprecated.  Use a nested fileset element instead."

    invoke-virtual {p0, v2, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    .line 499
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->file:Ljava/io/File;

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->dir:Ljava/io/File;

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->filesets:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->rcs:Lorg/apache/tools/ant/types/resources/Resources;

    if-eqz v0, :cond_2

    goto :goto_1

    .line 500
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "At least one of the file or dir attributes, or a nested resource collection, must be set."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 505
    :cond_3
    :goto_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->failonerror:Z

    if-nez v0, :cond_4

    goto :goto_2

    .line 506
    :cond_4
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Delete;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "quiet and failonerror cannot both be set to true"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 511
    :cond_5
    :goto_2
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->file:Ljava/io/File;

    if-eqz v0, :cond_a

    .line 512
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 513
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 514
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Directory "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " cannot be removed using the file attribute.  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "Use dir instead."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz v2, :cond_6

    const/4 v2, 0x3

    goto :goto_3

    :cond_6
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    :goto_3
    invoke-virtual {p0, v0, v2}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    goto :goto_5

    .line 518
    :cond_7
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Deleting: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;)V

    .line 520
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->file:Ljava/io/File;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->delete(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 521
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Unable to delete file "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->handle(Ljava/lang/String;)V

    goto :goto_5

    .line 525
    :cond_8
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Could not find file "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " to delete."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz v2, :cond_9

    const/4 v2, 0x3

    goto :goto_4

    :cond_9
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    :goto_4
    invoke-virtual {p0, v0, v2}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    .line 531
    :cond_a
    :goto_5
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->dir:Ljava/io/File;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    if-nez v0, :cond_c

    .line 540
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    if-ne v0, v1, :cond_b

    .line 541
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Deleting directory "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;)V

    .line 543
    :cond_b
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->dir:Ljava/io/File;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->removeDir(Ljava/io/File;)V

    .line 545
    :cond_c
    new-instance v0, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Resources;-><init>()V

    .line 546
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Delete;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/resources/Resources;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 547
    new-instance v2, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/resources/Resources;-><init>()V

    .line 548
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Delete;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/types/resources/Resources;->setProject(Lorg/apache/tools/ant/Project;)V

    const/4 v3, 0x0

    .line 550
    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    if-eqz v4, :cond_d

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Delete;->dir:Ljava/io/File;

    if-eqz v4, :cond_d

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_d

    .line 552
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Delete;->getImplicitFileSet()Lorg/apache/tools/ant/types/FileSet;

    move-result-object v3

    .line 553
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Delete;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/types/FileSet;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 554
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Delete;->filesets:Ljava/util/Vector;

    invoke-virtual {v4, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    :cond_d
    const/4 v4, 0x0

    .line 557
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Delete;->filesets:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v5

    :goto_6
    if-ge v4, v5, :cond_12

    .line 558
    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/Delete;->filesets:Ljava/util/Vector;

    invoke-virtual {v6, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/apache/tools/ant/types/FileSet;

    .line 559
    invoke-virtual {v6}, Lorg/apache/tools/ant/types/FileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v7

    if-nez v7, :cond_e

    const-string v7, "Deleting fileset with no project specified; assuming executing project"

    .line 560
    invoke-virtual {p0, v7, v1}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    .line 562
    invoke-virtual {v6}, Lorg/apache/tools/ant/types/FileSet;->clone()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/apache/tools/ant/types/FileSet;

    .line 563
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Delete;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/apache/tools/ant/types/FileSet;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 565
    :cond_e
    invoke-virtual {v6}, Lorg/apache/tools/ant/types/FileSet;->getDir()Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_11

    .line 569
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_f

    .line 570
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    const-string v8, "Directory does not exist:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lorg/apache/tools/ant/taskdefs/Delete;->handle(Ljava/lang/String;)V

    goto :goto_7

    .line 572
    :cond_f
    invoke-virtual {v0, v6}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 573
    iget-boolean v8, p0, Lorg/apache/tools/ant/taskdefs/Delete;->includeEmpty:Z

    if-eqz v8, :cond_10

    .line 574
    new-instance v8, Lorg/apache/tools/ant/taskdefs/Delete$ReverseDirs;

    invoke-virtual {v6}, Lorg/apache/tools/ant/types/FileSet;->getDirectoryScanner()Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v6

    invoke-virtual {v6}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedDirectories()[Ljava/lang/String;

    move-result-object v6

    invoke-direct {v8, v7, v6}, Lorg/apache/tools/ant/taskdefs/Delete$ReverseDirs;-><init>(Ljava/io/File;[Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    :cond_10
    :goto_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 567
    :cond_11
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "File or Resource without directory or file specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 579
    :cond_12
    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 580
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->rcs:Lorg/apache/tools/ant/types/resources/Resources;

    if-eqz v1, :cond_13

    .line 582
    new-instance v1, Lorg/apache/tools/ant/types/resources/Restrict;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/resources/Restrict;-><init>()V

    .line 583
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Delete;->EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    .line 584
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->rcs:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 585
    new-instance v2, Lorg/apache/tools/ant/types/resources/Sort;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/resources/Sort;-><init>()V

    .line 586
    sget-object v4, Lorg/apache/tools/ant/taskdefs/Delete;->REVERSE_FILESYSTEM:Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;

    invoke-virtual {v2, v4}, Lorg/apache/tools/ant/types/resources/Sort;->add(Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;)V

    .line 587
    invoke-virtual {v2, v1}, Lorg/apache/tools/ant/types/resources/Sort;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 588
    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 591
    :cond_13
    :try_start_0
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Resources;->isFilesystemOnly()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 592
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Resources;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 593
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/resources/FileResource;

    .line 596
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/resources/FileResource;->isExists()Z

    move-result v2

    if-nez v2, :cond_15

    goto :goto_8

    .line 599
    :cond_15
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/resources/FileResource;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-nez v2, :cond_14

    .line 600
    :cond_16
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Deleting "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    iget v4, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    invoke-virtual {p0, v2, v4}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    .line 601
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/Delete;->delete(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_14

    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->failonerror:Z

    if-eqz v2, :cond_14

    .line 602
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Unable to delete "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/resources/FileResource;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_17

    const-string v4, "directory "

    goto :goto_9

    :cond_17
    const-string v4, "file "

    :goto_9
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/Delete;->handle(Ljava/lang/String;)V

    goto :goto_8

    .line 608
    :cond_18
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Delete;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " handles only filesystem resources"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->handle(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_19
    if-eqz v3, :cond_1a

    goto :goto_a

    :catchall_0
    move-exception v0

    goto :goto_b

    :catch_0
    move-exception v0

    .line 611
    :try_start_1
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Delete;->handle(Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1a

    .line 614
    :goto_a
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->filesets:Ljava/util/Vector;

    invoke-virtual {v0, v3}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    :cond_1a
    return-void

    :goto_b
    if-eqz v3, :cond_1b

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->filesets:Ljava/util/Vector;

    invoke-virtual {v1, v3}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    :cond_1b
    throw v0
.end method

.method protected removeDir(Ljava/io/File;)V
    .locals 5

    .line 671
    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/String;

    .line 675
    :cond_0
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_4

    .line 676
    aget-object v2, v0, v1

    .line 677
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 678
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 679
    invoke-virtual {p0, v3}, Lorg/apache/tools/ant/taskdefs/Delete;->removeDir(Ljava/io/File;)V

    goto :goto_2

    .line 681
    :cond_1
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Deleting "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz v4, :cond_2

    const/4 v4, 0x3

    goto :goto_1

    :cond_2
    iget v4, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    :goto_1
    invoke-virtual {p0, v2, v4}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    .line 682
    invoke-direct {p0, v3}, Lorg/apache/tools/ant/taskdefs/Delete;->delete(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 683
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "Unable to delete file "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/Delete;->handle(Ljava/lang/String;)V

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 687
    :cond_4
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Deleting directory "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    .line 688
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Delete;->delete(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 689
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "Unable to delete directory "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Delete;->handle(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method protected removeFiles(Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 7

    .line 701
    array-length v0, p2

    const/4 v1, 0x0

    const-string v2, "Deleting "

    const/4 v3, 0x3

    if-lez v0, :cond_3

    .line 702
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    array-length v4, p2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v4, " files from "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz v4, :cond_0

    const/4 v4, 0x3

    goto :goto_0

    :cond_0
    iget v4, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    :goto_0
    invoke-virtual {p0, v0, v4}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    const/4 v0, 0x0

    .line 704
    :goto_1
    array-length v4, p2

    if-ge v0, v4, :cond_3

    .line 705
    new-instance v4, Ljava/io/File;

    aget-object v5, p2, v0

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 706
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    iget-boolean v6, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz v6, :cond_1

    const/4 v6, 0x3

    goto :goto_2

    :cond_1
    iget v6, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    :goto_2
    invoke-virtual {p0, v5, v6}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    .line 708
    invoke-direct {p0, v4}, Lorg/apache/tools/ant/taskdefs/Delete;->delete(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 709
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "Unable to delete file "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/apache/tools/ant/taskdefs/Delete;->handle(Ljava/lang/String;)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 714
    :cond_3
    array-length p2, p3

    if-lez p2, :cond_b

    iget-boolean p2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->includeEmpty:Z

    if-eqz p2, :cond_b

    .line 716
    array-length p2, p3

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    :goto_3
    if-ltz p2, :cond_8

    .line 717
    new-instance v4, Ljava/io/File;

    aget-object v5, p3, p2

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 718
    invoke-virtual {v4}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 719
    array-length v5, v5

    if-nez v5, :cond_7

    .line 720
    :cond_4
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    iget-boolean v6, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz v6, :cond_5

    const/4 v6, 0x3

    goto :goto_4

    :cond_5
    iget v6, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    :goto_4
    invoke-virtual {p0, v5, v6}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    .line 722
    invoke-direct {p0, v4}, Lorg/apache/tools/ant/taskdefs/Delete;->delete(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 723
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "Unable to delete directory "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/apache/tools/ant/taskdefs/Delete;->handle(Ljava/lang/String;)V

    goto :goto_5

    :cond_6
    add-int/lit8 v1, v1, 0x1

    :cond_7
    :goto_5
    add-int/lit8 p2, p2, -0x1

    goto :goto_3

    :cond_8
    if-lez v1, :cond_b

    .line 732
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    const-string p3, "Deleted "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string p3, " director"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-ne v1, v0, :cond_9

    const-string p3, "y"

    goto :goto_6

    :cond_9
    const-string p3, "ies"

    :goto_6
    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p3, " form "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iget-boolean p2, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz p2, :cond_a

    goto :goto_7

    :cond_a
    iget v3, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    :goto_7
    invoke-virtual {p0, p1, v3}, Lorg/apache/tools/ant/taskdefs/Delete;->log(Ljava/lang/String;I)V

    :cond_b
    return-void
.end method

.method public setCaseSensitive(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 320
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 321
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->setCaseSensitive(Z)V

    return-void
.end method

.method public setDefaultexcludes(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 287
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 288
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->setDefaultexcludes(Z)V

    return-void
.end method

.method public setDeleteOnExit(Z)V
    .locals 0

    .line 179
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->deleteOnExit:Z

    return-void
.end method

.method public setDir(Ljava/io/File;)V
    .locals 1

    .line 130
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->dir:Ljava/io/File;

    .line 131
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Delete;->getImplicitFileSet()Lorg/apache/tools/ant/types/FileSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/FileSet;->setDir(Ljava/io/File;)V

    return-void
.end method

.method public setExcludes(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 275
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 276
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->setExcludes(Ljava/lang/String;)V

    return-void
.end method

.method public setExcludesfile(Ljava/io/File;)V
    .locals 1

    const/4 v0, 0x1

    .line 309
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 310
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->setExcludesfile(Ljava/io/File;)V

    return-void
.end method

.method public setFailOnError(Z)V
    .locals 0

    .line 169
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->failonerror:Z

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->file:Ljava/io/File;

    return-void
.end method

.method public setFollowSymlinks(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 330
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 331
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->setFollowSymlinks(Z)V

    return-void
.end method

.method public setIncludeEmptyDirs(Z)V
    .locals 0

    .line 189
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->includeEmpty:Z

    return-void
.end method

.method public setIncludes(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 264
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 265
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->setIncludes(Ljava/lang/String;)V

    return-void
.end method

.method public setIncludesfile(Ljava/io/File;)V
    .locals 1

    const/4 v0, 0x1

    .line 298
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Delete;->usedMatchingTask:Z

    .line 299
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->setIncludesfile(Ljava/io/File;)V

    return-void
.end method

.method public setQuiet(Z)V
    .locals 0

    .line 157
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->quiet:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 159
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->failonerror:Z

    :cond_0
    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    .line 141
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x3

    .line 143
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Delete;->verbosity:I

    :goto_0
    return-void
.end method
