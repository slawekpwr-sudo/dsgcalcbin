.class public Lredis/clients/jedis/params/geo/GeoRadiusParam;
.super Lredis/clients/jedis/params/Params;
.source "GeoRadiusParam.java"


# static fields
.field private static final ASC:Ljava/lang/String; = "asc"

.field private static final COUNT:Ljava/lang/String; = "count"

.field private static final DESC:Ljava/lang/String; = "desc"

.field private static final WITHCOORD:Ljava/lang/String; = "withcoord"

.field private static final WITHDIST:Ljava/lang/String; = "withdist"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lredis/clients/jedis/params/Params;-><init>()V

    return-void
.end method

.method public static geoRadiusParam()Lredis/clients/jedis/params/geo/GeoRadiusParam;
    .locals 1

    .line 24
    new-instance v0, Lredis/clients/jedis/params/geo/GeoRadiusParam;

    invoke-direct {v0}, Lredis/clients/jedis/params/geo/GeoRadiusParam;-><init>()V

    return-object v0
.end method


# virtual methods
.method public count(I)Lredis/clients/jedis/params/geo/GeoRadiusParam;
    .locals 1

    if-lez p1, :cond_0

    .line 49
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "count"

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->addParam(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-object p0
.end method

.method public varargs getByteParams([[B)[[B
    .locals 4

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 56
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 57
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string p1, "withcoord"

    .line 60
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 61
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    const-string p1, "withdist"

    .line 63
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 64
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    const-string p1, "count"

    .line 67
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 68
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->getParam(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    const-string p1, "asc"

    .line 72
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 73
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    const-string p1, "desc"

    .line 74
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 75
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    :cond_5
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [[B

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[B

    return-object p1
.end method

.method public sortAscending()Lredis/clients/jedis/params/geo/GeoRadiusParam;
    .locals 1

    const-string v0, "asc"

    .line 38
    invoke-virtual {p0, v0}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->addParam(Ljava/lang/String;)V

    return-object p0
.end method

.method public sortDescending()Lredis/clients/jedis/params/geo/GeoRadiusParam;
    .locals 1

    const-string v0, "desc"

    .line 43
    invoke-virtual {p0, v0}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->addParam(Ljava/lang/String;)V

    return-object p0
.end method

.method public withCoord()Lredis/clients/jedis/params/geo/GeoRadiusParam;
    .locals 1

    const-string v0, "withcoord"

    .line 28
    invoke-virtual {p0, v0}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->addParam(Ljava/lang/String;)V

    return-object p0
.end method

.method public withDist()Lredis/clients/jedis/params/geo/GeoRadiusParam;
    .locals 1

    const-string v0, "withdist"

    .line 33
    invoke-virtual {p0, v0}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->addParam(Ljava/lang/String;)V

    return-object p0
.end method
