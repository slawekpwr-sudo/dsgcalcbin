.class public Lorg/zbus/broker/ha/ServerEntryTable;
.super Ljava/lang/Object;
.source "ServerEntryTable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/broker/ha/ServerEntryTable$ServerList;
    }
.end annotation


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private entry2ServerList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/broker/ha/ServerEntryTable$ServerList;",
            ">;"
        }
    .end annotation
.end field

.field private server2EntryList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lorg/zbus/broker/ha/ServerEntry;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    const-class v0, Lorg/zbus/broker/ha/ServerEntryTable;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/broker/ha/ServerEntryTable;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->entry2ServerList:Ljava/util/Map;

    .line 45
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 40
    sget-object v0, Lorg/zbus/broker/ha/ServerEntryTable;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method

.method public static unpack(Ljava/lang/String;)Lorg/zbus/broker/ha/ServerEntryTable;
    .locals 8

    .line 193
    new-instance v0, Lorg/zbus/broker/ha/ServerEntryTable;

    invoke-direct {v0}, Lorg/zbus/broker/ha/ServerEntryTable;-><init>()V

    const-string v1, "\r\n"

    .line 194
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 195
    array-length v1, p0

    if-lez v1, :cond_4

    const/4 v1, 0x0

    .line 196
    aget-object v2, p0, v1

    const-string v3, "[\n]"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 197
    array-length v4, v2

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v2, v5

    .line 198
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 199
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_0

    goto :goto_1

    .line 200
    :cond_0
    invoke-virtual {v0, v6}, Lorg/zbus/broker/ha/ServerEntryTable;->addServer(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 202
    :cond_1
    array-length v2, p0

    const/4 v4, 0x1

    if-le v2, v4, :cond_4

    .line 203
    aget-object p0, p0, v4

    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 204
    array-length v2, p0

    :goto_2
    if-ge v1, v2, :cond_4

    aget-object v3, p0, v1

    .line 205
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 206
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_3

    .line 207
    :cond_2
    invoke-static {v3}, Lorg/zbus/broker/ha/ServerEntry;->unpack(Ljava/lang/String;)Lorg/zbus/broker/ha/ServerEntry;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 209
    invoke-virtual {v0, v3}, Lorg/zbus/broker/ha/ServerEntryTable;->updateServerEntry(Lorg/zbus/broker/ha/ServerEntry;)V

    :cond_3
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    return-object v0
.end method


# virtual methods
.method public addServer(Ljava/lang/String;)V
    .locals 3

    .line 106
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    monitor-enter v0

    .line 107
    :try_start_0
    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 109
    :cond_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 110
    iget-object v2, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public dump()V
    .locals 9

    .line 48
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "===============ServerEntryTable(%s)===============\n"

    invoke-virtual {v0, v3, v2}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 49
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->entry2ServerList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 50
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 51
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 52
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-array v5, v1, [Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v5, v4

    const-string v6, "%s\n"

    invoke-virtual {v3, v6, v5}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 53
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;

    .line 54
    monitor-enter v2

    .line 55
    :try_start_0
    invoke-virtual {v2}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/zbus/broker/ha/ServerEntry;

    .line 56
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "  %s\n"

    new-array v8, v1, [Ljava/lang/Object;

    aput-object v5, v8, v4

    invoke-virtual {v6, v7, v8}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    goto :goto_1

    .line 58
    :cond_0
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 60
    :cond_1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "----------------------------------------------------------------------------"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 61
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 62
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-array v5, v1, [Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v5, v4

    const-string v6, "Server: %s\n"

    invoke-virtual {v3, v6, v5}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 63
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/zbus/broker/ha/ServerEntry;

    .line 64
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-array v6, v1, [Ljava/lang/Object;

    aput-object v3, v6, v4

    const-string v3, "  %s\n"

    invoke-virtual {v5, v3, v6}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    goto :goto_2

    .line 67
    :cond_3
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->println()V

    return-void
.end method

.method public getServerList(Ljava/lang/String;)Lorg/zbus/broker/ha/ServerEntryTable$ServerList;
    .locals 1

    .line 71
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->entry2ServerList:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;

    return-object p1
.end method

.method public isNewServer(Ljava/lang/String;)Z
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public isNewServer(Lorg/zbus/broker/ha/ServerEntry;)Z
    .locals 0

    .line 79
    iget-object p1, p1, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/zbus/broker/ha/ServerEntryTable;->isNewServer(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public pack()Ljava/lang/String;
    .locals 6

    .line 176
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 177
    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "\n"

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 178
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string v1, "\r\n"

    .line 180
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    .line 182
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/zbus/broker/ha/ServerEntry;

    .line 183
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Lorg/zbus/broker/ha/ServerEntry;->pack()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 186
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 187
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 189
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public removeServer(Ljava/lang/String;)V
    .locals 5

    .line 115
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    monitor-enter v0

    .line 116
    :try_start_0
    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 119
    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable;->entry2ServerList:Ljava/util/Map;

    monitor-enter v1

    .line 120
    :try_start_1
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->entry2ServerList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 121
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 122
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 123
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;

    .line 124
    monitor-enter v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 125
    :try_start_2
    invoke-virtual {v2}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 126
    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 127
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/zbus/broker/ha/ServerEntry;

    .line 128
    iget-object v4, v4, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 129
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 132
    :cond_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 133
    :try_start_3
    invoke-virtual {v2}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 134
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 132
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw p1

    .line 137
    :cond_3
    monitor-exit v1

    return-void

    :catchall_1
    move-exception p1

    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1

    :catchall_2
    move-exception p1

    .line 117
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p1
.end method

.method public removeServerEntry(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_7

    if-nez p2, :cond_0

    goto :goto_2

    .line 143
    :cond_0
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->entry2ServerList:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;

    if-nez v0, :cond_1

    return-void

    .line 146
    :cond_1
    monitor-enter v0

    .line 147
    :try_start_0
    invoke-virtual {v0}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 148
    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 149
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/broker/ha/ServerEntry;

    .line 150
    iget-object v2, v2, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 151
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 154
    :cond_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 157
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_4

    return-void

    .line 160
    :cond_4
    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    monitor-enter v1

    .line 161
    :try_start_1
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 162
    :cond_5
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 163
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/broker/ha/ServerEntry;

    .line 164
    iget-object v0, v0, Lorg/zbus/broker/ha/ServerEntry;->entryId:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 165
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 168
    :cond_6
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    .line 154
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1

    :cond_7
    :goto_2
    return-void
.end method

.method public serverSet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 172
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public updateServerEntry(Lorg/zbus/broker/ha/ServerEntry;)V
    .locals 4

    .line 83
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable;->entry2ServerList:Ljava/util/Map;

    monitor-enter v0

    .line 84
    :try_start_0
    iget-object v1, p1, Lorg/zbus/broker/ha/ServerEntry;->entryId:Ljava/lang/String;

    .line 85
    iget-object v2, p0, Lorg/zbus/broker/ha/ServerEntryTable;->entry2ServerList:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;

    if-nez v2, :cond_0

    .line 87
    new-instance v2, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;

    invoke-direct {v2, v1}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;-><init>(Ljava/lang/String;)V

    .line 88
    iget-object v3, p0, Lorg/zbus/broker/ha/ServerEntryTable;->entry2ServerList:Ljava/util/Map;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    :cond_0
    invoke-virtual {v2, p1}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->updateServerEntry(Lorg/zbus/broker/ha/ServerEntry;)V

    .line 91
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 93
    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    monitor-enter v1

    .line 94
    :try_start_1
    iget-object v0, p1, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    .line 95
    iget-object v2, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    if-nez v2, :cond_1

    .line 97
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-static {v2}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 98
    iget-object v3, p0, Lorg/zbus/broker/ha/ServerEntryTable;->server2EntryList:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    :cond_1
    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 101
    invoke-interface {v2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 102
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    .line 91
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method
