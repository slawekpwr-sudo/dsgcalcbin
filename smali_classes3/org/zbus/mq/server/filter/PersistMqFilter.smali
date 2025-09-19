.class public Lorg/zbus/mq/server/filter/PersistMqFilter;
.super Ljava/lang/Object;
.source "PersistMqFilter.java"

# interfaces
.implements Lorg/zbus/mq/server/filter/MqFilter;


# instance fields
.field private dbConfig:Lcom/sleepycat/je/DatabaseConfig;

.field private environment:Lcom/sleepycat/je/Environment;

.field private mappedKeySet:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sleepycat/je/Database;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->environment:Lcom/sleepycat/je/Environment;

    .line 20
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->mappedKeySet:Ljava/util/Map;

    .line 24
    new-instance v0, Lcom/sleepycat/je/EnvironmentConfig;

    invoke-direct {v0}, Lcom/sleepycat/je/EnvironmentConfig;-><init>()V

    const/4 v1, 0x1

    .line 25
    invoke-virtual {v0, v1}, Lcom/sleepycat/je/EnvironmentConfig;->setAllowCreate(Z)Lcom/sleepycat/je/EnvironmentConfig;

    .line 26
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 27
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 28
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 30
    :cond_0
    new-instance p1, Lcom/sleepycat/je/Environment;

    invoke-direct {p1, v2, v0}, Lcom/sleepycat/je/Environment;-><init>(Ljava/io/File;Lcom/sleepycat/je/EnvironmentConfig;)V

    iput-object p1, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->environment:Lcom/sleepycat/je/Environment;

    .line 31
    new-instance p1, Lcom/sleepycat/je/DatabaseConfig;

    invoke-direct {p1}, Lcom/sleepycat/je/DatabaseConfig;-><init>()V

    iput-object p1, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->dbConfig:Lcom/sleepycat/je/DatabaseConfig;

    .line 32
    iget-object p1, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->dbConfig:Lcom/sleepycat/je/DatabaseConfig;

    invoke-virtual {p1, v1}, Lcom/sleepycat/je/DatabaseConfig;->setAllowCreate(Z)Lcom/sleepycat/je/DatabaseConfig;

    return-void
.end method


