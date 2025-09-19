.class public Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;
.super Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;
.source "ModifiedSelector.java"

# interfaces
.implements Lorg/apache/tools/ant/BuildListener;
.implements Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;,
        Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;,
        Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;
    }
.end annotation


# static fields
.field private static final ALGORITHM_START:Ljava/lang/String; = "algorithm."

.field private static final CACHE_START:Ljava/lang/String; = "cache."

.field private static final COMPARATOR_START:Ljava/lang/String; = "comparator."

.field static synthetic class$java$util$Comparator:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$types$selectors$modifiedselector$Algorithm:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$types$selectors$modifiedselector$Cache:Ljava/lang/Class;


# instance fields
.field private algoName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;

.field private algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

.field private algorithmClass:Ljava/lang/String;

.field private cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

.field private cacheClass:Ljava/lang/String;

.field private cacheName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;

.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private compName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;

.field private comparator:Ljava/util/Comparator;

.field private comparatorClass:Ljava/lang/String;

.field private configParameter:Ljava/util/Vector;

.field private delayUpdate:Z

.field private isConfigured:Z

.field private modified:I

.field private myClassLoader:Ljava/lang/ClassLoader;

.field private selectDirectories:Z

.field private selectResourcesWithoutInputStream:Z

.field private specialParameter:Ljava/util/Vector;

