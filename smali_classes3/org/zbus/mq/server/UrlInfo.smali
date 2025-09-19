.class public Lorg/zbus/mq/server/UrlInfo;
.super Ljava/lang/Object;
.source "UrlInfo.java"


# instance fields
.field public cmd:Ljava/lang/String;

.field public empty:Z

.field public extra:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public method:Ljava/lang/String;

.field public module:Ljava/lang/String;

.field public mq:Ljava/lang/String;

.field public params:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, p1, v0}, Lorg/zbus/mq/server/UrlInfo;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 7

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput-boolean v0, p0, Lorg/zbus/mq/server/UrlInfo;->empty:Z

    const/4 v1, 0x1

    if-eqz p1, :cond_19

    const-string v2, ""

    .line 22
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_6

    .line 26
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v1, :cond_1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2f

    if-ne v2, v3, :cond_1

    .line 27
    iput-boolean v1, p0, Lorg/zbus/mq/server/UrlInfo;->empty:Z

    return-void

    :cond_1
    :try_start_0
    const-string v2, "UTF8"

    .line 31
    invoke-static {p1, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v2, 0x3f

    .line 36
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    const-string v3, "[/?]+"

    .line 37
    invoke-virtual {p1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eqz v2, :cond_13

    .line 39
    array-length v2, p1

    sub-int/2addr v2, v1

    aget-object v2, p1, v2

    if-nez p2, :cond_5

    .line 41
    array-length p2, p1

    const/4 v6, 0x5

    if-lt p2, v6, :cond_3

    .line 42
    aget-object p2, p1, v1

    iput-object p2, p0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    .line 43
    aget-object p2, p1, v5

    iput-object p2, p0, Lorg/zbus/mq/server/UrlInfo;->module:Ljava/lang/String;

    .line 44
    aget-object p1, p1, v4

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    goto :goto_1

    .line 45
    :cond_3
    array-length p2, p1

    if-lt p2, v3, :cond_4

    .line 46
    aget-object p2, p1, v1

    iput-object p2, p0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    .line 47
    aget-object p1, p1, v5

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    goto :goto_1

    .line 48
    :cond_4
    array-length p2, p1

    if-lt p2, v4, :cond_7

    .line 49
    aget-object p1, p1, v1

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    goto :goto_1

    .line 52
    :cond_5
    array-length p2, p1

    if-lt p2, v3, :cond_6

    .line 53
    aget-object p2, p1, v1

    iput-object p2, p0, Lorg/zbus/mq/server/UrlInfo;->module:Ljava/lang/String;

    .line 54
    aget-object p1, p1, v5

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    goto :goto_1

    .line 55
    :cond_6
    array-length p2, p1

    if-lt p2, v4, :cond_7

    .line 56
    aget-object p1, p1, v1

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    :cond_7
    :goto_1
    const-string p1, "[&]+"

    .line 82
    invoke-virtual {v2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 83
    array-length p2, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, p2, :cond_e

    aget-object v2, p1, v1

    const-string v3, ""

    .line 84
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_4

    :cond_8
    const/16 v3, 0x3d

    .line 85
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_a

    .line 87
    iget-object v3, p0, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    if-eqz v3, :cond_9

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 88
    :cond_9
    iput-object v2, p0, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    goto :goto_4

    .line 92
    :cond_a
    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    .line 93
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 94
    iget-object v3, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    if-nez v3, :cond_c

    .line 95
    monitor-enter p0

    .line 96
    :try_start_1
    iget-object v3, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    if-nez v3, :cond_b

    .line 97
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v3, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    .line 99
    :cond_b
    monitor-exit p0

    goto :goto_3

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 101
    :cond_c
    :goto_3
    iget-object v3, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 103
    :cond_e
    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    if-eqz p1, :cond_12

    .line 104
    iget-object p2, p0, Lorg/zbus/mq/server/UrlInfo;->cmd:Ljava/lang/String;

    if-nez p2, :cond_f

    const-string p2, "cmd"

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 105
    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    const-string p2, "cmd"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->cmd:Ljava/lang/String;

    .line 107
    :cond_f
    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    if-nez p1, :cond_10

    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    const-string p2, "mq"

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 108
    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    const-string p2, "mq"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    .line 110
    :cond_10
    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    if-nez p1, :cond_11

    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    const-string p2, "method"

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 111
    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    const-string p2, "method"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    .line 113
    :cond_11
    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    if-nez p1, :cond_12

    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    const-string p2, "params"

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 114
    iget-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    const-string p2, "params"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    :cond_12
    return-void

    :cond_13
    if-nez p2, :cond_16

    .line 61
    array-length p2, p1

    if-lt p2, v3, :cond_14

    .line 62
    aget-object p2, p1, v1

    iput-object p2, p0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    .line 63
    aget-object p2, p1, v5

    iput-object p2, p0, Lorg/zbus/mq/server/UrlInfo;->module:Ljava/lang/String;

    .line 64
    aget-object p1, p1, v4

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    goto :goto_5

    .line 65
    :cond_14
    array-length p2, p1

    if-lt p2, v4, :cond_15

    .line 66
    aget-object p2, p1, v1

    iput-object p2, p0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    .line 67
    aget-object p1, p1, v5

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    goto :goto_5

    .line 68
    :cond_15
    array-length p2, p1

    if-lt p2, v5, :cond_18

    .line 69
    aget-object p1, p1, v1

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    goto :goto_5

    .line 72
    :cond_16
    array-length p2, p1

    if-lt p2, v4, :cond_17

    .line 73
    aget-object p2, p1, v1

    iput-object p2, p0, Lorg/zbus/mq/server/UrlInfo;->module:Ljava/lang/String;

    .line 74
    aget-object p1, p1, v5

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    goto :goto_5

    .line 75
    :cond_17
    array-length p2, p1

    if-lt p2, v5, :cond_18

    .line 76
    aget-object p1, p1, v1

    iput-object p1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    :catch_0
    :cond_18
    :goto_5
    return-void

    .line 23
    :cond_19
    :goto_6
    iput-boolean v1, p0, Lorg/zbus/mq/server/UrlInfo;->empty:Z

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UrlInfo [cmd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/zbus/mq/server/UrlInfo;->cmd:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", module="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/zbus/mq/server/UrlInfo;->module:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", method="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", params="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", extra="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/zbus/mq/server/UrlInfo;->extra:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
