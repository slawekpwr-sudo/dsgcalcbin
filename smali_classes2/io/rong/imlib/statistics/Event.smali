.class Lio/rong/imlib/statistics/Event;
.super Ljava/lang/Object;
.source "Event.java"


# static fields
.field private static final COUNT_KEY:Ljava/lang/String; = "count"

.field private static final KEY_KEY:Ljava/lang/String; = "key"

.field private static final SEGMENTATION_KEY:Ljava/lang/String; = "segmentation"

.field private static final SUM_KEY:Ljava/lang/String; = "sum"

.field private static final TIMESTAMP_KEY:Ljava/lang/String; = "timestamp"


# instance fields
.field public count:I

.field public key:Ljava/lang/String;

.field public segmentation:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public sum:D

.field public timestamp:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromJSON(Lorg/json/JSONObject;)Lio/rong/imlib/statistics/Event;
    .locals 6

    const-string v0, "segmentation"

    const-string v1, "key"

    .line 90
    new-instance v2, Lio/rong/imlib/statistics/Event;

    invoke-direct {v2}, Lio/rong/imlib/statistics/Event;-><init>()V

    const/4 v3, 0x0

    .line 93
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 94
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lio/rong/imlib/statistics/Event;->key:Ljava/lang/String;

    :cond_0
    const-string v1, "count"

    .line 96
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v2, Lio/rong/imlib/statistics/Event;->count:I

    const-string v1, "sum"

    const-wide/16 v4, 0x0

    .line 97
    invoke-virtual {p0, v1, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, v2, Lio/rong/imlib/statistics/Event;->sum:D

    const-string v1, "timestamp"

    .line 98
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v2, Lio/rong/imlib/statistics/Event;->timestamp:I

    .line 100
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 101
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 102
    new-instance v0, Ljava/util/HashMap;

    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 103
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 104
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 105
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 106
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 107
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 110
    :cond_2
    iput-object v0, v2, Lio/rong/imlib/statistics/Event;->segmentation:Ljava/util/Map;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 114
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "Statistics"

    const-string v1, "Got exception converting JSON to an Event"

    .line 115
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    move-object v2, v3

    :cond_4
    :goto_1
    if-eqz v2, :cond_5

    .line 120
    iget-object p0, v2, Lio/rong/imlib/statistics/Event;->key:Ljava/lang/String;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_5

    goto :goto_2

    :cond_5
    move-object v2, v3

    :goto_2
    return-object v2
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 125
    instance-of v1, p1, Lio/rong/imlib/statistics/Event;

    if-nez v1, :cond_0

    goto :goto_2

    .line 129
    :cond_0
    check-cast p1, Lio/rong/imlib/statistics/Event;

    .line 131
    iget-object v1, p0, Lio/rong/imlib/statistics/Event;->key:Ljava/lang/String;

    if-nez v1, :cond_1

    iget-object v1, p1, Lio/rong/imlib/statistics/Event;->key:Ljava/lang/String;

    if-nez v1, :cond_3

    goto :goto_0

    :cond_1
    iget-object v2, p1, Lio/rong/imlib/statistics/Event;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :goto_0
    iget v1, p0, Lio/rong/imlib/statistics/Event;->timestamp:I

    iget v2, p1, Lio/rong/imlib/statistics/Event;->timestamp:I

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Lio/rong/imlib/statistics/Event;->segmentation:Ljava/util/Map;

    iget-object p1, p1, Lio/rong/imlib/statistics/Event;->segmentation:Ljava/util/Map;

    if-nez v1, :cond_2

    if-nez p1, :cond_3

    goto :goto_1

    .line 133
    :cond_2
    invoke-interface {v1, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :goto_1
    const/4 v0, 0x1

    :cond_3
    :goto_2
    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 138
    iget-object v0, p0, Lio/rong/imlib/statistics/Event;->key:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iget-object v2, p0, Lio/rong/imlib/statistics/Event;->segmentation:Ljava/util/Map;

    if-eqz v2, :cond_1

    .line 139
    invoke-interface {v2}, Ljava/util/Map;->hashCode()I

    move-result v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x1

    :goto_1
    xor-int/2addr v0, v2

    iget v2, p0, Lio/rong/imlib/statistics/Event;->timestamp:I

    if-eqz v2, :cond_2

    move v1, v2

    :cond_2
    xor-int/2addr v0, v1

    return v0
.end method

.method toJSON()Lorg/json/JSONObject;
    .locals 4

    .line 57
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "key"

    .line 60
    iget-object v2, p0, Lio/rong/imlib/statistics/Event;->key:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "count"

    .line 61
    iget v2, p0, Lio/rong/imlib/statistics/Event;->count:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "timestamp"

    .line 62
    iget v2, p0, Lio/rong/imlib/statistics/Event;->timestamp:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 64
    iget-object v1, p0, Lio/rong/imlib/statistics/Event;->segmentation:Ljava/util/Map;

    if-eqz v1, :cond_0

    const-string v1, "segmentation"

    .line 65
    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, p0, Lio/rong/imlib/statistics/Event;->segmentation:Ljava/util/Map;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    const-string v1, "sum"

    .line 71
    iget-wide v2, p0, Lio/rong/imlib/statistics/Event;->sum:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 74
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "Statistics"

    const-string v3, "Got exception converting an Event to JSON"

    .line 75
    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-object v0
.end method
