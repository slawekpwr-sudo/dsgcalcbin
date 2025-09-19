.class public Lredis/clients/jedis/exceptions/JedisMovedDataException;
.super Lredis/clients/jedis/exceptions/JedisRedirectionException;
.source "JedisMovedDataException.java"


# static fields
.field private static final serialVersionUID:J = 0x35d1df920a5d634bL


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;Lredis/clients/jedis/HostAndPort;I)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2, p3, p4}, Lredis/clients/jedis/exceptions/JedisRedirectionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lredis/clients/jedis/HostAndPort;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lredis/clients/jedis/HostAndPort;I)V
    .locals 0

    .line 9
    invoke-direct {p0, p1, p2, p3}, Lredis/clients/jedis/exceptions/JedisRedirectionException;-><init>(Ljava/lang/String;Lredis/clients/jedis/HostAndPort;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;Lredis/clients/jedis/HostAndPort;I)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2, p3}, Lredis/clients/jedis/exceptions/JedisRedirectionException;-><init>(Ljava/lang/Throwable;Lredis/clients/jedis/HostAndPort;I)V

    return-void
.end method
