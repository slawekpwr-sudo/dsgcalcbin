.class public Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
.super Ljava/lang/Object;
.source "ImageLoaderConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imageloader/core/ImageLoaderConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field public static final DEFAULT_TASK_PROCESSING_TYPE:Lio/rong/imageloader/core/assist/QueueProcessingType;

.field public static final DEFAULT_THREAD_POOL_SIZE:I = 0x3

.field public static final DEFAULT_THREAD_PRIORITY:I = 0x3

.field private static final WARNING_OVERLAP_DISK_CACHE_NAME_GENERATOR:Ljava/lang/String; = "diskCache() and diskCacheFileNameGenerator() calls overlap each other"

.field private static final WARNING_OVERLAP_DISK_CACHE_PARAMS:Ljava/lang/String; = "diskCache(), diskCacheSize() and diskCacheFileCount calls overlap each other"

.field private static final WARNING_OVERLAP_EXECUTOR:Ljava/lang/String; = "threadPoolSize(), threadPriority() and tasksProcessingOrder() calls can overlap taskExecutor() and taskExecutorForCachedImages() calls."

.field private static final WARNING_OVERLAP_MEMORY_CACHE:Ljava/lang/String; = "memoryCache() and memoryCacheSize() calls overlap each other"


# instance fields
.field private context:Landroid/content/Context;

.field private customExecutor:Z

.field private customExecutorForCachedImages:Z

.field private decoder:Lio/rong/imageloader/core/decode/ImageDecoder;

.field private defaultDisplayImageOptions:Lio/rong/imageloader/core/DisplayImageOptions;

.field private denyCacheImageMultipleSizesInMemory:Z

.field private diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

.field private diskCacheFileCount:I

.field private diskCacheFileNameGenerator:Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;

.field private diskCacheSize:J

.field private downloader:Lio/rong/imageloader/core/download/ImageDownloader;

.field private maxImageHeightForDiskCache:I

.field private maxImageHeightForMemoryCache:I

.field private maxImageWidthForDiskCache:I

.field private maxImageWidthForMemoryCache:I

.field private memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

.field private memoryCacheSize:I

.field private processorForDiskCache:Lio/rong/imageloader/core/process/BitmapProcessor;

.field private taskExecutor:Ljava/util/concurrent/Executor;

.field private taskExecutorForCachedImages:Ljava/util/concurrent/Executor;

.field private tasksProcessingType:Lio/rong/imageloader/core/assist/QueueProcessingType;

.field private threadPoolSize:I

.field private threadPriority:I

.field private writeLogs:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 162
    sget-object v0, Lio/rong/imageloader/core/assist/QueueProcessingType;->FIFO:Lio/rong/imageloader/core/assist/QueueProcessingType;

    sput-object v0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->DEFAULT_TASK_PROCESSING_TYPE:Lio/rong/imageloader/core/assist/QueueProcessingType;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 166
    iput v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageWidthForMemoryCache:I

    .line 167
    iput v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageHeightForMemoryCache:I

    .line 168
    iput v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageWidthForDiskCache:I

    .line 169
    iput v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageHeightForDiskCache:I

    const/4 v1, 0x0

    .line 170
    iput-object v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->processorForDiskCache:Lio/rong/imageloader/core/process/BitmapProcessor;

    .line 172
    iput-object v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutor:Ljava/util/concurrent/Executor;

    .line 173
    iput-object v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutorForCachedImages:Ljava/util/concurrent/Executor;

    .line 174
    iput-boolean v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->customExecutor:Z

    .line 175
    iput-boolean v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->customExecutorForCachedImages:Z

    const/4 v2, 0x3

    .line 177
    iput v2, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPoolSize:I

    .line 178
    iput v2, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPriority:I

    .line 179
    iput-boolean v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->denyCacheImageMultipleSizesInMemory:Z

    .line 180
    sget-object v2, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->DEFAULT_TASK_PROCESSING_TYPE:Lio/rong/imageloader/core/assist/QueueProcessingType;

    iput-object v2, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->tasksProcessingType:Lio/rong/imageloader/core/assist/QueueProcessingType;

    .line 182
    iput v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCacheSize:I

    const-wide/16 v2, 0x0

    .line 183
    iput-wide v2, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheSize:J

    .line 184
    iput v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileCount:I

    .line 186
    iput-object v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    .line 187
    iput-object v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    .line 188
    iput-object v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileNameGenerator:Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;

    .line 189
    iput-object v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->downloader:Lio/rong/imageloader/core/download/ImageDownloader;

    .line 191
    iput-object v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->defaultDisplayImageOptions:Lio/rong/imageloader/core/DisplayImageOptions;

    .line 193
    iput-boolean v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->writeLogs:Z

    .line 196
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Landroid/content/Context;
    .locals 0

    .line 149
    iget-object p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)I
    .locals 0

    .line 149
    iget p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageWidthForMemoryCache:I

    return p0
