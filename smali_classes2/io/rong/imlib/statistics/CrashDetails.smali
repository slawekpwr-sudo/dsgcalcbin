.class Lio/rong/imlib/statistics/CrashDetails;
.super Ljava/lang/Object;
.source "CrashDetails.java"


# static fields
.field private static customSegments:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static inBackground:Z

.field private static logs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static startTime:I

.field private static totalMemory:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/rong/imlib/statistics/CrashDetails;->logs:Ljava/util/ArrayList;

    .line 59
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->currentTimestamp()I

    move-result v0

    sput v0, Lio/rong/imlib/statistics/CrashDetails;->startTime:I

    const/4 v0, 0x0

    .line 60
    sput-object v0, Lio/rong/imlib/statistics/CrashDetails;->customSegments:Ljava/util/Map;

    const/4 v0, 0x1

    .line 61
    sput-boolean v0, Lio/rong/imlib/statistics/CrashDetails;->inBackground:Z

    const-wide/16 v0, 0x0

    .line 62
    sput-wide v0, Lio/rong/imlib/statistics/CrashDetails;->totalMemory:J

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static addLog(Ljava/lang/String;)V
    .locals 1

    .line 114
    sget-object v0, Lio/rong/imlib/statistics/CrashDetails;->logs:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static varargs fillJSONIfValuesNotEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)V
    .locals 4

    .line 397
    :try_start_0
    array-length v0, p1

    if-lez v0, :cond_1

    array-length v0, p1

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 398
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 399
    aget-object v1, p1, v0

    add-int/lit8 v2, v0, 0x1

    .line 400
    aget-object v2, p1, v2

    if-eqz v2, :cond_0

    .line 401
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 402
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :catch_0
    :cond_1
    return-void
.end method

