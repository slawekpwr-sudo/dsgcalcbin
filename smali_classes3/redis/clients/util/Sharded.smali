.class public Lredis/clients/util/Sharded;
.super Ljava/lang/Object;
.source "Sharded.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        "S:",
        "Lredis/clients/util/ShardInfo<",
        "TR;>;>",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final DEFAULT_KEY_TAG_PATTERN:Ljava/util/regex/Pattern;

.field public static final DEFAULT_WEIGHT:I = 0x1


# instance fields
.field private final algo:Lredis/clients/util/Hashing;

.field private nodes:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Long;",
            "TS;>;"
        }
    .end annotation
.end field

.field private final resources:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lredis/clients/util/ShardInfo<",
            "TR;>;TR;>;"
        }
    .end annotation
.end field

.field private tagPattern:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "\\{(.+?)\\}"

    .line 27
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lredis/clients/util/Sharded;->DEFAULT_KEY_TAG_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TS;>;)V"
        }
    .end annotation

    .line 30
    sget-object v0, Lredis/clients/util/Hashing;->MURMUR_HASH:Lredis/clients/util/Hashing;

    invoke-direct {p0, p1, v0}, Lredis/clients/util/Sharded;-><init>(Ljava/util/List;Lredis/clients/util/Hashing;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/regex/Pattern;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TS;>;",
            "Ljava/util/regex/Pattern;",
            ")V"
        }
    .end annotation

    .line 40
    sget-object v0, Lredis/clients/util/Hashing;->MURMUR_HASH:Lredis/clients/util/Hashing;

    invoke-direct {p0, p1, v0, p2}, Lredis/clients/util/Sharded;-><init>(Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lredis/clients/util/Hashing;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TS;>;",
            "Lredis/clients/util/Hashing;",
            ")V"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lredis/clients/util/Sharded;->resources:Ljava/util/Map;

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lredis/clients/util/Sharded;->tagPattern:Ljava/util/regex/Pattern;

    .line 35
    iput-object p2, p0, Lredis/clients/util/Sharded;->algo:Lredis/clients/util/Hashing;

    .line 36
    invoke-direct {p0, p1}, Lredis/clients/util/Sharded;->initialize(Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TS;>;",
            "Lredis/clients/util/Hashing;",
            "Ljava/util/regex/Pattern;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lredis/clients/util/Sharded;->resources:Ljava/util/Map;

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lredis/clients/util/Sharded;->tagPattern:Ljava/util/regex/Pattern;

    .line 46
    iput-object p2, p0, Lredis/clients/util/Sharded;->algo:Lredis/clients/util/Hashing;

    .line 47
    iput-object p3, p0, Lredis/clients/util/Sharded;->tagPattern:Ljava/util/regex/Pattern;

    .line 48
    invoke-direct {p0, p1}, Lredis/clients/util/Sharded;->initialize(Ljava/util/List;)V

    return-void
.end method

.method private initialize(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TS;>;)V"
        }
    .end annotation

    .line 52
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lredis/clients/util/Sharded;->nodes:Ljava/util/TreeMap;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 54
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_2

    .line 55
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/util/ShardInfo;

    .line 56
    invoke-virtual {v2}, Lredis/clients/util/ShardInfo;->getName()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2}, Lredis/clients/util/ShardInfo;->getWeight()I

    move-result v4

    mul-int/lit16 v4, v4, 0xa0

    if-ge v3, v4, :cond_1

    .line 57
    iget-object v4, p0, Lredis/clients/util/Sharded;->nodes:Ljava/util/TreeMap;

    iget-object v5, p0, Lredis/clients/util/Sharded;->algo:Lredis/clients/util/Hashing;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SHARD-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "-NODE-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lredis/clients/util/Hashing;->hash(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 59
    :goto_2
    invoke-virtual {v2}, Lredis/clients/util/ShardInfo;->getWeight()I

    move-result v4

    mul-int/lit16 v4, v4, 0xa0

    if-ge v3, v4, :cond_1

    .line 60
    iget-object v4, p0, Lredis/clients/util/Sharded;->nodes:Ljava/util/TreeMap;

    iget-object v5, p0, Lredis/clients/util/Sharded;->algo:Lredis/clients/util/Hashing;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lredis/clients/util/ShardInfo;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "*"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lredis/clients/util/ShardInfo;->getWeight()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lredis/clients/util/Hashing;->hash(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 62
    :cond_1
    iget-object v3, p0, Lredis/clients/util/Sharded;->resources:Ljava/util/Map;

    invoke-virtual {v2}, Lredis/clients/util/ShardInfo;->createResource()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public getAllShardInfo()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TS;>;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lredis/clients/util/Sharded;->nodes:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getAllShards()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TR;>;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lredis/clients/util/Sharded;->resources:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getKeyTag(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 93
    iget-object v0, p0, Lredis/clients/util/Sharded;->tagPattern:Ljava/util/regex/Pattern;

    if-eqz v0, :cond_0

    .line 94
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public getShard(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TR;"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lredis/clients/util/Sharded;->resources:Ljava/util/Map;

    invoke-virtual {p0, p1}, Lredis/clients/util/Sharded;->getShardInfo(Ljava/lang/String;)Lredis/clients/util/ShardInfo;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getShard([B)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TR;"
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lredis/clients/util/Sharded;->resources:Ljava/util/Map;

    invoke-virtual {p0, p1}, Lredis/clients/util/Sharded;->getShardInfo([B)Lredis/clients/util/ShardInfo;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getShardInfo(Ljava/lang/String;)Lredis/clients/util/ShardInfo;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TS;"
        }
    .end annotation

    .line 83
    invoke-virtual {p0, p1}, Lredis/clients/util/Sharded;->getKeyTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/util/Sharded;->getShardInfo([B)Lredis/clients/util/ShardInfo;

    move-result-object p1

    return-object p1
.end method

.method public getShardInfo([B)Lredis/clients/util/ShardInfo;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TS;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lredis/clients/util/Sharded;->nodes:Ljava/util/TreeMap;

    iget-object v1, p0, Lredis/clients/util/Sharded;->algo:Lredis/clients/util/Hashing;

    invoke-interface {v1, p1}, Lredis/clients/util/Hashing;->hash([B)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/TreeMap;->tailMap(Ljava/lang/Object;)Ljava/util/SortedMap;

    move-result-object p1

    .line 76
    invoke-interface {p1}, Ljava/util/SortedMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    iget-object p1, p0, Lredis/clients/util/Sharded;->nodes:Ljava/util/TreeMap;

    invoke-virtual {p1}, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/util/ShardInfo;

    return-object p1

    .line 79
    :cond_0
    invoke-interface {p1}, Ljava/util/SortedMap;->firstKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/SortedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/util/ShardInfo;

    return-object p1
.end method
