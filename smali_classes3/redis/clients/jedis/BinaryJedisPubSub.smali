.class public abstract Lredis/clients/jedis/BinaryJedisPubSub;
.super Ljava/lang/Object;
.source "BinaryJedisPubSub.java"


# instance fields
.field private client:Lredis/clients/jedis/Client;

.field private subscribedChannels:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    return-void
.end method

.method private process(Lredis/clients/jedis/Client;)V
    .locals 7

    .line 87
    :cond_0
    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getRawObjectMultiBulkReply()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 88
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 89
    instance-of v2, v1, [B

    const-string v3, "Unknown message type: "

    if-eqz v2, :cond_7

    .line 92
    move-object v2, v1

    check-cast v2, [B

    check-cast v2, [B

    .line 93
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->SUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eqz v4, :cond_1

    .line 94
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    iput v1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    .line 95
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    .line 96
    iget v1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryJedisPubSub;->onSubscribe([BI)V

    goto/16 :goto_0

    .line 97
    :cond_1
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->UNSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 98
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    iput v1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    .line 99
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    .line 100
    iget v1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryJedisPubSub;->onUnsubscribe([BI)V

    goto/16 :goto_0

    .line 101
    :cond_2
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->MESSAGE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 102
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    check-cast v1, [B

    .line 103
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    .line 104
    invoke-virtual {p0, v1, v0}, Lredis/clients/jedis/BinaryJedisPubSub;->onMessage([B[B)V

    goto :goto_0

    .line 105
    :cond_3
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->PMESSAGE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 106
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    check-cast v1, [B

    .line 107
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    check-cast v2, [B

    const/4 v3, 0x3

    .line 108
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    .line 109
    invoke-virtual {p0, v1, v2, v0}, Lredis/clients/jedis/BinaryJedisPubSub;->onPMessage([B[B[B)V

    goto :goto_0

    .line 110
    :cond_4
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->PSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 111
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    iput v1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    .line 112
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    .line 113
    iget v1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryJedisPubSub;->onPSubscribe([BI)V

    goto :goto_0

    .line 114
    :cond_5
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->PUNSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 115
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    iput v1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    .line 116
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    .line 117
    iget v1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryJedisPubSub;->onPUnsubscribe([BI)V

    .line 121
    :goto_0
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedisPubSub;->isSubscribed()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 119
    :cond_6
    new-instance p1, Lredis/clients/jedis/exceptions/JedisException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 90
    :cond_7
    new-instance p1, Lredis/clients/jedis/exceptions/JedisException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getSubscribedChannels()I
    .locals 1

    .line 125
    iget v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    return v0
.end method

.method public isSubscribed()Z
    .locals 1

    .line 68
    iget v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->subscribedChannels:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onMessage([B[B)V
    .locals 0

    return-void
.end method

.method public onPMessage([B[B[B)V
    .locals 0

    return-void
.end method

.method public onPSubscribe([BI)V
    .locals 0

    return-void
.end method

.method public onPUnsubscribe([BI)V
    .locals 0

    return-void
.end method

.method public onSubscribe([BI)V
    .locals 0

    return-void
.end method

.method public onUnsubscribe([BI)V
    .locals 0

    return-void
.end method

.method public varargs proceed(Lredis/clients/jedis/Client;[[B)V
    .locals 0

    .line 79
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    .line 80
    invoke-virtual {p1, p2}, Lredis/clients/jedis/Client;->subscribe([[B)V

    .line 81
    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    .line 82
    invoke-direct {p0, p1}, Lredis/clients/jedis/BinaryJedisPubSub;->process(Lredis/clients/jedis/Client;)V

    return-void
.end method

.method public varargs proceedWithPatterns(Lredis/clients/jedis/Client;[[B)V
    .locals 0

    .line 72
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    .line 73
    invoke-virtual {p1, p2}, Lredis/clients/jedis/Client;->psubscribe([[B)V

    .line 74
    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    .line 75
    invoke-direct {p0, p1}, Lredis/clients/jedis/BinaryJedisPubSub;->process(Lredis/clients/jedis/Client;)V

    return-void
.end method

.method public varargs psubscribe([[B)V
    .locals 1

    .line 53
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->psubscribe([[B)V

    .line 54
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    return-void
.end method

.method public punsubscribe()V
    .locals 1

    .line 58
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->punsubscribe()V

    .line 59
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->flush()V

    return-void
.end method

.method public varargs punsubscribe([[B)V
    .locals 1

    .line 63
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->punsubscribe([[B)V

    .line 64
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    return-void
.end method

.method public varargs subscribe([[B)V
    .locals 1

    .line 48
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->subscribe([[B)V

    .line 49
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    return-void
.end method

.method public unsubscribe()V
    .locals 1

    .line 38
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->unsubscribe()V

    .line 39
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->flush()V

    return-void
.end method

.method public varargs unsubscribe([[B)V
    .locals 1

    .line 43
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->unsubscribe([[B)V

    .line 44
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    return-void
.end method
