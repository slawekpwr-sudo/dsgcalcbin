.class public Lcom/youdao/sdk/app/Stats;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/sdk/app/Stats$a;
    }
.end annotation


# static fields
.field private static AGENT:Lcom/youdao/sdk/app/other/a; = null

.field private static final DATETIME_FORMAT:Ljava/text/SimpleDateFormat;

.field private static final TAG:Ljava/lang/String; = "Stats"

.field private static statistics:Lcom/youdao/sdk/app/other/e;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 30
    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/youdao/sdk/app/Stats;->DATETIME_FORMAT:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildLogString(Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 110
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 112
    :try_start_0
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 113
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 114
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 115
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 116
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 119
    :cond_1
    sget-object p0, Lcom/youdao/sdk/app/Stats;->AGENT:Lcom/youdao/sdk/app/other/a;

    invoke-virtual {p0}, Lcom/youdao/sdk/app/other/a;->c()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "ssid"

    .line 120
    sget-object v1, Lcom/youdao/sdk/app/Stats;->AGENT:Lcom/youdao/sdk/app/other/a;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/other/a;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 121
    :cond_2
    sget-object p0, Lcom/youdao/sdk/app/Stats;->AGENT:Lcom/youdao/sdk/app/other/a;

    invoke-virtual {p0}, Lcom/youdao/sdk/app/other/a;->d()Ljava/lang/String;

    move-result-object p0

    .line 122
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "network"

    .line 123
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 125
    :cond_3
    sget-object p0, Lcom/youdao/sdk/app/Stats;->DATETIME_FORMAT:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {p0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "date"

    .line 126
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 127
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static checkAndUpload()V
    .locals 1

    .line 146
    sget-object v0, Lcom/youdao/sdk/app/Stats;->statistics:Lcom/youdao/sdk/app/other/e;

    if-nez v0, :cond_0

    return-void

    .line 148
    :cond_0
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/e;->b()V

    return-void
.end method

.method public static doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-eqz p3, :cond_1

    if-nez p4, :cond_3

    .line 87
    :cond_1
    invoke-static {p1}, Lcom/youdao/sdk/app/Utils;->hasChineseCharacter(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 88
    sget-object p3, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    .line 89
    sget-object p4, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    goto :goto_0

    .line 91
    :cond_2
    sget-object p4, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    .line 92
    sget-object p3, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    :cond_3
    :goto_0
    const-string v0, "querysdk_"

    .line 95
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 97
    array-length v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    const/4 v0, 0x1

    .line 98
    aget-object p0, p0, v0

    goto :goto_1

    :cond_4
    const-string p0, ""

    .line 100
    :goto_1
    new-instance v0, Lcom/youdao/sdk/app/Stats$a;

    invoke-direct {v0}, Lcom/youdao/sdk/app/Stats$a;-><init>()V

    const-string v1, "action"

    .line 101
    invoke-virtual {v0, v1, p0}, Lcom/youdao/sdk/app/Stats$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/youdao/sdk/app/Stats$a;

    move-result-object p0

    const-string v0, "query"

    .line 102
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/Stats$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/youdao/sdk/app/Stats$a;

    move-result-object p0

    const-string p1, "msg"

    .line 103
    invoke-virtual {p0, p1, p2}, Lcom/youdao/sdk/app/Stats$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/youdao/sdk/app/Stats$a;

    move-result-object p0

    .line 104
    invoke-virtual {p3}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object p1

    const-string p2, "from"

    invoke-virtual {p0, p2, p1}, Lcom/youdao/sdk/app/Stats$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/youdao/sdk/app/Stats$a;

    move-result-object p0

    .line 105
    invoke-virtual {p4}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object p1

    const-string p2, "to"

    invoke-virtual {p0, p2, p1}, Lcom/youdao/sdk/app/Stats$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/youdao/sdk/app/Stats$a;

    move-result-object p0

    .line 106
    invoke-virtual {p0}, Lcom/youdao/sdk/app/Stats$a;->a()Ljava/util/Map;

    move-result-object p0

    .line 100
    invoke-static {p0}, Lcom/youdao/sdk/app/Stats;->doStatistics(Ljava/util/Map;)V

    return-void
.end method

.method private static doStatistics(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 135
    sget-object v0, Lcom/youdao/sdk/app/Stats;->statistics:Lcom/youdao/sdk/app/other/e;

    if-nez v0, :cond_0

    return-void

    .line 137
    :cond_0
    invoke-static {p0}, Lcom/youdao/sdk/app/Stats;->buildLogString(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 139
    sget-object v0, Lcom/youdao/sdk/app/Stats;->statistics:Lcom/youdao/sdk/app/other/e;

    invoke-virtual {v0, p0}, Lcom/youdao/sdk/app/other/e;->a(Ljava/lang/String;)Z

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "doStatistics ----> %s"

    .line 140
    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Stats"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method static init(Landroid/content/Context;)V
    .locals 2

    .line 38
    :try_start_0
    sget-object v0, Lcom/youdao/sdk/app/Stats;->statistics:Lcom/youdao/sdk/app/other/e;

    if-nez v0, :cond_0

    .line 39
    new-instance v0, Lcom/youdao/sdk/app/other/e;

    const-string v1, "statistics"

    invoke-direct {v0, p0, v1}, Lcom/youdao/sdk/app/other/e;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Stats;->statistics:Lcom/youdao/sdk/app/other/e;

    .line 41
    :cond_0
    sget-object v0, Lcom/youdao/sdk/app/Stats;->AGENT:Lcom/youdao/sdk/app/other/a;

    if-nez v0, :cond_1

    .line 42
    new-instance v0, Lcom/youdao/sdk/app/other/a;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/youdao/sdk/app/other/a;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/youdao/sdk/app/Stats;->AGENT:Lcom/youdao/sdk/app/other/a;

    .line 44
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "init"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Lcom/youdao/sdk/app/other/a;

    invoke-direct {v1, p0}, Lcom/youdao/sdk/app/other/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/youdao/sdk/app/other/a;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "stats"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/youdao/sdk/app/Utils;->isFirstTime(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 46
    sget-object p0, Lcom/youdao/sdk/app/Stats;->statistics:Lcom/youdao/sdk/app/other/e;

    invoke-virtual {p0}, Lcom/youdao/sdk/app/other/e;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method