.method static getBatteryLevel(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    .line 245
    :try_start_0
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    const-string v1, "level"

    const/4 v2, -0x1

    .line 246
    invoke-virtual {p0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "scale"

    .line 247
    invoke-virtual {p0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    if-le v1, v2, :cond_0

    if-lez p0, :cond_0

    int-to-float v1, v1

    int-to-float p0, p0

    div-float/2addr v1, p0

    const/high16 p0, 0x42c80000    # 100.0f

    mul-float v1, v1, p0

    .line 251
    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    nop

    .line 255
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object p0

    invoke-virtual {p0}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "Statistics"

    const-string v1, "Can\'t get batter level"

    .line 256
    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-object v0
.end method

.method static getCpu()Ljava/lang/String;
    .locals 2

    .line 162
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    .line 163
    sget-object v0, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    return-object v0

    .line 165
    :cond_0
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method static getCrashData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/String;
    .locals 4

    .line 346
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/16 v1, 0x2c

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "_error"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    const/4 p1, 0x2

    const-string v2, "_nonfatal"

    aput-object v2, v1, p1

    .line 350
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, v1, p2

    const/4 p1, 0x4

    const-string p2, "_logs"

    aput-object p2, v1, p1

    .line 351
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->getLogs()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    const/4 p1, 0x6

    const-string p2, "_device"

    aput-object p2, v1, p1

    .line 352
    invoke-static {}, Lio/rong/imlib/statistics/DeviceInfo;->getDevice()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x7

    aput-object p1, v1, p2

    const/16 p1, 0x8

    const-string p2, "_os"

    aput-object p2, v1, p1

    .line 353
    invoke-static {}, Lio/rong/imlib/statistics/DeviceInfo;->getOS()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x9

    aput-object p1, v1, p2

    const/16 p1, 0xa

    const-string p2, "_os_version"

    aput-object p2, v1, p1

    .line 354
    invoke-static {}, Lio/rong/imlib/statistics/DeviceInfo;->getOSVersion()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0xb

    aput-object p1, v1, p2

    const/16 p1, 0xc

    const-string p2, "_resolution"

    aput-object p2, v1, p1

    .line 355
    invoke-static {p0}, Lio/rong/imlib/statistics/DeviceInfo;->getResolution(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0xd

    aput-object p1, v1, p2

    const/16 p1, 0xe

    const-string p2, "_app_version"

    aput-object p2, v1, p1

    .line 356
    invoke-static {p0}, Lio/rong/imlib/statistics/DeviceInfo;->getAppVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0xf

    aput-object p1, v1, p2

    const/16 p1, 0x10

    const-string p2, "_manufacture"

    aput-object p2, v1, p1

    .line 357
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->getManufacturer()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x11

    aput-object p1, v1, p2

    const/16 p1, 0x12

    const-string p2, "_cpu"

    aput-object p2, v1, p1

    .line 358
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->getCpu()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x13

    aput-object p1, v1, p2

    const/16 p1, 0x14

    const-string p2, "_opengl"

    aput-object p2, v1, p1

    .line 359
    invoke-static {p0}, Lio/rong/imlib/statistics/CrashDetails;->getOpenGL(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x15

    aput-object p1, v1, p2

    const/16 p1, 0x16

    const-string p2, "_ram_current"

    aput-object p2, v1, p1

    .line 360
    invoke-static {p0}, Lio/rong/imlib/statistics/CrashDetails;->getRamCurrent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x17

    aput-object p1, v1, p2

    const/16 p1, 0x18

    const-string p2, "_ram_total"

    aput-object p2, v1, p1

    .line 361
    invoke-static {p0}, Lio/rong/imlib/statistics/CrashDetails;->getRamTotal(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x19

    aput-object p1, v1, p2

    const/16 p1, 0x1a

    const-string p2, "_disk_current"

    aput-object p2, v1, p1

    .line 362
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->getDiskCurrent()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x1b

    aput-object p1, v1, p2

    const/16 p1, 0x1c

    const-string p2, "_disk_total"

    aput-object p2, v1, p1

    .line 363
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->getDiskTotal()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x1d

    aput-object p1, v1, p2

    const/16 p1, 0x1e

    const-string p2, "_bat"

    aput-object p2, v1, p1

    .line 364
    invoke-static {p0}, Lio/rong/imlib/statistics/CrashDetails;->getBatteryLevel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x1f

    aput-object p1, v1, p2

    const/16 p1, 0x20

    const-string p2, "_run"

    aput-object p2, v1, p1

    .line 365
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->getRunningTime()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x21

    aput-object p1, v1, p2

    const/16 p1, 0x22

    const-string p2, "_orientation"

    aput-object p2, v1, p1

    .line 366
    invoke-static {p0}, Lio/rong/imlib/statistics/CrashDetails;->getOrientation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x23

    aput-object p1, v1, p2

    const/16 p1, 0x24

    const-string p2, "_root"

    aput-object p2, v1, p1

    .line 367
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->isRooted()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x25

    aput-object p1, v1, p2

    const/16 p1, 0x26

    const-string p2, "_online"

    aput-object p2, v1, p1

    .line 368
    invoke-static {p0}, Lio/rong/imlib/statistics/CrashDetails;->isOnline(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x27

    aput-object p1, v1, p2

    const/16 p1, 0x28

    const-string p2, "_muted"

    aput-object p2, v1, p1

    .line 369
    invoke-static {p0}, Lio/rong/imlib/statistics/CrashDetails;->isMuted(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x29

    aput-object p0, v1, p1

    const/16 p0, 0x2a

    const-string p1, "_background"

    aput-object p1, v1, p0

    .line 370
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->isInBackground()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2b

    aput-object p0, v1, p1

    .line 348
    invoke-static {v0, v1}, Lio/rong/imlib/statistics/CrashDetails;->fillJSONIfValuesNotEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)V

    :try_start_0
    const-string p0, "_custom"

    .line 374
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->getCustomSegments()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 378
    :catch_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    :try_start_1
    const-string p1, "UTF-8"

    .line 381
    invoke-static {p0, p1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-object p0
.end method

.method static getCustomSegments()Lorg/json/JSONObject;
    .locals 2

    .line 144
    sget-object v0, Lio/rong/imlib/statistics/CrashDetails;->customSegments:Ljava/util/Map;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 145
    new-instance v0, Lorg/json/JSONObject;

    sget-object v1, Lio/rong/imlib/statistics/CrashDetails;->customSegments:Ljava/util/Map;

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method static getDiskCurrent()Ljava/lang/String;
    .locals 9

    .line 210
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-wide/32 v1, 0x100000

    const/16 v3, 0x12

    if-ge v0, v3, :cond_0

    .line 211
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 212
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockCount()I

    move-result v3

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result v4

    mul-int v3, v3, v4

    int-to-long v3, v3

    .line 213
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v5

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0

    mul-int v5, v5, v0

    int-to-long v5, v5

    sub-long/2addr v3, v5

    .line 214
    div-long/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 217
    :cond_0
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 218
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockCountLong()J

    move-result-wide v3

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v5

    mul-long v3, v3, v5

    .line 219
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocksLong()J

    move-result-wide v5

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v7

    mul-long v5, v5, v7

    sub-long/2addr v3, v5

    .line 220
    div-long/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static getDiskTotal()Ljava/lang/String;
    .locals 7

    .line 228
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-wide/32 v1, 0x100000

    const/16 v3, 0x12

    if-ge v0, v3, :cond_0

    .line 229
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 230
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockCount()I

    move-result v3

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0

    mul-int v3, v3, v0

    int-to-long v3, v3

    .line 231
    div-long/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 234
    :cond_0
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 235
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockCountLong()J

    move-result-wide v3

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v5

    mul-long v3, v3, v5

    .line 236
    div-long/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static getLogs()Ljava/lang/String;
    .locals 4

    .line 123
    sget-object v0, Lio/rong/imlib/statistics/CrashDetails;->logs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v1, ""

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 125
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 127
    :cond_0
    sget-object v0, Lio/rong/imlib/statistics/CrashDetails;->logs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-object v1
.end method

.method static getManufacturer()Ljava/lang/String;
    .locals 1

    .line 155
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    return-object v0
.end method

.method static getOpenGL(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    .line 172
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 173
    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->getSystemAvailableFeatures()[Landroid/content/pm/FeatureInfo;

    move-result-object p0

    const-string v0, "1"

    if-eqz p0, :cond_2

    .line 174
    array-length v1, p0

    if-lez v1, :cond_2

    .line 175
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 177
    iget-object v4, v3, Landroid/content/pm/FeatureInfo;->name:Ljava/lang/String;

    if-nez v4, :cond_1

    .line 178
    iget p0, v3, Landroid/content/pm/FeatureInfo;->reqGlEsVersion:I

    if-eqz p0, :cond_0

    .line 179
    iget p0, v3, Landroid/content/pm/FeatureInfo;->reqGlEsVersion:I

    const/high16 v0, -0x10000

    and-int/2addr p0, v0

    shr-int/lit8 p0, p0, 0x10

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method static getOrientation(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 274
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string p0, "Square"

    return-object p0

    :cond_1
    const-string p0, "Landscape"

    return-object p0

    :cond_2
    const-string p0, "Portrait"

    return-object p0

    :cond_3
    const-string p0, "Unknown"

    return-object p0
.end method

.method static getRamCurrent(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    .line 193
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    const-string v1, "activity"

    .line 194
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 195
    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 196
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->getTotalRAM()J

    move-result-wide v1

    iget-wide v3, v0, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/32 v5, 0x100000

    div-long/2addr v3, v5

    sub-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static getRamTotal(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 203
    invoke-static {}, Lio/rong/imlib/statistics/CrashDetails;->getTotalRAM()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static getRunningTime()Ljava/lang/String;
    .locals 2

    .line 267
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->currentTimestamp()I

    move-result v0

    sget v1, Lio/rong/imlib/statistics/CrashDetails;->startTime:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getTotalRAM()J
    .locals 5

    .line 65
    sget-wide v0, Lio/rong/imlib/statistics/CrashDetails;->totalMemory:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 69
    :try_start_0
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "/proc/meminfo"

    const-string v2, "r"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->readLine()Ljava/lang/String;

    move-result-object v1

    const-string v2, "(\\d+)"

    .line 73
    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 74
    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    const-string v2, ""

    .line 76
    :goto_0
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v2, 0x1

    .line 77
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 81
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x400

    div-long/2addr v0, v2

    sput-wide v0, Lio/rong/imlib/statistics/CrashDetails;->totalMemory:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 83
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 86
    :cond_1
    :goto_1
    sget-wide v0, Lio/rong/imlib/statistics/CrashDetails;->totalMemory:J

    return-wide v0
.end method

.method static inBackground()V
    .locals 1

    const/4 v0, 0x1

    .line 100
    sput-boolean v0, Lio/rong/imlib/statistics/CrashDetails;->inBackground:Z

    return-void
.end method

.method static inForeground()V
    .locals 1

    const/4 v0, 0x0

    .line 93
    sput-boolean v0, Lio/rong/imlib/statistics/CrashDetails;->inBackground:Z

    return-void
.end method

.method static isInBackground()Ljava/lang/String;
    .locals 1

    .line 107
    sget-boolean v0, Lio/rong/imlib/statistics/CrashDetails;->inBackground:Z

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static isMuted(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "audio"

    .line 329
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 330
    invoke-virtual {p0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result p0

    const-string v0, "true"

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_0

    const-string p0, "false"

    return-object p0

    :cond_0
    return-object v0
.end method

.method static isOnline(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    :try_start_0
    const-string v0, "connectivity"

    .line 308
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-eqz p0, :cond_0

    .line 309
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 310
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 311
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "true"

    return-object p0

    :cond_0
    const-string p0, "false"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 318
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Statistics"

    const-string v1, "Got exception determining connectivity"

    .line 319
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static isRooted()Ljava/lang/String;
    .locals 8

    const-string v0, "/sbin/su"

    const-string v1, "/system/bin/su"

    const-string v2, "/system/xbin/su"

    const-string v3, "/data/local/xbin/su"

    const-string v4, "/data/local/bin/su"

    const-string v5, "/system/sd/xbin/su"

    const-string v6, "/system/bin/failsafe/su"

    const-string v7, "/data/local/su"

    .line 294
    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    .line 297
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 298
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v0, "true"

    return-object v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-string v0, "false"

    return-object v0
.end method

.method static setCustomSegments(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 136
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lio/rong/imlib/statistics/CrashDetails;->customSegments:Ljava/util/Map;

    .line 137
    sget-object v0, Lio/rong/imlib/statistics/CrashDetails;->customSegments:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method
