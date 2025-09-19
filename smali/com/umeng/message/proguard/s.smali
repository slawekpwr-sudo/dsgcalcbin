.class public Lcom/umeng/message/proguard/s;
.super Lcom/umeng/message/UTrack;
.source "UPushTrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/proguard/s$a;
    }
.end annotation


# static fields
.field public static volatile a:Z = false

.field public static b:Z = false

.field private static final c:Ljava/lang/String; = "UTrack"

.field private static e:Z = false


# instance fields
.field private final d:Lcom/umeng/message/common/inter/IUTrack;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Lcom/umeng/message/UTrack;-><init>()V

    .line 44
    new-instance v0, Lcom/umeng/message/common/impl/JUTrack;

    invoke-direct {v0}, Lcom/umeng/message/common/impl/JUTrack;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/proguard/s;->d:Lcom/umeng/message/common/inter/IUTrack;

    return-void
.end method

.method synthetic constructor <init>(Lcom/umeng/message/proguard/s$1;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;-><init>()V

    return-void
.end method

.method public static a()Lcom/umeng/message/proguard/s;
    .locals 1

    .line 48
    invoke-static {}, Lcom/umeng/message/proguard/s$a;->a()Lcom/umeng/message/proguard/s;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/umeng/message/proguard/s;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Lcom/umeng/message/proguard/s;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_0
    const-string v3, "UTF-8"

    .line 493
    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 494
    invoke-virtual {p2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 495
    array-length p1, p1

    const/16 v3, 0x80

    if-gt p1, v3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 496
    :goto_0
    array-length p2, p2

    const/16 v3, 0x40

    if-gt p2, v3, :cond_1

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    if-eqz p3, :cond_3

    const-string p1, "interval"

    const-wide/16 v3, 0x0

    .line 504
    invoke-virtual {p3, p1, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    const-string v5, "last_requestTime"

    .line 505
    invoke-virtual {p3, v5, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 506
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    cmp-long p3, p1, v3

    if-eqz p3, :cond_3

    sub-long/2addr v7, v5

    const-wide/16 v3, 0x3e8

    .line 507
    div-long/2addr v7, v3

    cmp-long p3, v7, p1

    if-gez p3, :cond_3

    const-string p1, "interval\u9650\u5236"

    move-object v0, p1

    goto :goto_2

    :cond_2
    const-string p1, "alias\u957f\u5ea6\u4e0d\u57280~128\u4e4b\u95f4\u6216aliasType\u957f\u5ea6\u4e0d\u57280~64\u4e4b\u95f4"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    new-array p2, v2, [Ljava/lang/Object;

    .line 513
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkAlias: "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v1

    const-string p1, "UTrack"

    invoke-static {p1, p2}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    :goto_2
    return-object v0
.end method

.method static synthetic a(Lcom/umeng/message/proguard/s;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;->c()V

    return-void
.end method

.method private declared-synchronized a(Ljava/lang/String;IJLjava/lang/String;)V
    .locals 2

    monitor-enter p0

    if-nez p5, :cond_0

    :try_start_0
    const-string p5, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    .line 173
    :cond_0
    :goto_0
    :try_start_1
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;->g()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "msg_id"

    .line 174
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "action_type"

    .line 175
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "ts"

    .line 176
    invoke-virtual {v0, v1, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p3, "pa"

    .line 177
    invoke-virtual {v0, p3, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 178
    iget-object p3, p0, Lcom/umeng/message/proguard/s;->d:Lcom/umeng/message/common/inter/IUTrack;

    invoke-interface {p3, v0, p1, p2}, Lcom/umeng/message/common/inter/IUTrack;->sendMsgLog(Lorg/json/JSONObject;Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    .line 180
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 182
    :goto_1
    monitor-exit p0

    return-void

    :goto_2
    monitor-exit p0

    throw p1
.end method

.method private a(Ljava/lang/String;ILjava/lang/String;)V
    .locals 6

    .line 138
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 141
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    const-string p3, "trackMsgDPlus: msgId empty."

    aput-object p3, p1, p2

    const-string p2, "UTrack"

    .line 142
    invoke-static {p2, p1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 146
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v5, p3

    .line 147
    invoke-direct/range {v0 .. v5}, Lcom/umeng/message/proguard/s;->a(Ljava/lang/String;IJLjava/lang/String;)V

    return-void
.end method

.method public static a(Lorg/json/JSONArray;)V
    .locals 11

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 291
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v2

    .line 292
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 293
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_2

    const/4 v4, 0x0

    .line 294
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 295
    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    const-string v6, "msg_id"

    .line 296
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "action_type"

    .line 297
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const-string v7, "MsgId=? And ActionType=?"

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/String;

    aput-object v6, v8, v0

    .line 300
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ""

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v1

    .line 301
    sget-object v9, Lcom/umeng/message/proguard/ab;->g:Landroid/net/Uri;

    invoke-static {v9}, Landroid/content/ContentProviderOperation;->newDelete(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v9

    invoke-virtual {v9, v7, v8}, Landroid/content/ContentProviderOperation$Builder;->withSelection(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v5, :cond_1

    const-string v5, "MsgId=?"

    new-array v7, v1, [Ljava/lang/String;

    aput-object v6, v7, v0

    .line 306
    sget-object v6, Lcom/umeng/message/proguard/ab;->h:Landroid/net/Uri;

    invoke-static {v6}, Landroid/content/ContentProviderOperation;->newDelete(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    invoke-virtual {v6, v5, v7}, Landroid/content/ContentProviderOperation$Builder;->withSelection(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 310
    :cond_2
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v2, Lcom/umeng/message/proguard/ab;->a:Ljava/lang/String;

    invoke-virtual {p0, v2, v3}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    new-array v1, v1, [Ljava/lang/Object;

    .line 312
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "removeCacheLog:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v0

    const-string p0, "UTrack"

    invoke-static {p0, v1}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method static synthetic a(Z)Z
    .locals 0

    .line 37
    sput-boolean p0, Lcom/umeng/message/proguard/s;->e:Z

    return p0
.end method

.method private b(J)V
    .locals 7

    .line 342
    sget-boolean v0, Lcom/umeng/message/proguard/s;->a:Z

    const-string v1, "UTrack"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    new-array p1, v3, [Ljava/lang/Object;

    const-string p2, "trackAppLaunch sending, has ignored"

    aput-object p2, p1, v2

    .line 343
    invoke-static {v1, p1}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    new-array v0, v3, [Ljava/lang/Object;

    const-string v4, "trackAppLaunch start"

    aput-object v4, v0, v2

    .line 346
    invoke-static {v1, v0}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 347
    sput-boolean v3, Lcom/umeng/message/proguard/s;->a:Z

    .line 348
    new-instance v0, Lcom/umeng/message/proguard/s$4;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/s$4;-><init>(Lcom/umeng/message/proguard/s;)V

    new-array v4, v3, [Ljava/lang/Object;

    .line 358
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v3, v2

    const-string v6, "trackAppLaunch(delay=%d)"

    invoke-static {v5, v6, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v4, v2

    invoke-static {v1, v4}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 359
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v0, p1, p2, v1}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V

    return-void
.end method

.method static synthetic b(Lcom/umeng/message/proguard/s;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;->d()V

    return-void
.end method

.method private b(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 151
    invoke-direct {p0, p1, p2, p3}, Lcom/umeng/message/proguard/s;->a(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 155
    new-instance v0, Lcom/umeng/message/proguard/s$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/umeng/message/proguard/s$1;-><init>(Lcom/umeng/message/proguard/s;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic c(Lcom/umeng/message/proguard/s;)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;->g()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private c()V
    .locals 9

    const/4 v0, 0x0

    .line 201
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 202
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/umeng/message/proguard/ae;->a(Landroid/content/Context;)Lcom/umeng/message/proguard/ae;

    move-result-object v2

    invoke-virtual {v2}, Lcom/umeng/message/proguard/ae;->a()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 203
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_2

    const/4 v3, 0x0

    .line 204
    :goto_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 205
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/umeng/message/proguard/ae$a;

    .line 206
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "ts"

    .line 207
    iget-wide v7, v4, Lcom/umeng/message/proguard/ae$a;->b:J

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v6, "pa"

    .line 208
    iget-object v7, v4, Lcom/umeng/message/proguard/ae$a;->d:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "device_token"

    .line 209
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v7

    invoke-virtual {v7}, Lcom/umeng/message/MessageSharedPrefs;->getDeviceToken()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "msg_id"

    .line 210
    iget-object v7, v4, Lcom/umeng/message/proguard/ae$a;->a:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "action_type"

    .line 211
    iget v4, v4, Lcom/umeng/message/proguard/ae$a;->c:I

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 212
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 215
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 216
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "din"

    .line 217
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getImeiAes(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "p_sdk_v"

    const-string v5, "6.5.0"

    .line 218
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v4, "umid"

    .line 219
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getUmid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "header"

    .line 220
    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 221
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "push"

    .line 222
    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "content"

    .line 223
    invoke-virtual {v2, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 225
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 227
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    const/16 v3, 0x4005

    invoke-static {}, Lcom/umeng/message/proguard/q;->a()Lcom/umeng/commonsdk/framework/UMLogDataProtocol;

    move-result-object v4

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v3, v4, v2}, Lcom/umeng/commonsdk/framework/UMWorkDispatch;->sendEvent(Landroid/content/Context;ILcom/umeng/commonsdk/framework/UMLogDataProtocol;Ljava/lang/Object;)V

    goto :goto_1

    .line 229
    :cond_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "jsonHeader"

    .line 230
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "jsonBody"

    .line 231
    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 232
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 233
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "com.umeng.message.message.sendmessage.action"

    .line 234
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string/jumbo v3, "um_px_path"

    const-string/jumbo v4, "umpx_push_logs"

    .line 235
    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "send_message"

    .line 236
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 237
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    const-class v3, Lcom/umeng/message/UmengMessageCallbackHandlerService;

    invoke-static {v1, v3, v2}, Lcom/umeng/message/service/UMJobIntentService;->enqueueWork(Landroid/content/Context;Ljava/lang/Class;Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    const-string v0, "UTrack"

    .line 241
    invoke-static {v0, v2}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic d(Lcom/umeng/message/proguard/s;)Lcom/umeng/message/common/inter/IUTrack;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/umeng/message/proguard/s;->d:Lcom/umeng/message/common/inter/IUTrack;

    return-object p0
.end method

.method private d()V
    .locals 6

    const/4 v0, 0x0

    .line 247
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/proguard/ae;->a(Landroid/content/Context;)Lcom/umeng/message/proguard/ae;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/message/proguard/ae;->b()Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    .line 248
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 249
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/umeng/message/proguard/ae$b;

    .line 250
    iget-object v4, v3, Lcom/umeng/message/proguard/ae$b;->a:Ljava/lang/String;

    iget-object v5, v3, Lcom/umeng/message/proguard/ae$b;->b:Ljava/lang/String;

    iget-object v3, v3, Lcom/umeng/message/proguard/ae$b;->c:Ljava/lang/String;

    invoke-virtual {p0, v4, v5, v3}, Lcom/umeng/message/proguard/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    const-string v0, "UTrack"

    .line 253
    invoke-static {v0, v2}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private e()V
    .locals 5

    .line 258
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 261
    :cond_0
    sget-boolean v0, Lcom/umeng/message/proguard/s;->e:Z

    const/4 v1, 0x0

    const-string v2, "UTrack"

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    new-array v0, v3, [Ljava/lang/Object;

    const-string v3, "appCachedPushLog sending, has ignored"

    aput-object v3, v0, v1

    .line 262
    invoke-static {v2, v0}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1
    new-array v0, v3, [Ljava/lang/Object;

    const-string v4, "appCachedPushLog start"

    aput-object v4, v0, v1

    .line 265
    invoke-static {v2, v0}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 266
    sput-boolean v3, Lcom/umeng/message/proguard/s;->e:Z

    .line 267
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 269
    new-instance v0, Lcom/umeng/message/proguard/s$2;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/s$2;-><init>(Lcom/umeng/message/proguard/s;)V

    const-wide/16 v1, 0x1e

    .line 275
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v0, v1, v2, v3}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V

    .line 276
    new-instance v0, Lcom/umeng/message/proguard/s$3;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/s$3;-><init>(Lcom/umeng/message/proguard/s;)V

    .line 282
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method private f()Z
    .locals 1

    .line 664
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getUtdid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 667
    :cond_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getDeviceToken()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method private g()Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 671
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getDeviceToken()Ljava/lang/String;

    move-result-object v0

    .line 672
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getUtdid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 673
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 675
    invoke-static {}, Lcom/umeng/message/proguard/e;->a()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "header"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v3, "utdid"

    .line 676
    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "device_token"

    .line 677
    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v2
.end method


# virtual methods
.method public a(J)V
    .locals 2

    .line 329
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 332
    :cond_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getAppLaunchLogSendPolicy()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    new-array p1, v1, [Ljava/lang/Object;

    const/4 p2, 0x0

    const-string v0, "launch_policy=1, skipped."

    aput-object v0, p1, p2

    const-string p2, "UTrack"

    .line 333
    invoke-static {p2, p1}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 335
    :cond_1
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->hasAppLaunchLogSentToday()Z

    move-result v0

    if-nez v0, :cond_2

    .line 336
    invoke-direct {p0, p1, p2}, Lcom/umeng/message/proguard/s;->b(J)V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Lcom/umeng/message/entity/UMessage;)V
    .locals 2

    .line 130
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->recall:Ljava/lang/String;

    iget-object p1, p1, Lcom/umeng/message/entity/UMessage;->pulledWho:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-direct {p0, v0, v1, p1}, Lcom/umeng/message/proguard/s;->b(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 5

    .line 365
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 368
    :cond_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->isRegistered()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 371
    :cond_1
    sget-boolean v0, Lcom/umeng/message/proguard/s;->b:Z

    const/4 v1, 0x0

    const-string v2, "UTrack"

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    new-array p1, v3, [Ljava/lang/Object;

    const-string v0, "trackRegister sending, has ignored"

    aput-object v0, p1, v1

    .line 372
    invoke-static {v2, p1}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2
    new-array v0, v3, [Ljava/lang/Object;

    const-string v4, "trackRegister send start"

    aput-object v4, v0, v1

    .line 375
    invoke-static {v2, v0}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 376
    sput-boolean v3, Lcom/umeng/message/proguard/s;->b:Z

    .line 377
    new-instance v0, Lcom/umeng/message/proguard/s$5;

    invoke-direct {v0, p0, p1}, Lcom/umeng/message/proguard/s$5;-><init>(Lcom/umeng/message/proguard/s;Ljava/lang/String;)V

    .line 391
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public declared-synchronized a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    monitor-enter p0

    :try_start_0
    const-string v0, "UTrack"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 185
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sendMsgLogForAgoo-->msgId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ",taskId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "8"

    .line 186
    invoke-virtual {p3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 187
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/taobao/agoo/TaobaoRegister;->clickMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 189
    :cond_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/taobao/agoo/TaobaoRegister;->dismissMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    :goto_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/umeng/message/proguard/ae;->a(Landroid/content/Context;)Lcom/umeng/message/proguard/ae;

    move-result-object p2

    invoke-virtual {p2, p1, p3}, Lcom/umeng/message/proguard/ae;->a(Ljava/lang/String;Ljava/lang/String;)Z

    const-string p2, "7"

    .line 192
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 193
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/umeng/message/proguard/ae;->a(Landroid/content/Context;)Lcom/umeng/message/proguard/ae;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/umeng/message/proguard/ae;->a(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public addAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
    .locals 1

    .line 402
    new-instance v0, Lcom/umeng/message/proguard/s$6;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/umeng/message/proguard/s$6;-><init>(Lcom/umeng/message/proguard/s;Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V

    .line 486
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b()V
    .locals 0

    .line 320
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;->e()V

    return-void
.end method

.method public b(Lcom/umeng/message/entity/UMessage;)V
    .locals 2

    .line 134
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->recall:Ljava/lang/String;

    iget-object p1, p1, Lcom/umeng/message/entity/UMessage;->pulledWho:Ljava/lang/String;

    const/4 v1, 0x5

    invoke-direct {p0, v0, v1, p1}, Lcom/umeng/message/proguard/s;->b(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public deleteAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
    .locals 1

    .line 601
    new-instance v0, Lcom/umeng/message/proguard/s$8;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/umeng/message/proguard/s$8;-><init>(Lcom/umeng/message/proguard/s;Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V

    .line 660
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
    .locals 1

    .line 520
    new-instance v0, Lcom/umeng/message/proguard/s$7;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/umeng/message/proguard/s$7;-><init>(Lcom/umeng/message/proguard/s;Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V

    .line 596
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public trackMfrPushMsgClick(Lcom/umeng/message/entity/UMessage;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 110
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    const/16 v1, 0x15

    .line 112
    iget-object p1, p1, Lcom/umeng/message/entity/UMessage;->pulledWho:Ljava/lang/String;

    invoke-direct {p0, v0, v1, p1}, Lcom/umeng/message/proguard/s;->b(Ljava/lang/String;ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public trackMsgArrival(Lcom/umeng/message/entity/UMessage;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 57
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    const/4 v1, 0x0

    .line 61
    iget-object p1, p1, Lcom/umeng/message/entity/UMessage;->pulledWho:Ljava/lang/String;

    invoke-direct {p0, v0, v1, p1}, Lcom/umeng/message/proguard/s;->b(Ljava/lang/String;ILjava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public trackMsgClick(Lcom/umeng/message/entity/UMessage;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 97
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    const/4 v1, 0x1

    .line 99
    iget-object v2, p1, Lcom/umeng/message/entity/UMessage;->pulledWho:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2}, Lcom/umeng/message/proguard/s;->b(Ljava/lang/String;ILjava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 101
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->message_id:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 102
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->message_id:Ljava/lang/String;

    .line 103
    iget-object p1, p1, Lcom/umeng/message/entity/UMessage;->task_id:Ljava/lang/String;

    const-string v1, "8"

    invoke-direct {p0, v0, p1, v1}, Lcom/umeng/message/proguard/s;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public trackMsgDismissed(Lcom/umeng/message/entity/UMessage;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 119
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    const/4 v1, 0x2

    .line 121
    iget-object v2, p1, Lcom/umeng/message/entity/UMessage;->pulledWho:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2}, Lcom/umeng/message/proguard/s;->b(Ljava/lang/String;ILjava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 123
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->message_id:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 124
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->message_id:Ljava/lang/String;

    .line 125
    iget-object p1, p1, Lcom/umeng/message/entity/UMessage;->task_id:Ljava/lang/String;

    const-string v1, "9"

    invoke-direct {p0, v0, p1, v1}, Lcom/umeng/message/proguard/s;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public trackMsgShow(Lcom/umeng/message/entity/UMessage;Landroid/app/Notification;)V
    .locals 5

    if-eqz p1, :cond_3

    .line 66
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 70
    :cond_0
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->display_type:Ljava/lang/String;

    const-string v1, "notification"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    goto :goto_0

    .line 72
    :cond_1
    iget-object v0, p1, Lcom/umeng/message/entity/UMessage;->display_type:Ljava/lang/String;

    const-string v1, "custom"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x7

    .line 79
    :goto_0
    :try_start_0
    invoke-direct {p0}, Lcom/umeng/message/proguard/s;->g()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "msg_id"

    .line 80
    iget-object v3, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "action_type"

    .line 81
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "ts"

    .line 82
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "pa"

    const-string v3, ""

    .line 83
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v2, 0x0

    .line 85
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-lt v3, v4, :cond_2

    if-eqz p2, :cond_2

    .line 86
    invoke-virtual {p2}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v2

    .line 88
    :cond_2
    iget-object p2, p0, Lcom/umeng/message/proguard/s;->d:Lcom/umeng/message/common/inter/IUTrack;

    iget-object p1, p1, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    invoke-interface {p2, v1, p1, v0, v2}, Lcom/umeng/message/common/inter/IUTrack;->sendMsgShow(Lorg/json/JSONObject;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 90
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_1
    return-void
.end method
