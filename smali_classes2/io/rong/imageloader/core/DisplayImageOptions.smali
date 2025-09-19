.class public final Lio/rong/imageloader/core/DisplayImageOptions;
.super Ljava/lang/Object;
.source "DisplayImageOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imageloader/core/DisplayImageOptions$Builder;
    }
.end annotation


# instance fields
.field private final cacheInMemory:Z

.field private final cacheOnDisk:Z

.field private final considerExifParams:Z

.field private final decodingOptions:Landroid/graphics/BitmapFactory$Options;

.field private final delayBeforeLoading:I

.field private final displayer:Lio/rong/imageloader/core/display/BitmapDisplayer;

.field private final extraForDownloader:Ljava/lang/Object;

.field private final handler:Landroid/os/Handler;

.field private final imageForEmptyUri:Landroid/graphics/drawable/Drawable;

.field private final imageOnFail:Landroid/graphics/drawable/Drawable;

.field private final imageOnLoading:Landroid/graphics/drawable/Drawable;

.field private final imageResForEmptyUri:I

.field private final imageResOnFail:I

.field private final imageResOnLoading:I

.field private final imageScaleType:Lio/rong/imageloader/core/assist/ImageScaleType;

.field private final isSyncLoading:Z

.field private final postProcessor:Lio/rong/imageloader/core/process/BitmapProcessor;

.field private final preProcessor:Lio/rong/imageloader/core/process/BitmapProcessor;

.field private final resetViewBeforeLoading:Z