.end method

.method static synthetic access$1000(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Lio/rong/imageloader/core/assist/QueueProcessingType;
    .locals 0

    .line 149
    iget-object p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->tasksProcessingType:Lio/rong/imageloader/core/assist/QueueProcessingType;

    return-object p0
.end method

.method static synthetic access$1100(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Lio/rong/imageloader/cache/disc/DiskCache;
    .locals 0

    .line 149
    iget-object p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    return-object p0
.end method

.method static synthetic access$1200(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Lio/rong/imageloader/cache/memory/MemoryCache;
    .locals 0

    .line 149
    iget-object p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    return-object p0
.end method

.method static synthetic access$1300(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Lio/rong/imageloader/core/DisplayImageOptions;
    .locals 0

    .line 149
    iget-object p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->defaultDisplayImageOptions:Lio/rong/imageloader/core/DisplayImageOptions;

    return-object p0
.end method

.method static synthetic access$1400(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Lio/rong/imageloader/core/download/ImageDownloader;
    .locals 0

    .line 149
    iget-object p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->downloader:Lio/rong/imageloader/core/download/ImageDownloader;

    return-object p0
.end method

.method static synthetic access$1500(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Lio/rong/imageloader/core/decode/ImageDecoder;
    .locals 0

    .line 149
    iget-object p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->decoder:Lio/rong/imageloader/core/decode/ImageDecoder;

    return-object p0
.end method

.method static synthetic access$1600(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Z
    .locals 0

    .line 149
    iget-boolean p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->customExecutor:Z

    return p0
.end method

.method static synthetic access$1700(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Z
    .locals 0

    .line 149
    iget-boolean p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->customExecutorForCachedImages:Z

    return p0
.end method

.method static synthetic access$1800(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Z
    .locals 0

    .line 149
    iget-boolean p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->writeLogs:Z

    return p0
.end method

.method static synthetic access$200(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)I
    .locals 0

    .line 149
    iget p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageHeightForMemoryCache:I

    return p0
.end method

.method static synthetic access$300(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)I
    .locals 0

    .line 149
    iget p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageWidthForDiskCache:I

    return p0
.end method

.method static synthetic access$400(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)I
    .locals 0

    .line 149
    iget p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageHeightForDiskCache:I

    return p0
.end method

.method static synthetic access$500(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Lio/rong/imageloader/core/process/BitmapProcessor;
    .locals 0

    .line 149
    iget-object p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->processorForDiskCache:Lio/rong/imageloader/core/process/BitmapProcessor;

    return-object p0
.end method

.method static synthetic access$600(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 149
    iget-object p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static synthetic access$700(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 149
    iget-object p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutorForCachedImages:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static synthetic access$800(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)I
    .locals 0

    .line 149
    iget p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPoolSize:I

    return p0
.end method

.method static synthetic access$900(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;)I
    .locals 0

    .line 149
    iget p0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPriority:I

    return p0
.end method

.method private initEmptyFieldsWithDefaultValues()V
    .locals 5

    .line 564
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutor:Ljava/util/concurrent/Executor;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 565
    iget v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPoolSize:I

    iget v2, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPriority:I

    iget-object v3, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->tasksProcessingType:Lio/rong/imageloader/core/assist/QueueProcessingType;

    .line 566
    invoke-static {v0, v2, v3}, Lio/rong/imageloader/core/DefaultConfigurationFactory;->createExecutor(IILio/rong/imageloader/core/assist/QueueProcessingType;)Ljava/util/concurrent/Executor;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutor:Ljava/util/concurrent/Executor;

    goto :goto_0

    .line 568
    :cond_0
    iput-boolean v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->customExecutor:Z

    .line 570
    :goto_0
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutorForCachedImages:Ljava/util/concurrent/Executor;

    if-nez v0, :cond_1

    .line 571
    iget v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPoolSize:I

    iget v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPriority:I

    iget-object v2, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->tasksProcessingType:Lio/rong/imageloader/core/assist/QueueProcessingType;

    .line 572
    invoke-static {v0, v1, v2}, Lio/rong/imageloader/core/DefaultConfigurationFactory;->createExecutor(IILio/rong/imageloader/core/assist/QueueProcessingType;)Ljava/util/concurrent/Executor;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutorForCachedImages:Ljava/util/concurrent/Executor;

    goto :goto_1

    .line 574
    :cond_1
    iput-boolean v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->customExecutorForCachedImages:Z

    .line 576
    :goto_1
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    if-nez v0, :cond_3

    .line 577
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileNameGenerator:Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;

    if-nez v0, :cond_2

    .line 578
    invoke-static {}, Lio/rong/imageloader/core/DefaultConfigurationFactory;->createFileNameGenerator()Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileNameGenerator:Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;

    .line 580
    :cond_2
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->context:Landroid/content/Context;

    iget-object v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileNameGenerator:Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;

    iget-wide v2, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheSize:J

    iget v4, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileCount:I

    .line 581
    invoke-static {v0, v1, v2, v3, v4}, Lio/rong/imageloader/core/DefaultConfigurationFactory;->createDiskCache(Landroid/content/Context;Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;JI)Lio/rong/imageloader/cache/disc/DiskCache;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    .line 583
    :cond_3
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    if-nez v0, :cond_4

    .line 584
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->context:Landroid/content/Context;

    iget v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCacheSize:I

    invoke-static {v0, v1}, Lio/rong/imageloader/core/DefaultConfigurationFactory;->createMemoryCache(Landroid/content/Context;I)Lio/rong/imageloader/cache/memory/MemoryCache;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    .line 586
    :cond_4
    iget-boolean v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->denyCacheImageMultipleSizesInMemory:Z

    if-eqz v0, :cond_5

    .line 587
    new-instance v0, Lio/rong/imageloader/cache/memory/impl/FuzzyKeyMemoryCache;

    iget-object v1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    invoke-static {}, Lio/rong/imageloader/utils/MemoryCacheUtils;->createFuzzyKeyComparator()Ljava/util/Comparator;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lio/rong/imageloader/cache/memory/impl/FuzzyKeyMemoryCache;-><init>(Lio/rong/imageloader/cache/memory/MemoryCache;Ljava/util/Comparator;)V

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    .line 589
    :cond_5
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->downloader:Lio/rong/imageloader/core/download/ImageDownloader;

    if-nez v0, :cond_6

    .line 590
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->context:Landroid/content/Context;

    invoke-static {v0}, Lio/rong/imageloader/core/DefaultConfigurationFactory;->createImageDownloader(Landroid/content/Context;)Lio/rong/imageloader/core/download/ImageDownloader;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->downloader:Lio/rong/imageloader/core/download/ImageDownloader;

    .line 592
    :cond_6
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->decoder:Lio/rong/imageloader/core/decode/ImageDecoder;

    if-nez v0, :cond_7

    .line 593
    iget-boolean v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->writeLogs:Z

    invoke-static {v0}, Lio/rong/imageloader/core/DefaultConfigurationFactory;->createImageDecoder(Z)Lio/rong/imageloader/core/decode/ImageDecoder;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->decoder:Lio/rong/imageloader/core/decode/ImageDecoder;

    .line 595
    :cond_7
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->defaultDisplayImageOptions:Lio/rong/imageloader/core/DisplayImageOptions;

    if-nez v0, :cond_8

    .line 596
    invoke-static {}, Lio/rong/imageloader/core/DisplayImageOptions;->createSimple()Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->defaultDisplayImageOptions:Lio/rong/imageloader/core/DisplayImageOptions;

    :cond_8
    return-void
.end method


# virtual methods
.method public build()Lio/rong/imageloader/core/ImageLoaderConfiguration;
    .locals 2

    .line 559
    invoke-direct {p0}, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->initEmptyFieldsWithDefaultValues()V

    .line 560
    new-instance v0, Lio/rong/imageloader/core/ImageLoaderConfiguration;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/rong/imageloader/core/ImageLoaderConfiguration;-><init>(Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;Lio/rong/imageloader/core/ImageLoaderConfiguration$1;)V

    return-object v0
.end method

.method public defaultDisplayImageOptions(Lio/rong/imageloader/core/DisplayImageOptions;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 0

    .line 543
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->defaultDisplayImageOptions:Lio/rong/imageloader/core/DisplayImageOptions;

    return-object p0
.end method

.method public denyCacheImageMultipleSizesInMemory()Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 1

    const/4 v0, 0x1

    .line 333
    iput-boolean v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->denyCacheImageMultipleSizesInMemory:Z

    return-object p0
.end method

.method public discCache(Lio/rong/imageloader/cache/disc/DiskCache;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 485
    invoke-virtual {p0, p1}, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCache(Lio/rong/imageloader/cache/disc/DiskCache;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p1

    return-object p1
.end method

.method public discCacheExtraOptions(IILio/rong/imageloader/core/process/BitmapProcessor;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 221
    invoke-virtual {p0, p1, p2, p3}, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheExtraOptions(IILio/rong/imageloader/core/process/BitmapProcessor;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p1

    return-object p1
.end method

.method public discCacheFileCount(I)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 439
    invoke-virtual {p0, p1}, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileCount(I)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p1

    return-object p1
.end method

.method public discCacheFileNameGenerator(Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 464
    invoke-virtual {p0, p1}, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileNameGenerator(Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p1

    return-object p1
.end method

.method public discCacheSize(I)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 414
    invoke-virtual {p0, p1}, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheSize(I)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p1

    return-object p1
.end method

.method public diskCache(Lio/rong/imageloader/cache/disc/DiskCache;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 6

    .line 503
    iget-wide v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheSize:J

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_0

    iget v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileCount:I

    if-lez v0, :cond_1

    :cond_0
    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "diskCache(), diskCacheSize() and diskCacheFileCount calls overlap each other"

    .line 504
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 506
    :cond_1
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileNameGenerator:Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;

    if-eqz v0, :cond_2

    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "diskCache() and diskCacheFileNameGenerator() calls overlap each other"

    .line 507
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 510
    :cond_2
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    return-object p0
.end method

.method public diskCacheExtraOptions(IILio/rong/imageloader/core/process/BitmapProcessor;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 0

    .line 234
    iput p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageWidthForDiskCache:I

    .line 235
    iput p2, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageHeightForDiskCache:I

    .line 236
    iput-object p3, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->processorForDiskCache:Lio/rong/imageloader/core/process/BitmapProcessor;

    return-object p0
.end method

.method public diskCacheFileCount(I)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    if-lez p1, :cond_1

    .line 453
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "diskCache(), diskCacheSize() and diskCacheFileCount calls overlap each other"

    .line 454
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 457
    :cond_0
    iput p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileCount:I

    return-object p0

    .line 451
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "maxFileCount must be a positive number"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public diskCacheFileNameGenerator(Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    .line 474
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "diskCache() and diskCacheFileNameGenerator() calls overlap each other"

    .line 475
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 478
    :cond_0
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileNameGenerator:Lio/rong/imageloader/cache/disc/naming/FileNameGenerator;

    return-object p0
.end method

.method public diskCacheSize(I)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    if-lez p1, :cond_1

    .line 428
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCache:Lio/rong/imageloader/cache/disc/DiskCache;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "diskCache(), diskCacheSize() and diskCacheFileCount calls overlap each other"

    .line 429
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    int-to-long v0, p1

    .line 432
    iput-wide v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->diskCacheSize:J

    return-object p0

    .line 426
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "maxCacheSize must be a positive number"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public imageDecoder(Lio/rong/imageloader/core/decode/ImageDecoder;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 0

    .line 532
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->decoder:Lio/rong/imageloader/core/decode/ImageDecoder;

    return-object p0
.end method

.method public imageDownloader(Lio/rong/imageloader/core/download/ImageDownloader;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 0

    .line 521
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->downloader:Lio/rong/imageloader/core/download/ImageDownloader;

    return-object p0
.end method

.method public memoryCache(Lio/rong/imageloader/cache/memory/MemoryCache;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    .line 403
    iget v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCacheSize:I

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "memoryCache() and memoryCacheSize() calls overlap each other"

    .line 404
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 407
    :cond_0
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    return-object p0
.end method

.method public memoryCacheExtraOptions(II)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 0

    .line 208
    iput p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageWidthForMemoryCache:I

    .line 209
    iput p2, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->maxImageHeightForMemoryCache:I

    return-object p0
.end method

.method public memoryCacheSize(I)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    if-lez p1, :cond_1

    .line 361
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "memoryCache() and memoryCacheSize() calls overlap each other"

    .line 362
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 365
    :cond_0
    iput p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCacheSize:I

    return-object p0

    .line 359
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "memoryCacheSize must be a positive number"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public memoryCacheSizePercentage(I)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    if-lez p1, :cond_1

    const/16 v0, 0x64

    if-ge p1, v0, :cond_1

    .line 383
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCache:Lio/rong/imageloader/cache/memory/MemoryCache;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "memoryCache() and memoryCacheSize() calls overlap each other"

    .line 384
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 387
    :cond_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    long-to-float v0, v0

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    mul-float v0, v0, p1

    float-to-int p1, v0

    .line 388
    iput p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->memoryCacheSize:I

    return-object p0

    .line 380
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "availableMemoryPercent must be in range (0 < % < 100)"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public taskExecutor(Ljava/util/concurrent/Executor;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    .line 254
    iget v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPoolSize:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    iget v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPriority:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->tasksProcessingType:Lio/rong/imageloader/core/assist/QueueProcessingType;

    sget-object v1, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->DEFAULT_TASK_PROCESSING_TYPE:Lio/rong/imageloader/core/assist/QueueProcessingType;

    if-eq v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "threadPoolSize(), threadPriority() and tasksProcessingOrder() calls can overlap taskExecutor() and taskExecutorForCachedImages() calls."

    .line 255
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 258
    :cond_1
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public taskExecutorForCachedImages(Ljava/util/concurrent/Executor;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    .line 281
    iget v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPoolSize:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    iget v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPriority:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->tasksProcessingType:Lio/rong/imageloader/core/assist/QueueProcessingType;

    sget-object v1, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->DEFAULT_TASK_PROCESSING_TYPE:Lio/rong/imageloader/core/assist/QueueProcessingType;

    if-eq v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "threadPoolSize(), threadPriority() and tasksProcessingOrder() calls can overlap taskExecutor() and taskExecutorForCachedImages() calls."

    .line 282
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 285
    :cond_1
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutorForCachedImages:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public tasksProcessingOrder(Lio/rong/imageloader/core/assist/QueueProcessingType;)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    .line 342
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutor:Ljava/util/concurrent/Executor;

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutorForCachedImages:Ljava/util/concurrent/Executor;

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "threadPoolSize(), threadPriority() and tasksProcessingOrder() calls can overlap taskExecutor() and taskExecutorForCachedImages() calls."

    .line 343
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 346
    :cond_1
    iput-object p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->tasksProcessingType:Lio/rong/imageloader/core/assist/QueueProcessingType;

    return-object p0
.end method

.method public threadPoolSize(I)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    .line 294
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutor:Ljava/util/concurrent/Executor;

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutorForCachedImages:Ljava/util/concurrent/Executor;

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "threadPoolSize(), threadPriority() and tasksProcessingOrder() calls can overlap taskExecutor() and taskExecutorForCachedImages() calls."

    .line 295
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 298
    :cond_1
    iput p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPoolSize:I

    return-object p0
.end method

.method public threadPriority(I)Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 2

    .line 308
    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutor:Ljava/util/concurrent/Executor;

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->taskExecutorForCachedImages:Ljava/util/concurrent/Executor;

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "threadPoolSize(), threadPriority() and tasksProcessingOrder() calls can overlap taskExecutor() and taskExecutorForCachedImages() calls."

    .line 309
    invoke-static {v1, v0}, Lio/rong/imageloader/utils/L;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    const/4 v0, 0x1

    if-ge p1, v0, :cond_2

    .line 313
    iput v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPriority:I

    goto :goto_0

    :cond_2
    const/16 v0, 0xa

    if-le p1, v0, :cond_3

    .line 316
    iput v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPriority:I

    goto :goto_0

    .line 318
    :cond_3
    iput p1, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->threadPriority:I

    :goto_0
    return-object p0
.end method

.method public writeDebugLogs()Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;
    .locals 1

    const/4 v0, 0x1

    .line 553
    iput-boolean v0, p0, Lio/rong/imageloader/core/ImageLoaderConfiguration$Builder;->writeLogs:Z

    return-object p0
.end method
