.class public Lorg/apache/tools/ant/taskdefs/Concat;
.super Lorg/apache/tools/ant/Task;
.source "Concat.java"

# interfaces
.implements Lorg/apache/tools/ant/types/ResourceCollection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;,
        Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;,
        Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;,
        Lorg/apache/tools/ant/taskdefs/Concat$TextElement;
    }
.end annotation


# static fields
.field private static final BUFFER_SIZE:I = 0x2000

.field private static final EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field private static final NOT_EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;


# instance fields
.field private append:Z

.field private binary:Z

.field private destinationFile:Ljava/io/File;

.field private encoding:Ljava/lang/String;

.field private eolString:Ljava/lang/String;

.field private filterChains:Ljava/util/Vector;

.field private fixLastLine:Z

.field private footer:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

.field private forceOverwrite:Z

.field private header:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

.field private identityReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

.field private outputEncoding:Ljava/lang/String;

.field private outputWriter:Ljava/io/Writer;

.field private rc:Lorg/apache/tools/ant/types/ResourceCollection;

.field private resourceReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

.field private textBuffer:Ljava/lang/StringBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 82
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Concat;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    .line 84
    new-instance v0, Lorg/apache/tools/ant/types/resources/selectors/Exists;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/selectors/Exists;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Concat;->EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    .line 85
    new-instance v0, Lorg/apache/tools/ant/types/resources/selectors/Not;

    sget-object v1, Lorg/apache/tools/ant/taskdefs/Concat;->EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/resources/selectors/Not;-><init>(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Concat;->NOT_EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 501
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x1

    .line 471
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->forceOverwrite:Z

    const/4 v0, 0x0

    .line 477
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->fixLastLine:Z

    const/4 v0, 0x0

    .line 481
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputWriter:Ljava/io/Writer;

    .line 483
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$1;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Concat$1;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->resourceReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    .line 492
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$2;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Concat$2;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->identityReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    .line 502
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->reset()V

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->eolString:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/Concat;)Z
    .locals 0

    .line 77
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->fixLastLine:Z

    return p0
.end method