# direct methods
.method private constructor <init>(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)V
    .locals 1

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$000(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)I

    move-result v0

    iput v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResOnLoading:I

    .line 91
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$100(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)I

    move-result v0

    iput v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResForEmptyUri:I

    .line 92
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$200(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)I

    move-result v0

    iput v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResOnFail:I

    .line 93
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$300(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageOnLoading:Landroid/graphics/drawable/Drawable;

    .line 94
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$400(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageForEmptyUri:Landroid/graphics/drawable/Drawable;

    .line 95
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$500(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageOnFail:Landroid/graphics/drawable/Drawable;

    .line 96
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$600(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->resetViewBeforeLoading:Z

    .line 97
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$700(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->cacheInMemory:Z

    .line 98
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$800(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->cacheOnDisk:Z

    .line 99
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$900(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Lio/rong/imageloader/core/assist/ImageScaleType;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageScaleType:Lio/rong/imageloader/core/assist/ImageScaleType;

    .line 100
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$1000(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Landroid/graphics/BitmapFactory$Options;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->decodingOptions:Landroid/graphics/BitmapFactory$Options;

    .line 101
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$1100(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)I

    move-result v0

    iput v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->delayBeforeLoading:I

    .line 102
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$1200(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->considerExifParams:Z

    .line 103
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$1300(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->extraForDownloader:Ljava/lang/Object;

    .line 104
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$1400(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Lio/rong/imageloader/core/process/BitmapProcessor;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->preProcessor:Lio/rong/imageloader/core/process/BitmapProcessor;

    .line 105
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$1500(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Lio/rong/imageloader/core/process/BitmapProcessor;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->postProcessor:Lio/rong/imageloader/core/process/BitmapProcessor;

    .line 106
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$1600(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->displayer:Lio/rong/imageloader/core/display/BitmapDisplayer;

    .line 107
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$1700(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->handler:Landroid/os/Handler;

    .line 108
    invoke-static {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->access$1800(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lio/rong/imageloader/core/DisplayImageOptions;->isSyncLoading:Z

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imageloader/core/DisplayImageOptions$Builder;Lio/rong/imageloader/core/DisplayImageOptions$1;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lio/rong/imageloader/core/DisplayImageOptions;-><init>(Lio/rong/imageloader/core/DisplayImageOptions$Builder;)V

    return-void
.end method

.method static synthetic access$1900(Lio/rong/imageloader/core/DisplayImageOptions;)I
    .locals 0

    .line 67
    iget p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResOnLoading:I

    return p0
.end method

.method static synthetic access$2000(Lio/rong/imageloader/core/DisplayImageOptions;)I
    .locals 0

    .line 67
    iget p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResForEmptyUri:I

    return p0
.end method

.method static synthetic access$2100(Lio/rong/imageloader/core/DisplayImageOptions;)I
    .locals 0

    .line 67
    iget p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResOnFail:I

    return p0
.end method

.method static synthetic access$2200(Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 67
    iget-object p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageOnLoading:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$2300(Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 67
    iget-object p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageForEmptyUri:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$2400(Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 67
    iget-object p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageOnFail:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$2500(Lio/rong/imageloader/core/DisplayImageOptions;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->resetViewBeforeLoading:Z

    return p0
.end method

.method static synthetic access$2600(Lio/rong/imageloader/core/DisplayImageOptions;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->cacheInMemory:Z

    return p0
.end method

.method static synthetic access$2700(Lio/rong/imageloader/core/DisplayImageOptions;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->cacheOnDisk:Z

    return p0
.end method

.method static synthetic access$2800(Lio/rong/imageloader/core/DisplayImageOptions;)Lio/rong/imageloader/core/assist/ImageScaleType;
    .locals 0

    .line 67
    iget-object p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageScaleType:Lio/rong/imageloader/core/assist/ImageScaleType;

    return-object p0
.end method

.method static synthetic access$2900(Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/graphics/BitmapFactory$Options;
    .locals 0

    .line 67
    iget-object p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->decodingOptions:Landroid/graphics/BitmapFactory$Options;

    return-object p0
.end method

.method static synthetic access$3000(Lio/rong/imageloader/core/DisplayImageOptions;)I
    .locals 0

    .line 67
    iget p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->delayBeforeLoading:I

    return p0
.end method

.method static synthetic access$3100(Lio/rong/imageloader/core/DisplayImageOptions;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->considerExifParams:Z

    return p0
.end method

.method static synthetic access$3200(Lio/rong/imageloader/core/DisplayImageOptions;)Ljava/lang/Object;
    .locals 0

    .line 67
    iget-object p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->extraForDownloader:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$3300(Lio/rong/imageloader/core/DisplayImageOptions;)Lio/rong/imageloader/core/process/BitmapProcessor;
    .locals 0

    .line 67
    iget-object p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->preProcessor:Lio/rong/imageloader/core/process/BitmapProcessor;

    return-object p0
.end method

.method static synthetic access$3400(Lio/rong/imageloader/core/DisplayImageOptions;)Lio/rong/imageloader/core/process/BitmapProcessor;
    .locals 0

    .line 67
    iget-object p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->postProcessor:Lio/rong/imageloader/core/process/BitmapProcessor;

    return-object p0
.end method

.method static synthetic access$3500(Lio/rong/imageloader/core/DisplayImageOptions;)Lio/rong/imageloader/core/display/BitmapDisplayer;
    .locals 0

    .line 67
    iget-object p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->displayer:Lio/rong/imageloader/core/display/BitmapDisplayer;

    return-object p0
.end method

.method static synthetic access$3600(Lio/rong/imageloader/core/DisplayImageOptions;)Landroid/os/Handler;
    .locals 0

    .line 67
    iget-object p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$3700(Lio/rong/imageloader/core/DisplayImageOptions;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->isSyncLoading:Z

    return p0
.end method

.method public static createSimple()Lio/rong/imageloader/core/DisplayImageOptions;
    .locals 1

    .line 519
    new-instance v0, Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    invoke-direct {v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;-><init>()V

    invoke-virtual {v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->build()Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    .line 121
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 122
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    if-lez v0, :cond_2

    if-gtz v1, :cond_0

    goto :goto_1

    .line 126
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    :cond_1
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 127
    :goto_0
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 128
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v4, 0x0

    .line 129
    invoke-virtual {p1, v4, v4, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 130
    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object v2

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getDecodingOptions()Landroid/graphics/BitmapFactory$Options;
    .locals 1

    .line 179
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->decodingOptions:Landroid/graphics/BitmapFactory$Options;

    return-object v0
.end method

.method public getDelayBeforeLoading()I
    .locals 1

    .line 183
    iget v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->delayBeforeLoading:I

    return v0
.end method

.method public getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;
    .locals 1

    .line 203
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->displayer:Lio/rong/imageloader/core/display/BitmapDisplayer;

    return-object v0
.end method

.method public getExtraForDownloader()Ljava/lang/Object;
    .locals 1

    .line 191
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->extraForDownloader:Ljava/lang/Object;

    return-object v0
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 1

    .line 207
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public getImageForEmptyUri(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 155
    iget v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResForEmptyUri:I

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageForEmptyUri:Landroid/graphics/drawable/Drawable;

    :goto_0
    return-object p1
.end method

.method public getImageOnFail(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 159
    iget v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResOnFail:I

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageOnFail:Landroid/graphics/drawable/Drawable;

    :goto_0
    return-object p1
.end method

.method public getImageOnLoading(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 151
    iget v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResOnLoading:I

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageOnLoading:Landroid/graphics/drawable/Drawable;

    :goto_0
    return-object p1
.end method

.method public getImageScaleType()Lio/rong/imageloader/core/assist/ImageScaleType;
    .locals 1

    .line 175
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageScaleType:Lio/rong/imageloader/core/assist/ImageScaleType;

    return-object v0
.end method

.method public getPostProcessor()Lio/rong/imageloader/core/process/BitmapProcessor;
    .locals 1

    .line 199
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->postProcessor:Lio/rong/imageloader/core/process/BitmapProcessor;

    return-object v0
.end method

.method public getPreProcessor()Lio/rong/imageloader/core/process/BitmapProcessor;
    .locals 1

    .line 195
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->preProcessor:Lio/rong/imageloader/core/process/BitmapProcessor;

    return-object v0
.end method

.method public isCacheInMemory()Z
    .locals 1

    .line 167
    iget-boolean v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->cacheInMemory:Z

    return v0
.end method

.method public isCacheOnDisk()Z
    .locals 1

    .line 171
    iget-boolean v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->cacheOnDisk:Z

    return v0
.end method

.method public isConsiderExifParams()Z
    .locals 1

    .line 187
    iget-boolean v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->considerExifParams:Z

    return v0
.end method

.method public isResetViewBeforeLoading()Z
    .locals 1

    .line 163
    iget-boolean v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->resetViewBeforeLoading:Z

    return v0
.end method

.method isSyncLoading()Z
    .locals 1

    .line 211
    iget-boolean v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->isSyncLoading:Z

    return v0
.end method

.method public shouldDelayBeforeLoading()Z
    .locals 1

    .line 147
    iget v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->delayBeforeLoading:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public shouldPostProcess()Z
    .locals 1

    .line 143
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->postProcessor:Lio/rong/imageloader/core/process/BitmapProcessor;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public shouldPreProcess()Z
    .locals 1

    .line 139
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->preProcessor:Lio/rong/imageloader/core/process/BitmapProcessor;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public shouldShowImageForEmptyUri()Z
    .locals 1

    .line 116
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageForEmptyUri:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_1

    iget v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResForEmptyUri:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public shouldShowImageOnFail()Z
    .locals 1

    .line 135
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageOnFail:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_1

    iget v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResOnFail:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public shouldShowImageOnLoading()Z
    .locals 1

    .line 112
    iget-object v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageOnLoading:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_1

    iget v0, p0, Lio/rong/imageloader/core/DisplayImageOptions;->imageResOnLoading:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
