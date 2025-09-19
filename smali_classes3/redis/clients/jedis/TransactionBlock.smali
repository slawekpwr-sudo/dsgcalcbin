.class public abstract Lredis/clients/jedis/TransactionBlock;
.super Lredis/clients/jedis/Transaction;
.source "TransactionBlock.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lredis/clients/jedis/Transaction;-><init>()V

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/Client;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lredis/clients/jedis/Transaction;-><init>(Lredis/clients/jedis/Client;)V

    return-void
.end method


# virtual methods
.method public abstract execute()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lredis/clients/jedis/exceptions/JedisException;
        }
    .end annotation
.end method

.method public setClient(Lredis/clients/jedis/Client;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lredis/clients/jedis/TransactionBlock;->client:Lredis/clients/jedis/Client;

    return-void
.end method
