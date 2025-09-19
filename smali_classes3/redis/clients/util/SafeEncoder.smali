.class public final Lredis/clients/util/SafeEncoder;
.super Ljava/lang/Object;
.source "SafeEncoder.java"


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/lang/InstantiationError;

    const-string v1, "Must not instantiate this class"

    invoke-direct {v0, v1}, Ljava/lang/InstantiationError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static encode([B)Ljava/lang/String;
    .locals 2

    .line 38
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 40
    new-instance v0, Lredis/clients/jedis/exceptions/JedisException;

    invoke-direct {v0, p0}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static encode(Ljava/lang/String;)[B
    .locals 1

    if-eqz p0, :cond_0

    :try_start_0
    const-string v0, "UTF-8"

    .line 30
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    goto :goto_0

    .line 28
    :cond_0
    new-instance p0, Lredis/clients/jedis/exceptions/JedisDataException;

    const-string v0, "value sent to redis cannot be null"

    invoke-direct {p0, v0}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    :goto_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisException;

    invoke-direct {v0, p0}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static varargs encodeMany([Ljava/lang/String;)[[B
    .locals 3

    .line 18
    array-length v0, p0

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 19
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 20
    aget-object v2, p0, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
