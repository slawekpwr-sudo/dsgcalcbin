.class public abstract Lredis/clients/jedis/JedisPubSub;
.super Ljava/lang/Object;
.source "JedisPubSub.java"


# instance fields
.field private volatile client:Lredis/clients/jedis/Client;

.field private subscribedChannels:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput v0, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    return-void
.end method

.method private process(Lredis/clients/jedis/Client;)V
    .locals 8

    .line 121
    :cond_0
    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getRawObjectMultiBulkReply()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 122
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 123
    instance-of v2, v1, [B

    const-string v3, "Unknown message type: "

    if-eqz v2, :cond_12

    .line 126
    move-object v2, v1

    check-cast v2, [B

    check-cast v2, [B

    .line 127
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->SUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v4, :cond_2

    .line 128
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    iput v1, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    .line 129
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    if-nez v0, :cond_1

    move-object v0, v7

    goto :goto_0

    .line 130
    :cond_1
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    .line 131
    :goto_0
    iget v1, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/JedisPubSub;->onSubscribe(Ljava/lang/String;I)V

    goto/16 :goto_a

    .line 132
    :cond_2
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->UNSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 133
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    iput v1, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    .line 134
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    if-nez v0, :cond_3

    move-object v0, v7

    goto :goto_1

    .line 135
    :cond_3
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    .line 136
    :goto_1
    iget v1, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/JedisPubSub;->onUnsubscribe(Ljava/lang/String;I)V

    goto/16 :goto_a

    .line 137
    :cond_4
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->MESSAGE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 138
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    check-cast v1, [B

    .line 139
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    if-nez v1, :cond_5

    move-object v1, v7

    goto :goto_2

    .line 140
    :cond_5
    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v1

    :goto_2
    if-nez v0, :cond_6

    move-object v0, v7

    goto :goto_3

    .line 141
    :cond_6
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    .line 142
    :goto_3
    invoke-virtual {p0, v1, v0}, Lredis/clients/jedis/JedisPubSub;->onMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_a

    .line 143
    :cond_7
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->PMESSAGE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 144
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    check-cast v1, [B

    .line 145
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    check-cast v2, [B

    const/4 v3, 0x3

    .line 146
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    if-nez v1, :cond_8

    move-object v1, v7

    goto :goto_4

    .line 147
    :cond_8
    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v1

    :goto_4
    if-nez v2, :cond_9

    move-object v2, v7

    goto :goto_5

    .line 148
    :cond_9
    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v2

    :goto_5
    if-nez v0, :cond_a

    move-object v0, v7

    goto :goto_6

    .line 149
    :cond_a
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    .line 150
    :goto_6
    invoke-virtual {p0, v1, v2, v0}, Lredis/clients/jedis/JedisPubSub;->onPMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_a

    .line 151
    :cond_b
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->PSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 152
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    iput v1, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    .line 153
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    if-nez v0, :cond_c

    move-object v0, v7

    goto :goto_7

    .line 154
    :cond_c
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    .line 155
    :goto_7
    iget v1, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/JedisPubSub;->onPSubscribe(Ljava/lang/String;I)V

    goto :goto_a

    .line 156
    :cond_d
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->PUNSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 157
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    iput v1, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    .line 158
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    if-nez v0, :cond_e

    move-object v0, v7

    goto :goto_8

    .line 159
    :cond_e
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    .line 160
    :goto_8
    iget v1, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/JedisPubSub;->onPUnsubscribe(Ljava/lang/String;I)V

    goto :goto_a

    .line 161
    :cond_f
    sget-object v4, Lredis/clients/jedis/Protocol$Keyword;->PONG:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v4, v4, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 162
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    if-nez v0, :cond_10

    move-object v0, v7

    goto :goto_9

    .line 163
    :cond_10
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    .line 164
    :goto_9
    invoke-virtual {p0, v0}, Lredis/clients/jedis/JedisPubSub;->onPong(Ljava/lang/String;)V

    .line 168
    :goto_a
    invoke-virtual {p0}, Lredis/clients/jedis/JedisPubSub;->isSubscribed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 171
    iput-object v7, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    .line 177
    invoke-virtual {p1}, Lredis/clients/jedis/Client;->resetPipelinedCount()V

    return-void

    .line 166
    :cond_11
    new-instance p1, Lredis/clients/jedis/exceptions/JedisException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 124
    :cond_12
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

    .line 181
    iget v0, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    return v0
.end method

.method public isSubscribed()Z
    .locals 1

    .line 101
    iget v0, p0, Lredis/clients/jedis/JedisPubSub;->subscribedChannels:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onPMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onPSubscribe(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public onPUnsubscribe(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public onPong(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onSubscribe(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public onUnsubscribe(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public ping()V
    .locals 2

    .line 93
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->ping()V

    .line 97
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->flush()V

    return-void

    .line 94
    :cond_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v1, "JedisPubSub is not subscribed to a Jedis instance."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public varargs proceed(Lredis/clients/jedis/Client;[Ljava/lang/String;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    .line 113
    invoke-virtual {p1, p2}, Lredis/clients/jedis/Client;->subscribe([Ljava/lang/String;)V

    .line 114
    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    .line 115
    invoke-direct {p0, p1}, Lredis/clients/jedis/JedisPubSub;->process(Lredis/clients/jedis/Client;)V

    return-void
.end method

.method public varargs proceedWithPatterns(Lredis/clients/jedis/Client;[Ljava/lang/String;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    .line 106
    invoke-virtual {p1, p2}, Lredis/clients/jedis/Client;->psubscribe([Ljava/lang/String;)V

    .line 107
    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    .line 108
    invoke-direct {p0, p1}, Lredis/clients/jedis/JedisPubSub;->process(Lredis/clients/jedis/Client;)V

    return-void
.end method

.method public varargs psubscribe([Ljava/lang/String;)V
    .locals 1

    .line 69
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->psubscribe([Ljava/lang/String;)V

    .line 73
    iget-object p1, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    return-void

    .line 70
    :cond_0
    new-instance p1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v0, "JedisPubSub is not subscribed to a Jedis instance."

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public punsubscribe()V
    .locals 2

    .line 77
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->punsubscribe()V

    .line 81
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->flush()V

    return-void

    .line 78
    :cond_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v1, "JedisPubSub is not subscribed to a Jedis instance."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public varargs punsubscribe([Ljava/lang/String;)V
    .locals 1

    .line 85
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->punsubscribe([Ljava/lang/String;)V

    .line 89
    iget-object p1, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    return-void

    .line 86
    :cond_0
    new-instance p1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v0, "JedisPubSub is not subscribed to a Jedis instance."

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public varargs subscribe([Ljava/lang/String;)V
    .locals 1

    .line 61
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->subscribe([Ljava/lang/String;)V

    .line 65
    iget-object p1, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    return-void

    .line 62
    :cond_0
    new-instance p1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v0, "JedisPubSub is not subscribed to a Jedis instance."

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public unsubscribe()V
    .locals 2

    .line 45
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    if-eqz v0, :cond_0

    .line 48
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->unsubscribe()V

    .line 49
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->flush()V

    return-void

    .line 46
    :cond_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v1, "JedisPubSub was not subscribed to a Jedis instance."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public varargs unsubscribe([Ljava/lang/String;)V
    .locals 1

    .line 53
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->unsubscribe([Ljava/lang/String;)V

    .line 57
    iget-object p1, p0, Lredis/clients/jedis/JedisPubSub;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->flush()V

    return-void

    .line 54
    :cond_0
    new-instance p1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v0, "JedisPubSub is not subscribed to a Jedis instance."

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
