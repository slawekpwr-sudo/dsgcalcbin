.class final Lredis/clients/jedis/BuilderFactory$19;
.super Lredis/clients/jedis/Builder;
.source "BuilderFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lredis/clients/jedis/BuilderFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/Builder<",
        "Ljava/util/List<",
        "Lredis/clients/jedis/GeoRadiusResponse;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 363
    invoke-direct {p0}, Lredis/clients/jedis/Builder;-><init>()V

    return-void
.end method

.method private convertByteArrayToDouble(Ljava/lang/Object;)Ljava/lang/Double;
    .locals 0

    .line 413
    check-cast p1, [B

    check-cast p1, [B

    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public bridge synthetic build(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 363
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BuilderFactory$19;->build(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public build(Ljava/lang/Object;)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 367
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 369
    :cond_0
    check-cast p1, Ljava/util/List;

    .line 371
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 372
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1

    .line 375
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 376
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/util/List;

    if-eqz v2, :cond_4

    .line 379
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 380
    check-cast v2, Ljava/util/List;

    .line 382
    new-instance v3, Lredis/clients/jedis/GeoRadiusResponse;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    check-cast v4, [B

    invoke-direct {v3, v4}, Lredis/clients/jedis/GeoRadiusResponse;-><init>([B)V

    .line 384
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x1

    :goto_1
    if-ge v6, v4, :cond_3

    .line 386
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 387
    instance-of v8, v7, Ljava/util/List;

    if-eqz v8, :cond_2

    .line 389
    check-cast v7, Ljava/util/List;

    .line 391
    new-instance v8, Lredis/clients/jedis/GeoCoordinate;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-direct {p0, v9}, Lredis/clients/jedis/BuilderFactory$19;->convertByteArrayToDouble(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    .line 392
    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-direct {p0, v7}, Lredis/clients/jedis/BuilderFactory$19;->convertByteArrayToDouble(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    invoke-direct {v8, v9, v10, v11, v12}, Lredis/clients/jedis/GeoCoordinate;-><init>(DD)V

    .line 391
    invoke-virtual {v3, v8}, Lredis/clients/jedis/GeoRadiusResponse;->setCoordinate(Lredis/clients/jedis/GeoCoordinate;)V

    goto :goto_2

    .line 395
    :cond_2
    invoke-direct {p0, v7}, Lredis/clients/jedis/BuilderFactory$19;->convertByteArrayToDouble(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Lredis/clients/jedis/GeoRadiusResponse;->setDistance(D)V

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 399
    :cond_3
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 403
    :cond_4
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 404
    new-instance v2, Lredis/clients/jedis/GeoRadiusResponse;

    check-cast v1, [B

    check-cast v1, [B

    invoke-direct {v2, v1}, Lredis/clients/jedis/GeoRadiusResponse;-><init>([B)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const-string v0, "GeoRadiusWithParamsResult"

    return-object v0
.end method
