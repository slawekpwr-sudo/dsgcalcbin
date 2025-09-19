.class public Lorg/zbus/mq/server/filter/MemoryMqFilter;
.super Ljava/lang/Object;
.source "MemoryMqFilter.java"

# interfaces
.implements Lorg/zbus/mq/server/filter/MqFilter;


# instance fields
.field private mappedKeySet:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/filter/MemoryMqFilter;->mappedKeySet:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public addKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    if-nez p2, :cond_2

    const-string p2, ""

    .line 45
    :cond_2
    iget-object v1, p0, Lorg/zbus/mq/server/filter/MemoryMqFilter;->mappedKeySet:Ljava/util/Map;

    monitor-enter v1

    .line 46
    :try_start_0
    iget-object v2, p0, Lorg/zbus/mq/server/filter/MemoryMqFilter;->mappedKeySet:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    if-nez v2, :cond_3

    .line 48
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 49
    iget-object v3, p0, Lorg/zbus/mq/server/filter/MemoryMqFilter;->mappedKeySet:Ljava/util/Map;

    invoke-interface {v3, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    :cond_3
    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_4

    .line 53
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    .line 54
    invoke-interface {v2, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    :cond_4
    invoke-interface {p1, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    monitor-exit v1

    return v0

    .line 57
    :cond_5
    invoke-interface {p1, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    .line 58
    monitor-exit v1

    return p1

    :catchall_0
    move-exception p1

    .line 59
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public permit(Lorg/zbus/net/http/Message;)Z
    .locals 3

    .line 17
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getKey()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 20
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v2

    .line 21
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getKeyGroup()Ljava/lang/String;

    move-result-object p1

    .line 22
    invoke-virtual {p0, v2, p1, v0}, Lorg/zbus/mq/server/filter/MemoryMqFilter;->addKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public removeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    if-nez p1, :cond_0

    const-string p1, ""

    .line 69
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/filter/MemoryMqFilter;->mappedKeySet:Ljava/util/Map;

    monitor-enter v0

    .line 70
    :try_start_0
    iget-object v1, p0, Lorg/zbus/mq/server/filter/MemoryMqFilter;->mappedKeySet:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 72
    monitor-exit v0

    return v2

    :cond_1
    if-nez p2, :cond_3

    if-nez p3, :cond_3

    .line 76
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Set;

    .line 77
    invoke-interface {p3}, Ljava/util/Set;->size()I

    move-result p3

    add-int/2addr v2, p3

    goto :goto_0

    .line 79
    :cond_2
    iget-object p2, p0, Lorg/zbus/mq/server/filter/MemoryMqFilter;->mappedKeySet:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    monitor-exit v0

    return v2

    :cond_3
    if-nez p2, :cond_4

    const-string p2, ""

    .line 87
    :cond_4
    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_5

    .line 88
    monitor-exit v0

    return v2

    :cond_5
    if-nez p3, :cond_7

    .line 91
    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_6

    .line 92
    monitor-exit v0

    return v2

    .line 93
    :cond_6
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    monitor-exit v0

    return p1

    .line 96
    :cond_7
    invoke-interface {p1, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 v2, 0x1

    :cond_8
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p1

    .line 97
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
