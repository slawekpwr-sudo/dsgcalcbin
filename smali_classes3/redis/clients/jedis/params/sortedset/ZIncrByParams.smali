.class public Lredis/clients/jedis/params/sortedset/ZIncrByParams;
.super Lredis/clients/jedis/params/Params;
.source "ZIncrByParams.java"


# static fields
.field private static final INCR:Ljava/lang/String; = "incr"

.field private static final NX:Ljava/lang/String; = "nx"

.field private static final XX:Ljava/lang/String; = "xx"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lredis/clients/jedis/params/Params;-><init>()V

    return-void
.end method

.method public static zIncrByParams()Lredis/clients/jedis/params/sortedset/ZIncrByParams;
    .locals 1

    .line 18
    new-instance v0, Lredis/clients/jedis/params/sortedset/ZIncrByParams;

    invoke-direct {v0}, Lredis/clients/jedis/params/sortedset/ZIncrByParams;-><init>()V

    return-object v0
.end method


# virtual methods
.method public varargs getByteParams([B[[B)[[B
    .locals 3

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 41
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "nx"

    .line 43
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/sortedset/ZIncrByParams;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 44
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    const-string p1, "xx"

    .line 46
    invoke-virtual {p0, p1}, Lredis/clients/jedis/params/sortedset/ZIncrByParams;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 47
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    const-string p1, "incr"

    .line 50
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    array-length p1, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_2

    aget-object v2, p2, v1

    .line 53
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 56
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [[B

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[B

    return-object p1
.end method

.method public nx()Lredis/clients/jedis/params/sortedset/ZIncrByParams;
    .locals 1

    const-string v0, "nx"

    .line 26
    invoke-virtual {p0, v0}, Lredis/clients/jedis/params/sortedset/ZIncrByParams;->addParam(Ljava/lang/String;)V

    return-object p0
.end method

.method public xx()Lredis/clients/jedis/params/sortedset/ZIncrByParams;
    .locals 1

    const-string v0, "xx"

    .line 35
    invoke-virtual {p0, v0}, Lredis/clients/jedis/params/sortedset/ZIncrByParams;->addParam(Ljava/lang/String;)V

    return-object p0
.end method