.field private update:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 232
    invoke-direct {p0}, Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;-><init>()V

    const/4 v0, 0x0

    .line 156
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cacheName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;

    .line 162
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algoName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;

    .line 168
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->compName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;

    const/4 v1, 0x1

    .line 174
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->update:Z

    .line 177
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->selectDirectories:Z

    .line 183
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->selectResourcesWithoutInputStream:Z

    .line 186
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->delayUpdate:Z

    .line 193
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->comparator:Ljava/util/Comparator;

    .line 196
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    .line 199
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    const/4 v1, 0x0

    .line 202
    iput v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->modified:I

    .line 205
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->isConfigured:Z

    .line 211
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->configParameter:Ljava/util/Vector;

    .line 219
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->specialParameter:Ljava/util/Vector;

    .line 222
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->myClassLoader:Ljava/lang/ClassLoader;

    .line 225
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->classpath:Lorg/apache/tools/ant/types/Path;

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 333
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private isSelected(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 496
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->validate()V

    .line 497
    new-instance p3, Ljava/io/File;

    invoke-direct {p3, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 500
    invoke-virtual {p3}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 501
    iget-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->selectDirectories:Z

    return p1

    .line 505
    :cond_0
    iget-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 506
    iget-object p2, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    invoke-interface {p2, p3}, Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;->getValue(Ljava/io/File;)Ljava/lang/String;

    move-result-object p2

    .line 508
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->comparator:Ljava/util/Comparator;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 511
    :goto_0
    iget-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->update:Z

    if-eqz v1, :cond_2

    if-eqz p1, :cond_2

    .line 512
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-interface {v1, p3, p2}, Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 513
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getModified()I

    move-result p2

    add-int/2addr p2, v0

    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setModified(I)V

    .line 514
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getDelayUpdate()Z

    move-result p2

    if-nez p2, :cond_2

    .line 515
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->saveCache()V

    :cond_2
    return p1
.end method


# virtual methods
.method public addClasspath(Lorg/apache/tools/ant/types/Path;)V
    .locals 1

    .line 632
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 635
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->classpath:Lorg/apache/tools/ant/types/Path;

    return-void

    .line 633
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "<classpath> can be set only once."

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addParam(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 674
    new-instance v0, Lorg/apache/tools/ant/types/Parameter;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Parameter;-><init>()V

    .line 675
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Parameter;->setName(Ljava/lang/String;)V

    .line 676
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Parameter;->setValue(Ljava/lang/String;)V

    .line 677
    iget-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->configParameter:Ljava/util/Vector;

    invoke-virtual {p1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addParam(Lorg/apache/tools/ant/types/Parameter;)V
    .locals 1

    .line 686
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->configParameter:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public buildFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 0

    .line 813
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getDelayUpdate()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 814
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->saveCache()V

    :cond_0
    return-void
.end method

.method public buildStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 0

    return-void
.end method

.method public configure()V
    .locals 7

    .line 275
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->isConfigured:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 278
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->isConfigured:Z

    .line 283
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    const-string v2, "cache.properties"

    if-eqz v1, :cond_1

    .line 288
    new-instance v3, Ljava/io/File;

    invoke-virtual {v1}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v3, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 291
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, p0}, Lorg/apache/tools/ant/Project;->addBuildListener(Lorg/apache/tools/ant/BuildListener;)V

    goto :goto_0

    .line 294
    :cond_1
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 295
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setDelayUpdate(Z)V

    .line 297
    :goto_0
    new-instance v1, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;

    invoke-direct {v1, v3}, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;-><init>(Ljava/io/File;)V

    .line 298
    new-instance v2, Lorg/apache/tools/ant/types/selectors/modifiedselector/DigestAlgorithm;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/selectors/modifiedselector/DigestAlgorithm;-><init>()V

    .line 299
    new-instance v3, Lorg/apache/tools/ant/types/selectors/modifiedselector/EqualComparator;

    invoke-direct {v3}, Lorg/apache/tools/ant/types/selectors/modifiedselector/EqualComparator;-><init>()V

    .line 300
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->update:Z

    .line 301
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->selectDirectories:Z

    .line 306
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->configParameter:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 307
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/types/Parameter;

    .line 308
    invoke-virtual {v4}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_2

    .line 310
    iget-object v5, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->specialParameter:Ljava/util/Vector;

    invoke-virtual {v5, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 312
    :cond_2
    invoke-virtual {p0, v4}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->useParameter(Lorg/apache/tools/ant/types/Parameter;)V

    goto :goto_1

    .line 315
    :cond_3
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->configParameter:Ljava/util/Vector;

    .line 318
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algoName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;

    if-eqz v0, :cond_6

    .line 320
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v2, "hashvalue"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 321
    new-instance v0, Lorg/apache/tools/ant/types/selectors/modifiedselector/HashvalueAlgorithm;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/HashvalueAlgorithm;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    goto :goto_2

    .line 322
    :cond_4
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algoName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v2, "digest"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 323
    new-instance v0, Lorg/apache/tools/ant/types/selectors/modifiedselector/DigestAlgorithm;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/DigestAlgorithm;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    goto :goto_2

    .line 324
    :cond_5
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algoName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v2, "checksum"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 325
    new-instance v0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ChecksumAlgorithm;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ChecksumAlgorithm;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    goto :goto_2

    .line 328
    :cond_6
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithmClass:Ljava/lang/String;

    if-eqz v0, :cond_8

    .line 330
    sget-object v2, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->class$org$apache$tools$ant$types$selectors$modifiedselector$Algorithm:Ljava/lang/Class;

    if-nez v2, :cond_7

    const-string v2, "org.apache.tools.ant.types.selectors.modifiedselector.Algorithm"

    invoke-static {v2}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->class$org$apache$tools$ant$types$selectors$modifiedselector$Algorithm:Ljava/lang/Class;

    :cond_7
    const-string v4, "is not an Algorithm."

    invoke-virtual {p0, v0, v4, v2}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->loadClass(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    goto :goto_2

    .line 336
    :cond_8
    iput-object v2, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    .line 341
    :cond_9
    :goto_2
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cacheName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;

    if-eqz v0, :cond_a

    .line 343
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "propertyfile"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 344
    new-instance v0, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/PropertiesfileCache;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    goto :goto_3

    .line 347
    :cond_a
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cacheClass:Ljava/lang/String;

    if-eqz v0, :cond_c

    .line 349
    sget-object v1, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->class$org$apache$tools$ant$types$selectors$modifiedselector$Cache:Ljava/lang/Class;

    if-nez v1, :cond_b

    const-string v1, "org.apache.tools.ant.types.selectors.modifiedselector.Cache"

    invoke-static {v1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->class$org$apache$tools$ant$types$selectors$modifiedselector$Cache:Ljava/lang/Class;

    :cond_b
    const-string v2, "is not a Cache."

    invoke-virtual {p0, v0, v2, v1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->loadClass(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    goto :goto_3

    .line 352
    :cond_c
    iput-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    .line 357
    :cond_d
    :goto_3
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->compName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;

    if-eqz v0, :cond_10

    .line 359
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "equal"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 360
    new-instance v0, Lorg/apache/tools/ant/types/selectors/modifiedselector/EqualComparator;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/EqualComparator;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->comparator:Ljava/util/Comparator;

    goto :goto_4

    .line 361
    :cond_e
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->compName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "rule"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_4

    .line 365
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "RuleBasedCollator not yet supported."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 370
    :cond_10
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->comparatorClass:Ljava/lang/String;

    if-eqz v0, :cond_12

    .line 372
    sget-object v1, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->class$java$util$Comparator:Ljava/lang/Class;

    if-nez v1, :cond_11

    const-string v1, "java.util.Comparator"

    invoke-static {v1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->class$java$util$Comparator:Ljava/lang/Class;

    :cond_11
    const-string v2, "is not a Comparator."

    invoke-virtual {p0, v0, v2, v1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->loadClass(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Comparator;

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->comparator:Ljava/util/Comparator;

    goto :goto_4

    .line 378
    :cond_12
    iput-object v3, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->comparator:Ljava/util/Comparator;

    .line 385
    :goto_4
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->specialParameter:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 386
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Parameter;

    .line 387
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->useParameter(Lorg/apache/tools/ant/types/Parameter;)V

    goto :goto_5

    .line 389
    :cond_13
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->specialParameter:Ljava/util/Vector;

    return-void
.end method

.method public getAlgorithm()Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;
    .locals 1

    .line 912
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    return-object v0
.end method

.method public getCache()Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;
    .locals 1

    .line 886
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    return-object v0
.end method

.method public getClassLoader()Ljava/lang/ClassLoader;
    .locals 2

    .line 644
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->myClassLoader:Ljava/lang/ClassLoader;

    if-nez v0, :cond_1

    .line 645
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->myClassLoader:Ljava/lang/ClassLoader;

    .line 651
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->myClassLoader:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method public getComparator()Ljava/util/Comparator;
    .locals 1

    .line 938
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->comparator:Ljava/util/Comparator;

    return-object v0
.end method

.method public getDelayUpdate()Z
    .locals 1

    .line 614
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->delayUpdate:Z

    return v0
.end method

.method public getModified()I
    .locals 1

    .line 596
    iget v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->modified:I

    return v0
.end method

.method public isSelected(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)Z
    .locals 0

    .line 482
    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->isSelected(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isSelected(Lorg/apache/tools/ant/types/Resource;)Z
    .locals 6

    .line 438
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->isFilesystemOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 441
    check-cast p1, Lorg/apache/tools/ant/types/resources/FileResource;

    .line 442
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object v0

    .line 443
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/FileResource;->getName()Ljava/lang/String;

    move-result-object v1

    .line 444
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/FileResource;->getBaseDir()Ljava/io/File;

    move-result-object p1

    .line 445
    invoke-virtual {p0, p1, v1, v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->isSelected(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)Z

    move-result p1

    return p1

    .line 450
    :cond_0
    :try_start_0
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    const-string v1, "modified-"

    const-string v2, ".tmp"

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    .line 451
    invoke-virtual/range {v0 .. v5}, Lorg/apache/tools/ant/util/FileUtils;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;ZZ)Ljava/io/File;

    move-result-object v0

    .line 452
    new-instance v1, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    .line 453
    invoke-static {p1, v1}, Lorg/apache/tools/ant/util/ResourceUtils;->copyResource(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;)V

    .line 454
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->toLongString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v0, v2}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->isSelected(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 467
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    nop

    .line 459
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "The resource \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "\' does not provide an InputStream, so it is not checked. "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "Akkording to \'selres\' attribute value it is "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->selectResourcesWithoutInputStream:Z

    if-eqz p1, :cond_1

    const-string p1, ""

    goto :goto_0

    :cond_1
    const-string p1, " not"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "selected."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->log(Ljava/lang/String;I)V

    .line 465
    iget-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->selectResourcesWithoutInputStream:Z

    return p1
.end method

.method protected loadClass(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 3

    const-string v0, "Specified class ("

    .line 405
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 408
    invoke-virtual {v1, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    goto :goto_0

    .line 410
    :cond_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 413
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    .line 415
    invoke-virtual {p3, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    return-object v1

    .line 416
    :cond_1
    new-instance p3, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, ") "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 422
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 420
    :catch_1
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance p3, Ljava/lang/StringBuffer;

    invoke-direct {p3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, ") not found."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public messageLogged(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 0

    return-void
.end method

.method protected saveCache()V
    .locals 1

    .line 527
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getModified()I

    move-result v0

    if-lez v0, :cond_0

    .line 528
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    invoke-interface {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;->save()V

    const/4 v0, 0x0

    .line 529
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setModified(I)V

    :cond_0
    return-void
.end method

.method public setAlgorithm(Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;)V
    .locals 0

    .line 919
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algoName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;

    return-void
.end method

.method public setAlgorithmClass(Ljava/lang/String;)V
    .locals 0

    .line 542
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithmClass:Ljava/lang/String;

    return-void
.end method

.method public setCache(Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;)V
    .locals 0

    .line 893
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cacheName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;

    return-void
.end method

.method public setCacheClass(Ljava/lang/String;)V
    .locals 0

    .line 560
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cacheClass:Ljava/lang/String;

    return-void
.end method

.method public setClassLoader(Ljava/lang/ClassLoader;)V
    .locals 0

    .line 664
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->myClassLoader:Ljava/lang/ClassLoader;

    return-void
.end method

.method public setComparator(Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;)V
    .locals 0

    .line 945
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->compName:Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;

    return-void
.end method

.method public setComparatorClass(Ljava/lang/String;)V
    .locals 0

    .line 551
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->comparatorClass:Ljava/lang/String;

    return-void
.end method

.method public setDelayUpdate(Z)V
    .locals 0

    .line 623
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->delayUpdate:Z

    return-void
.end method

.method public setModified(I)V
    .locals 0

    .line 605
    iput p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->modified:I

    return-void
.end method

.method public setParameters([Lorg/apache/tools/ant/types/Parameter;)V
    .locals 3

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 699
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 700
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->configParameter:Ljava/util/Vector;

    aget-object v2, p1, v0

    invoke-virtual {v1, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setSeldirs(Z)V
    .locals 0

    .line 578
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->selectDirectories:Z

    return-void
.end method

.method public setSelres(Z)V
    .locals 0

    .line 587
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->selectResourcesWithoutInputStream:Z

    return-void
.end method

.method public setUpdate(Z)V
    .locals 0

    .line 569
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->update:Z

    return-void
.end method

.method public targetFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 0

    .line 824
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getDelayUpdate()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 825
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->saveCache()V

    :cond_0
    return-void
.end method

.method public targetStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 0

    return-void
.end method

.method public taskFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 0

    .line 835
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getDelayUpdate()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 836
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->saveCache()V

    :cond_0
    return-void
.end method

.method public taskStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 794
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "{modifiedselector"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const-string v1, " update="

    .line 795
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->update:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    const-string v1, " seldirs="

    .line 796
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->selectDirectories:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    const-string v1, " cache="

    .line 797
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, " algorithm="

    .line 798
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, " comparator="

    .line 799
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->comparator:Ljava/util/Comparator;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, "}"

    .line 800
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 801
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected tryToSetAParameter(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 775
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Lorg/apache/tools/ant/Project;

    invoke-direct {v0}, Lorg/apache/tools/ant/Project;-><init>()V

    .line 776
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/apache/tools/ant/IntrospectionHelper;->getHelper(Lorg/apache/tools/ant/Project;Ljava/lang/Class;)Lorg/apache/tools/ant/IntrospectionHelper;

    move-result-object v1

    .line 779
    :try_start_0
    invoke-virtual {v1, v0, p1, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper;->setAttribute(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public useParameter(Lorg/apache/tools/ant/types/Parameter;)V
    .locals 3

    .line 720
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v0

    .line 721
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object p1

    const-string v1, "cache"

    .line 722
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 723
    new-instance v0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;-><init>()V

    .line 724
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;->setValue(Ljava/lang/String;)V

    .line 725
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setCache(Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$CacheName;)V

    goto/16 :goto_0

    :cond_0
    const-string v1, "algorithm"

    .line 726
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 727
    new-instance v0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;-><init>()V

    .line 728
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;->setValue(Ljava/lang/String;)V

    .line 729
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setAlgorithm(Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$AlgorithmName;)V

    goto/16 :goto_0

    :cond_1
    const-string v1, "comparator"

    .line 730
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 731
    new-instance v0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;-><init>()V

    .line 732
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;->setValue(Ljava/lang/String;)V

    .line 733
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setComparator(Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector$ComparatorName;)V

    goto/16 :goto_0

    :cond_2
    const-string v1, "update"

    .line 734
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "true"

    if-eqz v1, :cond_3

    .line 735
    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    .line 739
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setUpdate(Z)V

    goto/16 :goto_0

    :cond_3
    const-string v1, "delayupdate"

    .line 740
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 741
    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    .line 745
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setDelayUpdate(Z)V

    goto :goto_0

    :cond_4
    const-string v1, "seldirs"

    .line 746
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 747
    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    .line 751
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setSeldirs(Z)V

    goto :goto_0

    :cond_5
    const-string v1, "cache."

    .line 752
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x6

    .line 753
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 754
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    invoke-virtual {p0, v1, v0, p1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->tryToSetAParameter(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    const-string v1, "algorithm."

    .line 755
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/16 v1, 0xa

    .line 756
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 757
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    invoke-virtual {p0, v1, v0, p1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->tryToSetAParameter(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    const-string v1, "comparator."

    .line 758
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 v1, 0xb

    .line 759
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 760
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->comparator:Ljava/util/Comparator;

    invoke-virtual {p0, v1, v0, p1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->tryToSetAParameter(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 762
    :cond_8
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Invalid parameter "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setError(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public verifySettings()V
    .locals 2

    .line 241
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->configure()V

    .line 242
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->cache:Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;

    if-nez v0, :cond_0

    const-string v0, "Cache must be set."

    .line 243
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setError(Ljava/lang/String;)V

    goto :goto_0

    .line 244
    :cond_0
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    if-nez v1, :cond_1

    const-string v0, "Algorithm must be set."

    .line 245
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setError(Ljava/lang/String;)V

    goto :goto_0

    .line 246
    :cond_1
    invoke-interface {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/Cache;->isValid()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "Cache must be proper configured."

    .line 247
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setError(Ljava/lang/String;)V

    goto :goto_0

    .line 248
    :cond_2
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->algorithm:Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;

    invoke-interface {v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;->isValid()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Algorithm must be proper configured."

    .line 249
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/modifiedselector/ModifiedSelector;->setError(Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method
