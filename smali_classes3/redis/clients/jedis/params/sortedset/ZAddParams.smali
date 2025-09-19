.class public Lredis/clients/jedis/params/sortedset/ZAddParams;
.super Lredis/clients/jedis/params/Params;
.source "ZAddParams.java"


# static fields
.field private static final CH:Ljava/lang/String; = "ch"

.field private static final NX:Ljava/lang/String; = "nx"

.field private static final XX:Ljava/lang/String; = "xx"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lredis/clients/jedis/params/Params;-><init>()V

    return-void
.end method

.method public static zAddParams()Lredis/clients/jedis/params/sortedset/ZAddParams;
    .locals 1

    .line 18
    new-instance v0, Lredis/clients/jedis/params/sortedset/ZAddParams;

    invoke-direct {v0}, Lredis/clients/jedis/params/sortedset/ZAddParams;-><init>()V

    return-object v0
.end method


# virtual methods
.method public ch()Lredis/clients/jedis/params/sortedset/ZAddParams;
    .locals 1

    const-string v0, "ch"

    .line 45
    invoke-virtual {p0, v0}, Lredis/clients/jedis/params/sortedset/ZAddParams;->addParam(Ljava/lang/String;)V

    return-object p0
.end method

.method public varargs getByteParams([B[[B)[[B
    .locals 3

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 51
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "nx"

    .line 53
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/sortedset/ZAddParams;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 54
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    const-string p1, "xx"

    .line 56
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/sortedset/ZAddParams;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 57
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    const-string p1, "ch"

    .line 59
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/sortedset/ZAddParams;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 60
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    :cond_2
    array-length p1, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_3

    aget-object v2, p2, v1

    .line 64
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 67
    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [[B

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[B

    return-object p1
.end method

.method public nx()Lredis/clients/jedis/params/sortedset/ZAddParams;
    .locals 1

    const-string v0, "nx"

    .line 26
    invoke-virtual {p0, v0}, Lredis/clients/jedis/params/sortedset/ZAddParams;->addParam(Ljava/lang/String;)V

    return-object p0
.end method

.method public xx()Lredis/clients/jedis/params/sortedset/ZAddParams;
    .locals 1

    const-string v0, "xx"

    .line 35
    invoke-virtual {p0, v0}, Lredis/clients/jedis/params/sortedset/ZAddParams;->addParam(Ljava/lang/String;)V

    return-object p0
.end method
