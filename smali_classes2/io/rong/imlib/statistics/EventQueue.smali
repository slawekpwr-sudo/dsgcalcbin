.class public Lio/rong/imlib/statistics/EventQueue;
.super Ljava/lang/Object;
.source "EventQueue.java"


# instance fields
.field private final statisticsStore_:Lio/rong/imlib/statistics/StatisticsStore;


# direct methods
.method constructor <init>(Lio/rong/imlib/statistics/StatisticsStore;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lio/rong/imlib/statistics/EventQueue;->statisticsStore_:Lio/rong/imlib/statistics/StatisticsStore;

    return-void
.end method


# virtual methods
.method events()Ljava/lang/String;
    .locals 4

    .line 67
    iget-object v0, p0, Lio/rong/imlib/statistics/EventQueue;->statisticsStore_:Lio/rong/imlib/statistics/StatisticsStore;

    invoke-virtual {v0}, Lio/rong/imlib/statistics/StatisticsStore;->eventsList()Ljava/util/List;

    move-result-object v0

    .line 69
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 70
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imlib/statistics/Event;

    .line 71
    invoke-virtual {v3}, Lio/rong/imlib/statistics/Event;->toJSON()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    .line 76
    iget-object v2, p0, Lio/rong/imlib/statistics/EventQueue;->statisticsStore_:Lio/rong/imlib/statistics/StatisticsStore;

    invoke-virtual {v2, v0}, Lio/rong/imlib/statistics/StatisticsStore;->removeEvents(Ljava/util/Collection;)V

    :try_start_0
    const-string v0, "UTF-8"

    .line 79
    invoke-static {v1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v1
.end method

.method getCountlyStore()Lio/rong/imlib/statistics/StatisticsStore;
    .locals 1

    .line 103
    iget-object v0, p0, Lio/rong/imlib/statistics/EventQueue;->statisticsStore_:Lio/rong/imlib/statistics/StatisticsStore;

    return-object v0
.end method

.method recordEvent(Ljava/lang/String;Ljava/util/Map;ID)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ID)V"
        }
    .end annotation

    .line 97
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->currentTimestamp()I

    move-result v3

    .line 98
    iget-object v0, p0, Lio/rong/imlib/statistics/EventQueue;->statisticsStore_:Lio/rong/imlib/statistics/StatisticsStore;

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move-wide v5, p4

    invoke-virtual/range {v0 .. v6}, Lio/rong/imlib/statistics/StatisticsStore;->addEvent(Ljava/lang/String;Ljava/util/Map;IID)V

    return-void
.end method

.method size()I
    .locals 1

    .line 56
    iget-object v0, p0, Lio/rong/imlib/statistics/EventQueue;->statisticsStore_:Lio/rong/imlib/statistics/StatisticsStore;

    invoke-virtual {v0}, Lio/rong/imlib/statistics/StatisticsStore;->events()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    return v0
.end method