# virtual methods
.method public addKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    if-nez p2, :cond_2

    const-string p2, ""

    .line 73
    :cond_2
    iget-object v1, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->mappedKeySet:Ljava/util/Map;

    monitor-enter v1

    .line 74
    :try_start_0
    iget-object v2, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->mappedKeySet:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    if-nez v2, :cond_3

    .line 76
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 77
    iget-object v3, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->mappedKeySet:Ljava/util/Map;

    invoke-interface {v3, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    :cond_3
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 82
    monitor-enter v2

    .line 83
    :try_start_1
    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sleepycat/je/Database;

    const/4 v3, 0x0

    if-nez v1, :cond_4

    .line 85
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 86
    iget-object v1, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->environment:Lcom/sleepycat/je/Environment;

    iget-object v4, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->dbConfig:Lcom/sleepycat/je/DatabaseConfig;

    invoke-virtual {v1, v3, p1, v4}, Lcom/sleepycat/je/Environment;->openDatabase(Lcom/sleepycat/je/Transaction;Ljava/lang/String;Lcom/sleepycat/je/DatabaseConfig;)Lcom/sleepycat/je/Database;

    move-result-object v1

    .line 87
    invoke-interface {v2, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    :cond_4
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 91
    new-instance p1, Lcom/sleepycat/je/DatabaseEntry;

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/sleepycat/je/DatabaseEntry;-><init>([B)V

    .line 92
    new-instance p2, Lcom/sleepycat/je/DatabaseEntry;

    invoke-direct {p2}, Lcom/sleepycat/je/DatabaseEntry;-><init>()V

    .line 93
    sget-object v2, Lcom/sleepycat/je/LockMode;->DEFAULT:Lcom/sleepycat/je/LockMode;

    invoke-virtual {v1, v3, p1, p2, v2}, Lcom/sleepycat/je/Database;->get(Lcom/sleepycat/je/Transaction;Lcom/sleepycat/je/DatabaseEntry;Lcom/sleepycat/je/DatabaseEntry;Lcom/sleepycat/je/LockMode;)Lcom/sleepycat/je/OperationStatus;

    .line 94
    invoke-virtual {p2}, Lcom/sleepycat/je/DatabaseEntry;->getData()[B

    move-result-object p2

    if-eqz p2, :cond_5

    return v0

    .line 97
    :cond_5
    new-instance p2, Lcom/sleepycat/je/DatabaseEntry;

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/sleepycat/je/DatabaseEntry;-><init>([B)V

    .line 98
    invoke-virtual {v1, v3, p1, p2}, Lcom/sleepycat/je/Database;->put(Lcom/sleepycat/je/Transaction;Lcom/sleepycat/je/DatabaseEntry;Lcom/sleepycat/je/DatabaseEntry;)Lcom/sleepycat/je/OperationStatus;

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    .line 89
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    .line 80
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->mappedKeySet:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 39
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sleepycat/je/Database;

    .line 40
    invoke-virtual {v2}, Lcom/sleepycat/je/Database;->close()V

    goto :goto_0

    .line 43
    :cond_1
    iget-object v0, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->mappedKeySet:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 44
    iget-object v0, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->environment:Lcom/sleepycat/je/Environment;

    if-eqz v0, :cond_2

    .line 45
    invoke-virtual {v0}, Lcom/sleepycat/je/Environment;->close()V

    :cond_2
    return-void
.end method

.method public permit(Lorg/zbus/net/http/Message;)Z
    .locals 3

    .line 51
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getKey()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 54
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v2

    .line 55
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getKeyGroup()Ljava/lang/String;

    move-result-object p1

    .line 56
    invoke-virtual {p0, v2, p1, v0}, Lorg/zbus/mq/server/filter/PersistMqFilter;->addKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public removeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 6

    if-nez p1, :cond_0

    const-string p1, ""

    .line 110
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->mappedKeySet:Ljava/util/Map;

    monitor-enter v0

    .line 111
    :try_start_0
    iget-object v1, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->mappedKeySet:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 113
    monitor-exit v0

    return v2

    :cond_1
    const/4 v3, 0x0

    if-nez p2, :cond_3

    if-nez p3, :cond_3

    .line 117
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

    check-cast p3, Lcom/sleepycat/je/Database;

    int-to-long v1, v2

    .line 118
    invoke-virtual {p3}, Lcom/sleepycat/je/Database;->count()J

    move-result-wide v4

    add-long/2addr v1, v4

    long-to-int v2, v1

    .line 119
    invoke-virtual {p3}, Lcom/sleepycat/je/Database;->getDatabaseName()Ljava/lang/String;

    move-result-object v1

    .line 120
    invoke-virtual {p3}, Lcom/sleepycat/je/Database;->close()V

    .line 121
    iget-object p3, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->environment:Lcom/sleepycat/je/Environment;

    invoke-virtual {p3, v3, v1}, Lcom/sleepycat/je/Environment;->removeDatabase(Lcom/sleepycat/je/Transaction;Ljava/lang/String;)V

    goto :goto_0

    .line 123
    :cond_2
    iget-object p2, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->mappedKeySet:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    monitor-exit v0

    return v2

    .line 126
    :cond_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_4

    const-string p2, ""

    .line 132
    :cond_4
    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sleepycat/je/Database;

    if-nez p1, :cond_5

    return v2

    :cond_5
    if-nez p3, :cond_7

    .line 136
    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sleepycat/je/Database;

    if-nez p1, :cond_6

    return v2

    .line 138
    :cond_6
    invoke-virtual {p1}, Lcom/sleepycat/je/Database;->count()J

    move-result-wide p2

    long-to-int p3, p2

    .line 140
    invoke-virtual {p1}, Lcom/sleepycat/je/Database;->getDatabaseName()Ljava/lang/String;

    move-result-object p2

    .line 141
    invoke-virtual {p1}, Lcom/sleepycat/je/Database;->close()V

    .line 142
    iget-object p1, p0, Lorg/zbus/mq/server/filter/PersistMqFilter;->environment:Lcom/sleepycat/je/Environment;

    invoke-virtual {p1, v3, p2}, Lcom/sleepycat/je/Environment;->removeDatabase(Lcom/sleepycat/je/Transaction;Ljava/lang/String;)V

    return p3

    .line 145
    :cond_7
    new-instance p2, Lcom/sleepycat/je/DatabaseEntry;

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/sleepycat/je/DatabaseEntry;-><init>([B)V

    .line 146
    new-instance p3, Lcom/sleepycat/je/DatabaseEntry;

    invoke-direct {p3}, Lcom/sleepycat/je/DatabaseEntry;-><init>()V

    .line 147
    sget-object v0, Lcom/sleepycat/je/LockMode;->DEFAULT:Lcom/sleepycat/je/LockMode;

    invoke-virtual {p1, v3, p2, p3, v0}, Lcom/sleepycat/je/Database;->get(Lcom/sleepycat/je/Transaction;Lcom/sleepycat/je/DatabaseEntry;Lcom/sleepycat/je/DatabaseEntry;Lcom/sleepycat/je/LockMode;)Lcom/sleepycat/je/OperationStatus;

    .line 148
    invoke-virtual {p3}, Lcom/sleepycat/je/DatabaseEntry;->getData()[B

    move-result-object p3

    if-nez p3, :cond_8

    return v2

    .line 151
    :cond_8
    invoke-virtual {p1, v3, p2}, Lcom/sleepycat/je/Database;->removeSequence(Lcom/sleepycat/je/Transaction;Lcom/sleepycat/je/DatabaseEntry;)V

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    .line 126
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
