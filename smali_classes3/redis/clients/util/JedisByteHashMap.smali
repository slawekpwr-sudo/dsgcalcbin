.class public Lredis/clients/util/JedisByteHashMap;
.super Ljava/lang/Object;
.source "JedisByteHashMap.java"

# interfaces
.implements Ljava/util/Map;
.implements Ljava/lang/Cloneable;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lredis/clients/util/JedisByteHashMap$JedisByteEntry;,
        Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map<",
        "[B[B>;",
        "Ljava/lang/Cloneable;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x60bf7fe35969afd8L


# instance fields
.field private transient internalMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 17
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 2

    .line 21
    instance-of v0, p1, [B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    new-instance v1, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;

    check-cast p1, [B

    check-cast p1, [B

    invoke-direct {v1, p1}, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;-><init>([B)V

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 22
    :cond_0
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .locals 1

    .line 26
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public entrySet()Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "[B[B>;>;"
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 31
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 32
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 33
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 34
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 35
    new-instance v3, Lredis/clients/util/JedisByteHashMap$JedisByteEntry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;

    invoke-static {v4}, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;->access$000(Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;)[B

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-direct {v3, v4, v2}, Lredis/clients/util/JedisByteHashMap$JedisByteEntry;-><init>([B[B)V

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 12
    invoke-virtual {p0, p1}, Lredis/clients/util/JedisByteHashMap;->get(Ljava/lang/Object;)[B

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/Object;)[B
    .locals 2

    .line 41
    instance-of v0, p1, [B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    new-instance v1, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;

    check-cast p1, [B

    check-cast p1, [B

    invoke-direct {v1, p1}, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;-><init>([B)V

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1

    .line 42
    :cond_0
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public isEmpty()Z
    .locals 1

    .line 46
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public keySet()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 50
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 51
    iget-object v1, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 52
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 53
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;

    invoke-static {v2}, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;->access$000(Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;)[B

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 12
    check-cast p1, [B

    check-cast p2, [B

    invoke-virtual {p0, p1, p2}, Lredis/clients/util/JedisByteHashMap;->put([B[B)[B

    move-result-object p1

    return-object p1
.end method

.method public put([B[B)[B
    .locals 2

    .line 59
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    new-instance v1, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;

    invoke-direct {v1, p1}, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;-><init>([B)V

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public putAll(Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+[B+[B>;)V"
        }
    .end annotation

    .line 64
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 65
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 67
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 68
    iget-object v1, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    new-instance v2, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-direct {v2, v3}, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;-><init>([B)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 12
    invoke-virtual {p0, p1}, Lredis/clients/util/JedisByteHashMap;->remove(Ljava/lang/Object;)[B

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)[B
    .locals 2

    .line 73
    instance-of v0, p1, [B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    new-instance v1, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;

    check-cast p1, [B

    check-cast p1, [B

    invoke-direct {v1, p1}, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;-><init>([B)V

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1

    .line 74
    :cond_0
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 78
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public values()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "[B>;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap;->internalMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method
