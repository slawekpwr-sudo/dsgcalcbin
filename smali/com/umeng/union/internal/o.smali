.class public Lcom/umeng/union/internal/o;
.super Lcom/umeng/union/internal/m;
.source "UMAdLoaderImpl.java"


# static fields
.field private static final a:Ljava/lang/String; = "Load"

.field private static final b:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private final c:Lcom/umeng/union/api/UMUnionApi$AdType;

.field private volatile d:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/umeng/union/internal/o;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>(Lcom/umeng/union/api/UMUnionApi$AdType;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/internal/m;-><init>()V

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Lcom/umeng/union/internal/o;->d:Z

    .line 78
    iput-object p1, p0, Lcom/umeng/union/internal/o;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 62
    :try_start_0
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 63
    new-instance v1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 64
    invoke-static {}, Lcom/umeng/umzid/ZIDManager;->getInstance()Lcom/umeng/umzid/ZIDManager;

    move-result-object v2

    new-instance v3, Lcom/umeng/union/internal/o$a;

    invoke-direct {v3, p0, v1, v0}, Lcom/umeng/union/internal/o$a;-><init>(Lcom/umeng/union/internal/o;Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v2, p1, p2, v3}, Lcom/umeng/umzid/ZIDManager;->init(Landroid/content/Context;Ljava/lang/String;Lcom/umeng/umzid/IZIDCompletionCallback;)V

    const-wide/16 p1, 0x5

    .line 82
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p1, p2, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 83
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Lcom/umeng/union/api/UMUnionApi$AdType;)Lorg/json/JSONObject;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 84
    iget-boolean v2, v1, Lcom/umeng/union/internal/o;->d:Z

    const/4 v3, 0x0

    const-string v4, "Load"

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_0

    new-array v0, v5, [Ljava/lang/Object;

    const-string v2, "ad load too frequency"

    aput-object v2, v0, v6

    .line 85
    invoke-static {v4, v0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    .line 88
    :cond_0
    iput-boolean v5, v1, Lcom/umeng/union/internal/o;->d:Z

    .line 90
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v2

    .line 91
    invoke-static {v2}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 92
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    new-array v0, v5, [Ljava/lang/Object;

    const-string v2, "appkey empty! please call UMConfigure.init(...)"

    aput-object v2, v0, v6

    .line 93
    invoke-static {v4, v0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 236
    iput-boolean v6, v1, Lcom/umeng/union/internal/o;->d:Z

    return-object v3

    .line 237
    :cond_1
    :try_start_1
    invoke-static {v2}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    .line 238
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 239
    invoke-direct {v1, v2, v7}, Lcom/umeng/union/internal/o;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 241
    :cond_2
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v10, "v"

    const-string v11, "3.0"

    .line 243
    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const-string v10, "ts"

    .line 245
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v9, v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 247
    invoke-static {v2}, Lcom/umeng/commonsdk/utils/UMUtils;->getNetworkAccessMode(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v10

    .line 248
    aget-object v11, v10, v6

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_3

    const-string v11, "Unknown"

    .line 249
    aput-object v11, v10, v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_3
    const-string v11, "access"

    .line 254
    :try_start_3
    aget-object v10, v10, v6

    invoke-virtual {v9, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const-string v10, "model"

    .line 256
    :try_start_4
    sget-object v11, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    const-string v10, "brand"

    .line 257
    :try_start_5
    sget-object v11, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const-string v10, "osv"

    .line 258
    :try_start_6
    sget-object v11, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "os"

    const-string v11, "android"

    .line 259
    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 260
    invoke-static {v2}, Lcom/umeng/union/internal/x0;->a(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v10
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    const-string/jumbo v11, "w"

    .line 263
    :try_start_7
    iget v12, v10, Landroid/graphics/Point;->x:I

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    const-string v11, "h"

    .line 264
    :try_start_8
    iget v10, v10, Landroid/graphics/Point;->y:I

    invoke-virtual {v9, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    const-string v10, "app_ver"

    .line 267
    :try_start_9
    invoke-static {v2}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    const-string v10, "pkg_name"

    .line 268
    :try_start_a
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "app_key"

    .line 269
    invoke-virtual {v9, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "sdk_ver"

    const-string v11, "1.2.1"

    .line 270
    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    const-string/jumbo v10, "ua"

    .line 272
    :try_start_b
    invoke-direct {v1, v2}, Lcom/umeng/union/internal/o;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    const-string v10, "slot_type"

    .line 273
    :try_start_c
    invoke-static/range {p1 .. p1}, Lcom/umeng/union/internal/e;->c(Lcom/umeng/union/api/UMUnionApi$AdType;)I

    move-result v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    const-string v10, "req_type"

    .line 274
    :try_start_d
    invoke-static/range {p1 .. p1}, Lcom/umeng/union/internal/e;->a(Lcom/umeng/union/api/UMUnionApi$AdType;)I

    move-result v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 275
    invoke-static/range {p1 .. p1}, Lcom/umeng/union/internal/e;->b(Lcom/umeng/union/api/UMUnionApi$AdType;)I

    move-result v10

    const/4 v11, -0x1

    if-eq v10, v11, :cond_4

    const-string v12, "style"

    .line 277
    invoke-virtual {v9, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :cond_4
    const-string v10, "render"

    .line 279
    :try_start_e
    invoke-static/range {p1 .. p1}, Lcom/umeng/union/internal/e;->d(Lcom/umeng/union/api/UMUnionApi$AdType;)Z

    move-result v12

    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 281
    sget-object v10, Lcom/umeng/union/api/UMUnionApi$AdType;->UNDEFINE:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-eq v0, v10, :cond_5

    sget-object v10, Lcom/umeng/union/api/UMUnionApi$AdType;->NOTIFICATION:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-ne v0, v10, :cond_8

    .line 282
    :cond_5
    invoke-static {}, Lcom/umeng/union/internal/w0;->a()Ljava/lang/String;

    move-result-object v10

    const-string v12, "true"

    .line 284
    invoke-virtual {v12, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    const/4 v10, 0x1

    goto :goto_0

    :cond_6
    const-string v12, "false"

    .line 286
    invoke-virtual {v12, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7

    const/4 v10, 0x0

    goto :goto_0

    :cond_7
    const/4 v10, -0x1

    :goto_0
    const-string v12, "ns"

    .line 291
    invoke-virtual {v9, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    :cond_8
    const-string/jumbo v10, "ui_ver"

    .line 294
    :try_start_f
    invoke-static {}, Lcom/umeng/union/internal/g;->a()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 295
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v10

    .line 296
    invoke-virtual {v10}, Lcom/umeng/union/internal/r0;->i()Z

    move-result v12
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    const-string v13, ""

    if-eqz v12, :cond_a

    .line 297
    :try_start_10
    invoke-virtual {v10}, Lcom/umeng/union/internal/r0;->a()I

    move-result v12

    if-lez v12, :cond_a

    .line 298
    sget-object v14, Lcom/umeng/union/internal/o;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v14}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v15

    rem-int/2addr v15, v12

    if-nez v15, :cond_a

    .line 299
    invoke-virtual {v14, v5}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 300
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    .line 304
    :try_start_11
    invoke-static {v2}, Lcom/umeng/umzid/Spy;->getTag(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    :goto_1
    if-nez v3, :cond_9

    move-object v3, v13

    :cond_9
    const/4 v12, 0x2

    :try_start_12
    new-array v12, v12, [Ljava/lang/Object;

    const-string v16, "get tag consume:"

    aput-object v16, v12, v6

    .line 312
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    sub-long v16, v16, v14

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    aput-object v14, v12, v5

    invoke-static {v4, v12}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v4, "at"

    .line 314
    invoke-virtual {v9, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 317
    :cond_a
    invoke-virtual {v10}, Lcom/umeng/union/internal/r0;->h()Ljava/lang/String;

    move-result-object v3

    .line 318
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_2

    const-string v5, "et"

    if-nez v4, :cond_b

    .line 319
    :try_start_13
    invoke-virtual {v9, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_2

    :cond_b
    const-string/jumbo v4, "umid"

    .line 322
    :try_start_14
    invoke-virtual {v1, v2}, Lcom/umeng/union/internal/o;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_2

    const-string v4, "oaid"

    .line 324
    :try_start_15
    invoke-static {v2}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getOaid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_1

    const-string v4, "idfa"

    .line 326
    :try_start_16
    invoke-static {v2}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getIdfa(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_1

    :catchall_1
    const-string v4, "u2"

    .line 329
    :try_start_17
    invoke-static {v2}, Lcom/umeng/union/internal/g;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_2

    const-string v4, "android_id"

    .line 330
    :try_start_18
    invoke-static {v2}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-nez v8, :cond_c

    move-object v8, v13

    :cond_c
    const-string/jumbo v2, "zid"

    .line 334
    invoke-virtual {v9, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 344
    sget-object v2, Lcom/umeng/union/UMUnionConstants;->AD_REQUEST_ENDPOINT:Ljava/lang/String;

    invoke-static {v9, v2, v7}, Lcom/umeng/union/internal/k;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "code"

    .line 348
    invoke-virtual {v2, v4, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-nez v4, :cond_e

    .line 350
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 352
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v7, 0x800

    if-gt v5, v7, :cond_d

    .line 353
    invoke-static {v4, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 354
    invoke-virtual {v10, v4}, Lcom/umeng/union/internal/r0;->b(Ljava/lang/String;)V

    goto :goto_2

    .line 357
    :cond_d
    invoke-virtual {v10, v13}, Lcom/umeng/union/internal/r0;->b(Ljava/lang/String;)V

    .line 360
    :cond_e
    :goto_2
    sget-object v3, Lcom/umeng/union/api/UMUnionApi$AdType;->UNDEFINE:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-ne v0, v3, :cond_10

    const-string v0, "cfg_interval"

    .line 361
    invoke-virtual {v2, v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v11, :cond_f

    int-to-long v3, v0

    .line 363
    invoke-virtual {v10, v3, v4}, Lcom/umeng/union/internal/r0;->b(J)V

    :cond_f
    const-string v0, "cfg_start"

    .line 365
    invoke-virtual {v2, v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v11, :cond_10

    int-to-long v3, v0

    .line 367
    invoke-virtual {v10, v3, v4}, Lcom/umeng/union/internal/r0;->a(J)V

    :cond_10
    const-string v0, "as"

    .line 370
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const-string v3, "an"

    .line 371
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    .line 372
    invoke-virtual {v10, v0, v3}, Lcom/umeng/union/internal/r0;->a(II)V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_2

    .line 377
    iput-boolean v6, v1, Lcom/umeng/union/internal/o;->d:Z

    return-object v2

    :catchall_2
    move-exception v0

    .line 378
    :try_start_19
    new-instance v2, Ljava/lang/Exception;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_3

    :catchall_3
    move-exception v0

    .line 380
    iput-boolean v6, v1, Lcom/umeng/union/internal/o;->d:Z

    .line 381
    throw v0
.end method

.method private b(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    .line 1
    invoke-static {p1}, Lcom/umeng/union/internal/w0;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-static {}, Lcom/umeng/union/internal/w0;->b()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x0

    .line 6
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {p1}, Lcom/umeng/union/UMUnionProvider;->c(Landroid/content/Context;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 7
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string/jumbo v1, "ua"

    .line 8
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 9
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-eqz p1, :cond_2

    .line 12
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :cond_2
    :goto_0
    if-nez v0, :cond_3

    const-string v0, ""

    :cond_3
    return-object v0
.end method


# virtual methods
.method public a()Lcom/umeng/union/internal/p;
    .locals 11

    const-string v0, ""

    const-string v1, "Load"

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 1
    :try_start_0
    iget-object v6, p0, Lcom/umeng/union/internal/o;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-direct {p0, v6}, Lcom/umeng/union/internal/o;->a(Lcom/umeng/union/api/UMUnionApi$AdType;)Lorg/json/JSONObject;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v6, :cond_0

    .line 7
    :try_start_1
    new-instance v0, Lcom/umeng/union/internal/p;

    iget-object v6, p0, Lcom/umeng/union/internal/o;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    const-string v7, "request ad failure."

    invoke-direct {v0, v6, v7}, Lcom/umeng/union/internal/p;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V

    return-object v0

    :cond_0
    const-string v7, "code"

    const/4 v8, -0x1

    .line 9
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    const/4 v8, 0x4

    if-eqz v7, :cond_1

    const-string v9, "msg"

    .line 11
    invoke-virtual {v6, v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "sid"

    .line 12
    invoke-virtual {v6, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x6

    new-array v6, v6, [Ljava/lang/Object;

    const-string v10, "sid:"

    aput-object v10, v6, v4

    aput-object v0, v6, v5

    const-string v0, " code:"

    aput-object v0, v6, v2

    const/4 v0, 0x3

    .line 13
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v6, v0

    const-string v0, " msg:"

    aput-object v0, v6, v8

    const/4 v0, 0x5

    aput-object v9, v6, v0

    invoke-static {v1, v6}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 14
    new-instance v0, Lcom/umeng/union/internal/p;

    iget-object v6, p0, Lcom/umeng/union/internal/o;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "no ad, code:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v6, v7}, Lcom/umeng/union/internal/p;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V

    return-object v0

    :cond_1
    const-string v0, "after_clk"

    .line 16
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-lt v0, v5, :cond_5

    if-le v0, v8, :cond_2

    goto :goto_0

    .line 21
    :cond_2
    new-instance v0, Lcom/umeng/union/internal/p;

    invoke-direct {v0, v6}, Lcom/umeng/union/internal/p;-><init>(Lorg/json/JSONObject;)V

    .line 22
    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v6

    if-nez v6, :cond_3

    new-array v0, v5, [Ljava/lang/Object;

    const-string v6, "ad type = null. error"

    aput-object v6, v0, v4

    .line 24
    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    .line 26
    :cond_3
    iget-object v7, p0, Lcom/umeng/union/internal/o;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    sget-object v8, Lcom/umeng/union/api/UMUnionApi$AdType;->UNDEFINE:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-eq v7, v8, :cond_4

    if-eq v7, v6, :cond_4

    new-array v0, v5, [Ljava/lang/Object;

    .line 28
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ad type not match req:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/umeng/union/internal/o;->c:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " resp:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v4

    invoke-static {v1, v0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :cond_4
    return-object v0

    :cond_5
    :goto_0
    new-array v6, v2, [Ljava/lang/Object;

    const-string v7, "after_clk error:"

    aput-object v7, v6, v4

    .line 29
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v6, v5

    invoke-static {v1, v6}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :catchall_0
    move-exception v0

    new-array v6, v2, [Ljava/lang/Object;

    const-string v7, "load fail:"

    aput-object v7, v6, v4

    .line 30
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v5

    invoke-static {v1, v6}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v3

    :catchall_1
    move-exception v0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v6, "load ad "

    aput-object v6, v2, v4

    .line 61
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v5

    invoke-static {v1, v2}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3
.end method

.method public a(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 382
    invoke-static {p1}, Lcom/umeng/commonsdk/utils/UMUtils;->getUMId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    return-object p1
.end method