.method static synthetic access$1000(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->identityReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    return-object p0
.end method

.method static synthetic access$1100(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->encoding:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/StringBuffer;
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    return-object p0
.end method

.method static synthetic access$300(Lorg/apache/tools/ant/taskdefs/Concat;)Z
    .locals 0

    .line 77
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->binary:Z

    return p0
.end method

.method static synthetic access$400(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->resourceReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    return-object p0
.end method

.method static synthetic access$600(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)Ljava/io/Reader;
    .locals 0

    .line 77
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Concat;->getFilteredReader(Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->header:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    return-object p0
.end method

.method static synthetic access$800(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->footer:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    return-object p0
.end method

.method private getFilteredReader(Ljava/io/Reader;)Ljava/io/Reader;
    .locals 2

    .line 921
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    if-nez v0, :cond_0

    return-object p1

    .line 924
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;

    invoke-direct {v0}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;-><init>()V

    const/16 v1, 0x2000

    .line 925
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setBufferSize(I)V

    .line 926
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setPrimaryReader(Ljava/io/Reader;)V

    .line 927
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setFilterChains(Ljava/util/Vector;)V

    .line 928
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 930
    invoke-virtual {v0}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->getAssembledReader()Ljava/io/Reader;

    move-result-object p1

    return-object p1
.end method

.method private getResources()Lorg/apache/tools/ant/types/ResourceCollection;
    .locals 4

    .line 845
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    if-nez v0, :cond_0

    .line 846
    new-instance v0, Lorg/apache/tools/ant/types/resources/StringResource;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/types/resources/StringResource;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/String;)V

    return-object v0

    .line 848
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/types/resources/Restrict;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Restrict;-><init>()V

    .line 849
    sget-object v1, Lorg/apache/tools/ant/taskdefs/Concat;->NOT_EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    .line 850
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 851
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Restrict;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 852
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v2, " does not exist."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Concat;->log(Ljava/lang/String;I)V

    goto :goto_0

    .line 854
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    if-eqz v0, :cond_4

    .line 855
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-interface {v0}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 856
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 857
    instance-of v2, v1, Lorg/apache/tools/ant/types/resources/FileResource;

    if-eqz v2, :cond_2

    .line 858
    check-cast v1, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object v1

    .line 859
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Concat;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    invoke-virtual {v2, v1, v3}, Lorg/apache/tools/ant/util/FileUtils;->fileNameEquals(Ljava/io/File;Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    .line 860
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Input file \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, "\" is the same as the output file."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 866
    :cond_4
    new-instance v0, Lorg/apache/tools/ant/types/resources/Restrict;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Restrict;-><init>()V

    .line 867
    sget-object v1, Lorg/apache/tools/ant/taskdefs/Concat;->EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    .line 868
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-object v0
.end method

.method private isUpToDate(Lorg/apache/tools/ant/types/ResourceCollection;)Z
    .locals 7

    .line 873
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->forceOverwrite:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 876
    :cond_0
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 877
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    .line 878
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_2

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v2

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    :cond_2
    return v1

    :cond_3
    const/4 p1, 0x1

    return p1

    :cond_4
    :goto_0
    return v1
.end method

.method private pump(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 2

    .line 904
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/StreamPumper;

    invoke-direct {v1, p1, p2}, Lorg/apache/tools/ant/taskdefs/StreamPumper;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 905
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 907
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 918
    invoke-static {p1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 916
    :goto_0
    invoke-static {p2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_1

    .line 910
    :catch_0
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 916
    :goto_1
    invoke-static {p1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    invoke-static {p2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 915
    throw v0

    .line 916
    :catch_1
    :goto_2
    invoke-static {p1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    goto :goto_0

    :goto_3
    return-void
.end method

.method private sanitizeText()V
    .locals 2

    .line 893
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 894
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    :cond_0
    return-void
.end method

.method private validate()V
    .locals 2

    .line 797
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->sanitizeText()V

    .line 800
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->binary:Z

    if-eqz v0, :cond_5

    .line 801
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    if-nez v0, :cond_4

    .line 805
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->encoding:Ljava/lang/String;

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 810
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    if-nez v0, :cond_2

    .line 814
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->fixLastLine:Z

    if-nez v0, :cond_1

    .line 818
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->header:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->footer:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    if-nez v0, :cond_0

    goto :goto_0

    .line 819
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Nested header or footer is incompatible with binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 815
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Setting fixlastline is incompatible with binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 811
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Setting filters is incompatible with binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 806
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Setting input or output encoding is incompatible with binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 802
    :cond_4
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Nested text is incompatible with binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 823
    :cond_5
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputWriter:Ljava/io/Writer;

    if-nez v0, :cond_6

    goto :goto_1

    .line 824
    :cond_6
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Cannot specify both a destination file and an output writer"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 828
    :cond_7
    :goto_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    if-nez v0, :cond_9

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_8

    goto :goto_2

    .line 830
    :cond_8
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "At least one resource must be provided, or some text."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 833
    :cond_9
    :goto_2
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    if-nez v0, :cond_a

    goto :goto_3

    .line 836
    :cond_a
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Cannot include inline text when using resources."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    :goto_3
    return-void
.end method


# virtual methods
.method public declared-synchronized add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 2

    monitor-enter p0

    .line 612
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    if-nez v0, :cond_0

    .line 613
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 614
    monitor-exit p0

    return-void

    .line 616
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    instance-of v0, v0, Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_1

    .line 617
    new-instance v0, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Resources;-><init>()V

    .line 618
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Resources;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 619
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 620
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    .line 622
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    check-cast v0, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 623
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public addFilelist(Lorg/apache/tools/ant/types/FileList;)V
    .locals 0

    .line 603
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Concat;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addFileset(Lorg/apache/tools/ant/types/FileSet;)V
    .locals 0

    .line 595
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Concat;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addFilterChain(Lorg/apache/tools/ant/types/FilterChain;)V
    .locals 1

    .line 631
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    if-nez v0, :cond_0

    .line 632
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    .line 634
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addFooter(Lorg/apache/tools/ant/taskdefs/Concat$TextElement;)V
    .locals 0

    .line 668
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->footer:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    return-void
.end method

.method public addHeader(Lorg/apache/tools/ant/taskdefs/Concat$TextElement;)V
    .locals 0

    .line 659
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->header:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    return-void
.end method

.method public addText(Ljava/lang/String;)V
    .locals 2

    .line 642
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    if-nez v0, :cond_0

    .line 645
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    .line 650
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public createPath()Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 585
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    .line 586
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Concat;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-object v0
.end method

.method public execute()V
    .locals 4

    .line 726
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->validate()V

    .line 727
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->binary:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 728
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "destfile attribute is required for binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 731
    :cond_1
    :goto_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getResources()Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object v0

    .line 732
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Concat;->isUpToDate(Lorg/apache/tools/ant/types/ResourceCollection;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 733
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, " is up-to-date."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Concat;->log(Ljava/lang/String;I)V

    return-void

    .line 736
    :cond_2
    invoke-interface {v0}, Lorg/apache/tools/ant/types/ResourceCollection;->size()I

    move-result v1

    if-nez v1, :cond_3

    return-void

    .line 740
    :cond_3
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    if-nez v1, :cond_4

    .line 742
    new-instance v1, Lorg/apache/tools/ant/taskdefs/LogOutputStream;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;-><init>(Lorg/apache/tools/ant/Task;I)V

    goto :goto_1

    .line 746
    :cond_4
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 747
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_5

    .line 748
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 751
    :cond_5
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/Concat;->append:Z

    invoke-direct {v1, v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 759
    :goto_1
    :try_start_1
    new-instance v2, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v0, v3}, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/taskdefs/Concat$1;)V

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 763
    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Concat;->pump(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void

    :catch_0
    move-exception v0

    .line 761
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    const-string v2, "error getting concatenated resource content"

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catchall_0
    move-exception v0

    .line 753
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Unable to open "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v3, " for writing"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public isFilesystemOnly()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 3

    .line 771
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->validate()V

    .line 772
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getResources()Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/taskdefs/Concat$1;)V

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public reset()V
    .locals 2

    const/4 v0, 0x0

    .line 509
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->append:Z

    const/4 v1, 0x1

    .line 510
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->forceOverwrite:Z

    const/4 v1, 0x0

    .line 511
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    .line 512
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->encoding:Ljava/lang/String;

    .line 513
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    .line 514
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->fixLastLine:Z

    .line 515
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    .line 516
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->footer:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    .line 517
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->header:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    .line 518
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->binary:Z

    .line 519
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputWriter:Ljava/io/Writer;

    .line 520
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    .line 521
    sget-object v0, Lorg/apache/tools/ant/util/StringUtils;->LINE_SEP:Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->eolString:Ljava/lang/String;

    .line 522
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/ResourceCollection;

    return-void
.end method

.method public setAppend(Z)V
    .locals 0

    .line 543
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->append:Z

    return-void
.end method

.method public setBinary(Z)V
    .locals 0

    .line 719
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->binary:Z

    return-void
.end method

.method public setDestfile(Ljava/io/File;)V
    .locals 0

    .line 532
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->destinationFile:Ljava/io/File;

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 1

    .line 552
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->encoding:Ljava/lang/String;

    .line 553
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 554
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setEol(Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;)V
    .locals 1

    .line 691
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;->getValue()Ljava/lang/String;

    move-result-object p1

    const-string v0, "cr"

    .line 692
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "mac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "lf"

    .line 694
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "unix"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "crlf"

    .line 696
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "dos"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_2
    const-string p1, "\r\n"

    .line 697
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->eolString:Ljava/lang/String;

    goto :goto_2

    :cond_3
    :goto_0
    const-string p1, "\n"

    .line 695
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->eolString:Ljava/lang/String;

    goto :goto_2

    :cond_4
    :goto_1
    const-string p1, "\r"

    .line 693
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->eolString:Ljava/lang/String;

    :cond_5
    :goto_2
    return-void
.end method

.method public setFixLastLine(Z)V
    .locals 0

    .line 679
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->fixLastLine:Z

    return-void
.end method

.method public setForce(Z)V
    .locals 0

    .line 574
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->forceOverwrite:Z

    return-void
.end method

.method public setOutputEncoding(Ljava/lang/String;)V
    .locals 0

    .line 564
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    return-void
.end method

.method public setWriter(Ljava/io/Writer;)V
    .locals 0

    .line 708
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputWriter:Ljava/io/Writer;

    return-void
.end method

.method public size()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
