.class public Lredis/clients/jedis/Tuple;
.super Ljava/lang/Object;
.source "Tuple.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lredis/clients/jedis/Tuple;",
        ">;"
    }
.end annotation


# instance fields
.field private element:[B

.field private score:Ljava/lang/Double;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Double;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lredis/clients/jedis/Tuple;->element:[B

    .line 14
    iput-object p2, p0, Lredis/clients/jedis/Tuple;->score:Ljava/lang/Double;

    return-void
.end method

.method public constructor <init>([BLjava/lang/Double;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lredis/clients/jedis/Tuple;->element:[B

    .line 20
    iput-object p2, p0, Lredis/clients/jedis/Tuple;->score:Ljava/lang/Double;

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 7
    check-cast p1, Lredis/clients/jedis/Tuple;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Tuple;->compareTo(Lredis/clients/jedis/Tuple;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lredis/clients/jedis/Tuple;)I
    .locals 5

    .line 53
    iget-object v0, p0, Lredis/clients/jedis/Tuple;->score:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1}, Lredis/clients/jedis/Tuple;->getScore()D

    move-result-wide v2

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_2

    iget-object v0, p0, Lredis/clients/jedis/Tuple;->element:[B

    iget-object v1, p1, Lredis/clients/jedis/Tuple;->element:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 54
    :cond_0
    iget-object v0, p0, Lredis/clients/jedis/Tuple;->score:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1}, Lredis/clients/jedis/Tuple;->getScore()D

    move-result-wide v2

    cmpg-double p1, v0, v2

    if-gez p1, :cond_1

    const/4 p1, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    return p1

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 43
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 44
    :cond_2
    check-cast p1, Lredis/clients/jedis/Tuple;

    .line 45
    iget-object v2, p0, Lredis/clients/jedis/Tuple;->element:[B

    if-nez v2, :cond_3

    .line 46
    iget-object p1, p1, Lredis/clients/jedis/Tuple;->element:[B

    if-eqz p1, :cond_4

    return v1

    .line 47
    :cond_3
    iget-object p1, p1, Lredis/clients/jedis/Tuple;->element:[B

    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-nez p1, :cond_4

    return v1

    :cond_4
    return v0
.end method

.method public getBinaryElement()[B
    .locals 1

    .line 66
    iget-object v0, p0, Lredis/clients/jedis/Tuple;->element:[B

    return-object v0
.end method

.method public getElement()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lredis/clients/jedis/Tuple;->element:[B

    if-eqz v0, :cond_0

    .line 59
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getScore()D
    .locals 2

    .line 70
    iget-object v0, p0, Lredis/clients/jedis/Tuple;->score:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 6

    .line 28
    iget-object v0, p0, Lredis/clients/jedis/Tuple;->element:[B

    const/16 v1, 0x1f

    if-eqz v0, :cond_0

    .line 29
    array-length v2, v0

    const/4 v3, 0x0

    const/16 v4, 0x1f

    :goto_0
    if-ge v3, v2, :cond_1

    aget-byte v5, v0, v3

    mul-int/lit8 v4, v4, 0x1f

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/16 v4, 0x1f

    .line 34
    :cond_1
    iget-object v0, p0, Lredis/clients/jedis/Tuple;->score:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    mul-int/lit8 v4, v4, 0x1f

    const/16 v0, 0x20

    ushr-long v0, v2, v0

    xor-long/2addr v0, v2

    long-to-int v1, v0

    add-int/2addr v4, v1

    return v4
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lredis/clients/jedis/Tuple;->element:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lredis/clients/jedis/Tuple;->score:Ljava/lang/Double;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
