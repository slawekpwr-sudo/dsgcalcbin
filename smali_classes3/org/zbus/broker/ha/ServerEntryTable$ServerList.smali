.class public Lorg/zbus/broker/ha/ServerEntryTable$ServerList;
.super Ljava/lang/Object;
.source "ServerEntryTable.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/broker/ha/ServerEntryTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ServerList"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/broker/ha/ServerEntryTable$ServerList$MsgFirstComparator;,
        Lorg/zbus/broker/ha/ServerEntryTable$ServerList$ConsumerFirstComparator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/zbus/broker/ha/ServerEntry;",
        ">;"
    }
.end annotation


# static fields
.field private static final consumerFirst:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/zbus/broker/ha/ServerEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static final msgFirst:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/zbus/broker/ha/ServerEntry;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private consumerFirstList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zbus/broker/ha/ServerEntry;",
            ">;"
        }
    .end annotation
.end field

.field public final entryId:Ljava/lang/String;

.field private msgFirstList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zbus/broker/ha/ServerEntry;",
            ">;"
        }
    .end annotation
.end field

.field private serverTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/broker/ha/ServerEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 224
    new-instance v0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList$ConsumerFirstComparator;

    invoke-direct {v0}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList$ConsumerFirstComparator;-><init>()V

    sput-object v0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirst:Ljava/util/Comparator;

    .line 225
    new-instance v0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList$MsgFirstComparator;

    invoke-direct {v0}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList$MsgFirstComparator;-><init>()V

    sput-object v0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->msgFirst:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->serverTable:Ljava/util/Map;

    .line 221
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    .line 222
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->msgFirstList:Ljava/util/List;

    .line 228
    iput-object p1, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->entryId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public activeServerCountWithConsumerFirst()I
    .locals 4

    .line 284
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    monitor-enter v0

    const/4 v1, 0x0

    .line 286
    :try_start_0
    iget-object v2, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 287
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 288
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/zbus/broker/ha/ServerEntry;

    .line 289
    iget v3, v3, Lorg/zbus/broker/ha/ServerEntry;->consumerCount:I

    if-lez v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    .line 292
    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 294
    :cond_2
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 295
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getMode()I
    .locals 2

    .line 232
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 233
    :cond_0
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/broker/ha/ServerEntry;

    iget v0, v0, Lorg/zbus/broker/ha/ServerEntry;->mode:I

    return v0
.end method

.method public getServerEntry(I)Lorg/zbus/broker/ha/ServerEntry;
    .locals 1

    .line 280
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/broker/ha/ServerEntry;

    return-object p1
.end method

.method public getServerEntryWithMostMsgs()Lorg/zbus/broker/ha/ServerEntry;
    .locals 2

    .line 276
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->msgFirstList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/broker/ha/ServerEntry;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 303
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/zbus/broker/ha/ServerEntry;",
            ">;"
        }
    .end annotation

    .line 299
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public removeServer(Ljava/lang/String;)V
    .locals 3

    .line 253
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->serverTable:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    monitor-enter v0

    .line 256
    :try_start_0
    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 257
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 258
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/broker/ha/ServerEntry;

    .line 259
    iget-object v2, v2, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 260
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 263
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 264
    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->msgFirstList:Ljava/util/List;

    monitor-enter v1

    .line 265
    :try_start_1
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->msgFirstList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 266
    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 267
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/broker/ha/ServerEntry;

    .line 268
    iget-object v2, v2, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 269
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 272
    :cond_3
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

    .line 263
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public updateServerEntry(Lorg/zbus/broker/ha/ServerEntry;)V
    .locals 3

    .line 237
    iget-object v0, p1, Lorg/zbus/broker/ha/ServerEntry;->entryId:Ljava/lang/String;

    iget-object v1, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->entryId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 239
    :cond_0
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->serverTable:Ljava/util/Map;

    iget-object v1, p1, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 241
    invoke-static {}, Lorg/zbus/broker/ha/ServerEntryTable;->access$000()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "Added: %s"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 243
    :cond_1
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->msgFirstList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 245
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    iget-object v0, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->msgFirstList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 248
    iget-object p1, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirstList:Ljava/util/List;

    sget-object v0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->consumerFirst:Ljava/util/Comparator;

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 249
    iget-object p1, p0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->msgFirstList:Ljava/util/List;

    sget-object v0, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->msgFirst:Ljava/util/Comparator;

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method
