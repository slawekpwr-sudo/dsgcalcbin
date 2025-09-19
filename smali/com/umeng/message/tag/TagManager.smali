.class public Lcom/umeng/message/tag/TagManager;
.super Ljava/lang/Object;
.source "TagManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/tag/TagManager$WeightedTagListCallBack;,
        Lcom/umeng/message/tag/TagManager$TagListCallBack;,
        Lcom/umeng/message/tag/TagManager$TCallBack;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "TagManager"

.field private static final b:Ljava/lang/String; = "ok"

.field private static final c:Ljava/lang/String; = "fail"

.field private static volatile e:Lcom/umeng/message/tag/TagManager;


# instance fields
.field private final d:Lcom/umeng/message/common/inter/ITagManager;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Lcom/umeng/message/common/impl/JTagManager;

    invoke-direct {v0, p1}, Lcom/umeng/message/common/impl/JTagManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/umeng/message/tag/TagManager;->d:Lcom/umeng/message/common/inter/ITagManager;

    return-void
.end method

.method static synthetic a(Lcom/umeng/message/tag/TagManager;Ljava/lang/String;Ljava/util/Hashtable;)Ljava/lang/String;
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/umeng/message/tag/TagManager;->a(Ljava/lang/String;Ljava/util/Hashtable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/umeng/message/tag/TagManager;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/umeng/message/tag/TagManager;->a(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/umeng/message/tag/TagManager;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/umeng/message/tag/TagManager;->a(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;Ljava/util/Hashtable;)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "pls check tag limit"

    .line 555
    invoke-virtual {p2}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    const-string v5, "TagManager"

    const/4 v6, 0x1

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    :try_start_0
    const-string v7, "UTF-8"

    .line 557
    invoke-virtual {v2, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v7

    if-eqz v7, :cond_3

    .line 558
    array-length v8, v7

    const/16 v9, 0x80

    if-gt v8, v9, :cond_3

    array-length v3, v7
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v3, :cond_1

    goto :goto_0

    .line 565
    :cond_1
    invoke-virtual {p2, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_2

    .line 566
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v4, -0xa

    if-lt v3, v4, :cond_2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0xa

    if-le v2, v3, :cond_0

    :cond_2
    const-string p1, "pls check tag weight, weight must be >= -10 && <=10"

    return-object p1

    :cond_3
    :goto_0
    return-object v0

    :catch_0
    move-exception p1

    new-array p2, v4, [Ljava/lang/Object;

    const-string v1, "checkWeightedTags:"

    aput-object v1, p2, v3

    aput-object p1, p2, v6

    .line 562
    invoke-static {v5, p2}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_4
    const/4 p2, 0x0

    if-nez p1, :cond_5

    return-object p2

    .line 574
    :cond_5
    :try_start_1
    new-instance v0, Lcom/umeng/message/common/inter/ITagManager$Result;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, v6}, Lcom/umeng/message/common/inter/ITagManager$Result;-><init>(Lorg/json/JSONObject;Z)V

    .line 575
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 576
    iget-wide v7, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    const-wide/16 v9, 0x0

    cmp-long p1, v7, v9

    if-eqz p1, :cond_7

    iget-wide v7, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->last_requestTime:J

    sub-long/2addr v1, v7

    const-wide/16 v7, 0x3e8

    div-long/2addr v1, v7

    iget-wide v7, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    cmp-long p1, v1, v7

    if-lez p1, :cond_6

    goto :goto_1

    :cond_6
    const-string p1, "interval limit"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object p2, p1

    goto :goto_1

    :catch_1
    move-exception p1

    new-array v0, v4, [Ljava/lang/Object;

    const-string v1, "checkWeightedTags error:"

    aput-object v1, v0, v3

    aput-object p1, v0, v6

    .line 582
    invoke-static {v5, v0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7
    :goto_1
    return-object p2
.end method

.method private a(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 636
    :cond_0
    :try_start_0
    new-instance v1, Lcom/umeng/message/common/inter/ITagManager$Result;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2, p2}, Lcom/umeng/message/common/inter/ITagManager$Result;-><init>(Lorg/json/JSONObject;Z)V

    .line 637
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 638
    iget-wide v2, v1, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_2

    iget-wide v2, v1, Lcom/umeng/message/common/inter/ITagManager$Result;->last_requestTime:J

    sub-long/2addr p1, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr p1, v2

    iget-wide v1, v1, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    cmp-long v3, p1, v1

    if-lez v3, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "interval limit"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "checkTagsInterval error:"

    aput-object v2, p2, v1

    const/4 v1, 0x1

    aput-object p1, p2, v1

    const-string p1, "TagManager"

    .line 645
    invoke-static {p1, p2}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-object v0
.end method

.method private varargs a(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 502
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    .line 503
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    if-eqz p2, :cond_2

    .line 504
    array-length v3, p2

    if-lez v3, :cond_2

    .line 506
    array-length v3, p2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, p2, v4

    .line 507
    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v6

    invoke-virtual {v6, v5}, Lcom/umeng/message/MessageSharedPrefs;->isTagSet(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 508
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const/4 v6, 0x0

    :try_start_0
    const-string v7, "UTF-8"

    .line 512
    invoke-virtual {v5, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v7

    .line 514
    invoke-virtual {v7}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    :goto_1
    if-eqz v6, :cond_0

    .line 516
    array-length v7, v6

    const/16 v8, 0x80

    if-gt v7, v8, :cond_0

    array-length v6, v6

    if-lez v6, :cond_0

    .line 517
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_0
    const-string p1, "tag length must be 1~128 byte"

    return-object p1

    :cond_1
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    const-string p2, ""

    if-nez p1, :cond_3

    return-object p2

    .line 531
    :cond_3
    :try_start_1
    new-instance v0, Lcom/umeng/message/common/inter/ITagManager$Result;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v3, v2}, Lcom/umeng/message/common/inter/ITagManager$Result;-><init>(Lorg/json/JSONObject;Z)V

    .line 532
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 533
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_6

    .line 534
    iget p1, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->remain:I

    if-ltz p1, :cond_5

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget v1, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->remain:I

    if-gt p1, v1, :cond_5

    .line 536
    iget-wide v5, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    const-wide/16 v7, 0x0

    cmp-long p1, v5, v7

    if-eqz p1, :cond_6

    iget-wide v5, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->last_requestTime:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    iget-wide v0, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    cmp-long p1, v3, v0

    if-lez p1, :cond_4

    goto :goto_4

    :cond_4
    const-string p1, "interval limit"

    goto :goto_3

    :cond_5
    const-string p1, "tags count > 1024"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :goto_3
    move-object p2, p1

    goto :goto_4

    :catch_1
    move-exception p1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "checkTags error:"

    aput-object v1, v0, v2

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "TagManager"

    .line 545
    invoke-static {p1, v0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_6
    :goto_4
    return-object p2
.end method

.method private a()Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 452
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    .line 453
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 454
    invoke-static {}, Lcom/umeng/message/proguard/e;->a()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "header"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 455
    invoke-static {v0}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getUtdid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "utdid"

    .line 457
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 458
    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getDeviceToken()Ljava/lang/String;

    move-result-object v0

    const-string v2, "device_token"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 459
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string v0, "ts"

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    return-object v1
.end method

.method static synthetic a(Lcom/umeng/message/tag/TagManager;)Z
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/umeng/message/tag/TagManager;->b()Z

    move-result p0

    return p0
.end method

.method static synthetic b(Lcom/umeng/message/tag/TagManager;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/umeng/message/tag/TagManager;->b(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private varargs b(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const-string v0, "pls check tag length limit. must be 1 ~ 128"

    .line 589
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 591
    array-length v2, p2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v2, :cond_1

    aget-object v6, p2, v4

    :try_start_0
    const-string v7, "UTF-8"

    .line 594
    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v7

    if-eqz v7, :cond_0

    .line 595
    array-length v8, v7

    const/16 v9, 0x80

    if-gt v8, v9, :cond_0

    array-length v7, v7

    if-lez v7, :cond_0

    .line 596
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-object v0

    :catch_0
    move-exception p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const-string v1, "checkWeightedTags:"

    aput-object v1, p2, v3

    aput-object p1, p2, v5

    const-string p1, "TagManager"

    .line 602
    invoke-static {p1, p2}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_1
    const/4 p2, 0x0

    if-nez p1, :cond_2

    return-object p2

    .line 612
    :cond_2
    :try_start_1
    new-instance v0, Lcom/umeng/message/common/inter/ITagManager$Result;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v2, v5}, Lcom/umeng/message/common/inter/ITagManager$Result;-><init>(Lorg/json/JSONObject;Z)V

    .line 613
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 614
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_4

    .line 615
    iget-wide v4, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    const-wide/16 v6, 0x0

    cmp-long p1, v4, v6

    if-eqz p1, :cond_4

    iget-wide v4, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->last_requestTime:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    iget-wide v0, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->interval:J

    cmp-long p1, v2, v0

    if-lez p1, :cond_3

    goto :goto_1

    :cond_3
    const-string p1, "interval limit"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object p2, p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 622
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_1
    return-object p2
.end method

.method private b()Z
    .locals 4

    .line 464
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getUtdid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "TagManager"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    new-array v0, v2, [Ljava/lang/Object;

    const-string/jumbo v2, "utdid empty."

    aput-object v2, v0, v3

    .line 465
    invoke-static {v1, v0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    .line 468
    :cond_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->getRegistrationId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-array v0, v2, [Ljava/lang/Object;

    const-string v2, "deviceToken empty."

    aput-object v2, v0, v3

    .line 469
    invoke-static {v1, v0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_1
    return v2
.end method

.method static synthetic b(Lcom/umeng/message/tag/TagManager;)Z
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/umeng/message/tag/TagManager;->c()Z

    move-result p0

    return p0
.end method

.method static synthetic c(Lcom/umeng/message/tag/TagManager;)Lcom/umeng/message/common/inter/ITagManager$Result;
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/umeng/message/tag/TagManager;->d()Lcom/umeng/message/common/inter/ITagManager$Result;

    move-result-object p0

    return-object p0
.end method

.method private c()Z
    .locals 4

    .line 479
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getTagSendPolicy()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "tag server disable!"

    aput-object v3, v2, v1

    const-string v1, "TagManager"

    .line 482
    invoke-static {v1, v2}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return v0
.end method

.method private d()Lcom/umeng/message/common/inter/ITagManager$Result;
    .locals 3

    .line 488
    new-instance v0, Lcom/umeng/message/common/inter/ITagManager$Result;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/umeng/message/common/inter/ITagManager$Result;-><init>(Lorg/json/JSONObject;Z)V

    .line 489
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/message/MessageSharedPrefs;->getTagRemain()I

    move-result v1

    iput v1, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->remain:I

    const-string v1, "ok"

    .line 490
    iput-object v1, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->status:Ljava/lang/String;

    .line 492
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->status:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", remain:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->remain:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",description:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->status:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/umeng/message/common/inter/ITagManager$Result;->jsonString:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic d(Lcom/umeng/message/tag/TagManager;)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Lcom/umeng/message/tag/TagManager;->a()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic e(Lcom/umeng/message/tag/TagManager;)Lcom/umeng/message/common/inter/ITagManager;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/umeng/message/tag/TagManager;->d:Lcom/umeng/message/common/inter/ITagManager;

    return-object p0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/umeng/message/tag/TagManager;
    .locals 2

    .line 74
    sget-object v0, Lcom/umeng/message/tag/TagManager;->e:Lcom/umeng/message/tag/TagManager;

    if-nez v0, :cond_1

    .line 75
    const-class v0, Lcom/umeng/message/tag/TagManager;

    monitor-enter v0

    .line 76
    :try_start_0
    sget-object v1, Lcom/umeng/message/tag/TagManager;->e:Lcom/umeng/message/tag/TagManager;

    if-nez v1, :cond_0

    .line 77
    new-instance v1, Lcom/umeng/message/tag/TagManager;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/umeng/message/tag/TagManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/umeng/message/tag/TagManager;->e:Lcom/umeng/message/tag/TagManager;

    .line 79
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 81
    :cond_1
    :goto_0
    sget-object p0, Lcom/umeng/message/tag/TagManager;->e:Lcom/umeng/message/tag/TagManager;

    return-object p0
.end method


# virtual methods
.method public varargs addTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/message/api/UPushTagCallback<",
            "Lcom/umeng/message/common/inter/ITagManager$Result;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 91
    new-instance v0, Lcom/umeng/message/tag/TagManager$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/umeng/message/tag/TagManager$1;-><init>(Lcom/umeng/message/tag/TagManager;[Ljava/lang/String;Lcom/umeng/message/api/UPushTagCallback;)V

    .line 170
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public addWeightedTags(Lcom/umeng/message/api/UPushTagCallback;Ljava/util/Hashtable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/message/api/UPushTagCallback<",
            "Lcom/umeng/message/common/inter/ITagManager$Result;",
            ">;",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 174
    new-instance v0, Lcom/umeng/message/tag/TagManager$2;

    invoke-direct {v0, p0, p2, p1}, Lcom/umeng/message/tag/TagManager$2;-><init>(Lcom/umeng/message/tag/TagManager;Ljava/util/Hashtable;Lcom/umeng/message/api/UPushTagCallback;)V

    .line 241
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public varargs deleteTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/message/api/UPushTagCallback<",
            "Lcom/umeng/message/common/inter/ITagManager$Result;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 251
    new-instance v0, Lcom/umeng/message/tag/TagManager$3;

    invoke-direct {v0, p0, p2, p1}, Lcom/umeng/message/tag/TagManager$3;-><init>(Lcom/umeng/message/tag/TagManager;[Ljava/lang/String;Lcom/umeng/message/api/UPushTagCallback;)V

    .line 299
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public varargs deleteWeightedTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/message/api/UPushTagCallback<",
            "Lcom/umeng/message/common/inter/ITagManager$Result;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 303
    new-instance v0, Lcom/umeng/message/tag/TagManager$4;

    invoke-direct {v0, p0, p2, p1}, Lcom/umeng/message/tag/TagManager$4;-><init>(Lcom/umeng/message/tag/TagManager;[Ljava/lang/String;Lcom/umeng/message/api/UPushTagCallback;)V

    .line 364
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getTags(Lcom/umeng/message/api/UPushTagCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/message/api/UPushTagCallback<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 371
    new-instance v0, Lcom/umeng/message/tag/TagManager$5;

    invoke-direct {v0, p0, p1}, Lcom/umeng/message/tag/TagManager$5;-><init>(Lcom/umeng/message/tag/TagManager;Lcom/umeng/message/api/UPushTagCallback;)V

    .line 408
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getWeightedTags(Lcom/umeng/message/api/UPushTagCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/message/api/UPushTagCallback<",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 412
    new-instance v0, Lcom/umeng/message/tag/TagManager$6;

    invoke-direct {v0, p0, p1}, Lcom/umeng/message/tag/TagManager$6;-><init>(Lcom/umeng/message/tag/TagManager;Lcom/umeng/message/api/UPushTagCallback;)V

    .line 448
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method
