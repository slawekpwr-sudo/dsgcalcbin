.class public abstract Lorg/zbus/mq/server/AbstractMQ;
.super Ljava/lang/Object;
.source "AbstractMQ.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field protected auth:Lorg/zbus/mq/server/auth/Auth;

.field protected lastUpdateTime:J

.field protected masterMq:Lorg/zbus/mq/server/AbstractMQ;

.field protected mode:I

.field protected final msgQ:Lorg/zbus/mq/disk/MessageQueue;

.field protected final name:Ljava/lang/String;

.field protected slaveMqs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zbus/mq/server/AbstractMQ;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/zbus/mq/disk/MessageQueue;)V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/zbus/mq/server/AbstractMQ;->lastUpdateTime:J

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->slaveMqs:Ljava/util/List;

    .line 51
    iput-object p2, p0, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    .line 52
    iput-object p1, p0, Lorg/zbus/mq/server/AbstractMQ;->name:Ljava/lang/String;

    .line 53
    new-instance p1, Lorg/zbus/mq/server/auth/DefaultAuth;

    invoke-virtual {p2}, Lorg/zbus/mq/disk/MessageQueue;->getAccessToken()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/zbus/mq/server/auth/DefaultAuth;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lorg/zbus/mq/server/AbstractMQ;->auth:Lorg/zbus/mq/server/auth/Auth;

    return-void
.end method


# virtual methods
.method public declared-synchronized addSlaveMq(Lorg/zbus/mq/server/AbstractMQ;)V
    .locals 2

    monitor-enter p0

    .line 133
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->slaveMqs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 134
    monitor-exit p0

    return-void

    .line 136
    :cond_0
    :try_start_1
    iput-object p0, p1, Lorg/zbus/mq/server/AbstractMQ;->masterMq:Lorg/zbus/mq/server/AbstractMQ;

    .line 137
    iget-object v0, p1, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    iget-object v1, p0, Lorg/zbus/mq/server/AbstractMQ;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/zbus/mq/disk/MessageQueue;->setMasterMq(Ljava/lang/String;)V

    .line 139
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->slaveMqs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 140
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public auth(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->auth:Lorg/zbus/mq/server/auth/Auth;

    if-nez v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 105
    :cond_0
    invoke-interface {v0, p1, p2}, Lorg/zbus/mq/server/auth/Auth;->auth(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public abstract cleanSession()V
.end method

.method public abstract cleanSession(Lorg/zbus/net/Session;)V
.end method

.method public abstract consume(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method abstract dispatch()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getAccessToken()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/MessageQueue;->getAccessToken()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCreator()Ljava/lang/String;
    .locals 1

    .line 152
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/MessageQueue;->getCreator()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLastUpdateTime()J
    .locals 2

    .line 160
    iget-wide v0, p0, Lorg/zbus/mq/server/AbstractMQ;->lastUpdateTime:J

    return-wide v0
.end method

.method public getMasterMq()Lorg/zbus/mq/server/AbstractMQ;
    .locals 1

    .line 128
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->masterMq:Lorg/zbus/mq/server/AbstractMQ;

    return-object v0
.end method

.method public getMasterMqName()Ljava/lang/String;
    .locals 1

    .line 121
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->masterMq:Lorg/zbus/mq/server/AbstractMQ;

    if-nez v0, :cond_0

    .line 122
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/MessageQueue;->getMasterMq()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 124
    :cond_0
    invoke-virtual {v0}, Lorg/zbus/mq/server/AbstractMQ;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMode()I
    .locals 1

    .line 109
    iget v0, p0, Lorg/zbus/mq/server/AbstractMQ;->mode:I

    return v0
.end method

.method public abstract getMqInfo()Lorg/zbus/mq/Protocol$MqInfo;
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->name:Ljava/lang/String;

    return-object v0
.end method

.method public produce(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v0, p1}, Lorg/zbus/mq/disk/MessageQueue;->offer(Ljava/lang/Object;)Z

    .line 62
    invoke-virtual {p0}, Lorg/zbus/mq/server/AbstractMQ;->dispatch()V

    .line 65
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->slaveMqs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 68
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->slaveMqs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 69
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 70
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/AbstractMQ;

    .line 72
    :try_start_0
    invoke-virtual {v1, p1, p2}, Lorg/zbus/mq/server/AbstractMQ;->produce(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 75
    :catch_0
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public declared-synchronized removeSlaveMq(Lorg/zbus/mq/server/AbstractMQ;)V
    .locals 2

    monitor-enter p0

    .line 143
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->slaveMqs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 144
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 146
    :try_start_1
    iput-object v0, p1, Lorg/zbus/mq/server/AbstractMQ;->masterMq:Lorg/zbus/mq/server/AbstractMQ;

    .line 147
    iget-object v1, p1, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v1, v0}, Lorg/zbus/mq/disk/MessageQueue;->setMasterMq(Ljava/lang/String;)V

    .line 148
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->slaveMqs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 149
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setAccessToken(Ljava/lang/String;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v0, p1}, Lorg/zbus/mq/disk/MessageQueue;->setAccessToken(Ljava/lang/String;)V

    .line 92
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->auth:Lorg/zbus/mq/server/auth/Auth;

    invoke-interface {v0, p1}, Lorg/zbus/mq/server/auth/Auth;->setAccessToken(Ljava/lang/String;)V

    return-void
.end method

.method public setAuth(Lorg/zbus/mq/server/auth/Auth;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lorg/zbus/mq/server/AbstractMQ;->auth:Lorg/zbus/mq/server/auth/Auth;

    return-void
.end method

.method public setCreator(Ljava/lang/String;)V
    .locals 1

    .line 156
    iget-object v0, p0, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v0, p1}, Lorg/zbus/mq/disk/MessageQueue;->setCreator(Ljava/lang/String;)V

    return-void
.end method

.method public setLastUpdateTime(J)V
    .locals 0

    .line 164
    iput-wide p1, p0, Lorg/zbus/mq/server/AbstractMQ;->lastUpdateTime:J

    return-void
.end method

.method public setMasterMq(Lorg/zbus/mq/server/AbstractMQ;)V
    .locals 0

    .line 117
    invoke-virtual {p1, p0}, Lorg/zbus/mq/server/AbstractMQ;->addSlaveMq(Lorg/zbus/mq/server/AbstractMQ;)V

    return-void
.end method

.method public setMode(I)V
    .locals 0

    .line 113
    iput p1, p0, Lorg/zbus/mq/server/AbstractMQ;->mode:I

    return-void
.end method
