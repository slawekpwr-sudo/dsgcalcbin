.class public Lredis/clients/jedis/HostAndPort;
.super Ljava/lang/Object;
.source "HostAndPort.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final LOCALHOST_STR:Ljava/lang/String;

.field protected static log:Ljava/util/logging/Logger; = null

.field private static final serialVersionUID:J = -0x736f8ad3f089167L


# instance fields
.field private host:Ljava/lang/String;

.field private port:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    const-class v0, Lredis/clients/jedis/HostAndPort;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lredis/clients/jedis/HostAndPort;->log:Ljava/util/logging/Logger;

    .line 12
    invoke-static {}, Lredis/clients/jedis/HostAndPort;->getLocalHostQuietly()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lredis/clients/jedis/HostAndPort;->LOCALHOST_STR:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lredis/clients/jedis/HostAndPort;->host:Ljava/lang/String;

    .line 20
    iput p2, p0, Lredis/clients/jedis/HostAndPort;->port:I

    return-void
.end method

.method public static convertHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "127.0.0.1"

    .line 93
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "localhost"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "0.0.0.0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "169.254"

    .line 94
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "::1"

    .line 95
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "0:0:0:0:0:0:0:1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-object p0

    .line 96
    :cond_1
    :goto_0
    sget-object p0, Lredis/clients/jedis/HostAndPort;->LOCALHOST_STR:Ljava/lang/String;

    return-object p0
.end method

.method public static extractParts(Ljava/lang/String;)[Ljava/lang/String;
    .locals 5

    const-string v0, ":"

    .line 63
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    .line 64
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, p0

    :goto_0
    const/4 v4, 0x1

    if-eq v0, v2, :cond_1

    add-int/2addr v0, v4

    .line 65
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    const-string p0, ""

    :goto_1
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    aput-object v3, v0, v1

    aput-object p0, v0, v4

    return-object v0
.end method

.method public static getLocalHostQuietly()Ljava/lang/String;
    .locals 7

    .line 105
    :try_start_0
    invoke-static {}, Ljava/net/InetAddress;->getLocalHost()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v6, v0

    .line 107
    sget-object v1, Lredis/clients/jedis/HostAndPort;->log:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-class v0, Lredis/clients/jedis/HostAndPort;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "getLocalHostQuietly"

    const-string v5, "cant resolve localhost address"

    invoke-virtual/range {v1 .. v6}, Ljava/util/logging/Logger;->logp(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string v0, "localhost"

    :goto_0
    return-object v0
.end method

.method public static parseString(Ljava/lang/String;)Lredis/clients/jedis/HostAndPort;
    .locals 2

    .line 83
    :try_start_0
    invoke-static {p0}, Lredis/clients/jedis/HostAndPort;->extractParts(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 84
    aget-object v0, p0, v0

    const/4 v1, 0x1

    .line 85
    aget-object p0, p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 86
    new-instance v1, Lredis/clients/jedis/HostAndPort;

    invoke-static {v0}, Lredis/clients/jedis/HostAndPort;->convertHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p0}, Lredis/clients/jedis/HostAndPort;-><init>(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    .line 88
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    .line 33
    instance-of v0, p1, Lredis/clients/jedis/HostAndPort;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 34
    check-cast p1, Lredis/clients/jedis/HostAndPort;

    .line 36
    iget-object v0, p0, Lredis/clients/jedis/HostAndPort;->host:Ljava/lang/String;

    invoke-static {v0}, Lredis/clients/jedis/HostAndPort;->convertHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 37
    iget-object v2, p1, Lredis/clients/jedis/HostAndPort;->host:Ljava/lang/String;

    invoke-static {v2}, Lredis/clients/jedis/HostAndPort;->convertHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 38
    iget v3, p0, Lredis/clients/jedis/HostAndPort;->port:I

    iget p1, p1, Lredis/clients/jedis/HostAndPort;->port:I

    if-ne v3, p1, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lredis/clients/jedis/HostAndPort;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .line 28
    iget v0, p0, Lredis/clients/jedis/HostAndPort;->port:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 47
    iget-object v0, p0, Lredis/clients/jedis/HostAndPort;->host:Ljava/lang/String;

    invoke-static {v0}, Lredis/clients/jedis/HostAndPort;->convertHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lredis/clients/jedis/HostAndPort;->port:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lredis/clients/jedis/HostAndPort;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lredis/clients/jedis/HostAndPort;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
