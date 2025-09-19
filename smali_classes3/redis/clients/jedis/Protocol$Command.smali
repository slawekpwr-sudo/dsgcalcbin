.class public final enum Lredis/clients/jedis/Protocol$Command;
.super Ljava/lang/Enum;
.source "Protocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lredis/clients/jedis/Protocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Command"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lredis/clients/jedis/Protocol$Command;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lredis/clients/jedis/Protocol$Command;

.field public static final enum APPEND:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ASKING:Lredis/clients/jedis/Protocol$Command;

.field public static final enum AUTH:Lredis/clients/jedis/Protocol$Command;

.field public static final enum BGREWRITEAOF:Lredis/clients/jedis/Protocol$Command;

.field public static final enum BGSAVE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum BITCOUNT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum BITFIELD:Lredis/clients/jedis/Protocol$Command;

.field public static final enum BITOP:Lredis/clients/jedis/Protocol$Command;

.field public static final enum BITPOS:Lredis/clients/jedis/Protocol$Command;

.field public static final enum BLPOP:Lredis/clients/jedis/Protocol$Command;

.field public static final enum BRPOP:Lredis/clients/jedis/Protocol$Command;

.field public static final enum BRPOPLPUSH:Lredis/clients/jedis/Protocol$Command;

.field public static final enum CLIENT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum CLUSTER:Lredis/clients/jedis/Protocol$Command;

.field public static final enum CONFIG:Lredis/clients/jedis/Protocol$Command;

.field public static final enum DBSIZE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum DEBUG:Lredis/clients/jedis/Protocol$Command;

.field public static final enum DECR:Lredis/clients/jedis/Protocol$Command;

.field public static final enum DECRBY:Lredis/clients/jedis/Protocol$Command;

.field public static final enum DEL:Lredis/clients/jedis/Protocol$Command;

.field public static final enum DISCARD:Lredis/clients/jedis/Protocol$Command;

.field public static final enum DUMP:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ECHO:Lredis/clients/jedis/Protocol$Command;

.field public static final enum EVAL:Lredis/clients/jedis/Protocol$Command;

.field public static final enum EVALSHA:Lredis/clients/jedis/Protocol$Command;

.field public static final enum EXEC:Lredis/clients/jedis/Protocol$Command;

.field public static final enum EXISTS:Lredis/clients/jedis/Protocol$Command;

.field public static final enum EXPIRE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum EXPIREAT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum FLUSHALL:Lredis/clients/jedis/Protocol$Command;

.field public static final enum FLUSHDB:Lredis/clients/jedis/Protocol$Command;

.field public static final enum GEOADD:Lredis/clients/jedis/Protocol$Command;

.field public static final enum GEODIST:Lredis/clients/jedis/Protocol$Command;

.field public static final enum GEOHASH:Lredis/clients/jedis/Protocol$Command;

.field public static final enum GEOPOS:Lredis/clients/jedis/Protocol$Command;

.field public static final enum GEORADIUS:Lredis/clients/jedis/Protocol$Command;

.field public static final enum GEORADIUSBYMEMBER:Lredis/clients/jedis/Protocol$Command;

.field public static final enum GET:Lredis/clients/jedis/Protocol$Command;

.field public static final enum GETBIT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum GETRANGE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum GETSET:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HDEL:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HEXISTS:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HGET:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HGETALL:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HINCRBY:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HINCRBYFLOAT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HKEYS:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HLEN:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HMGET:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HMSET:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HSCAN:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HSET:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HSETNX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum HVALS:Lredis/clients/jedis/Protocol$Command;

.field public static final enum INCR:Lredis/clients/jedis/Protocol$Command;

.field public static final enum INCRBY:Lredis/clients/jedis/Protocol$Command;

.field public static final enum INCRBYFLOAT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum INFO:Lredis/clients/jedis/Protocol$Command;

.field public static final enum KEYS:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LASTSAVE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LINDEX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LINSERT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LLEN:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LPOP:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LPUSH:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LPUSHX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LRANGE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LREM:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LSET:Lredis/clients/jedis/Protocol$Command;

.field public static final enum LTRIM:Lredis/clients/jedis/Protocol$Command;

.field public static final enum MGET:Lredis/clients/jedis/Protocol$Command;

.field public static final enum MIGRATE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum MONITOR:Lredis/clients/jedis/Protocol$Command;

.field public static final enum MOVE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum MSET:Lredis/clients/jedis/Protocol$Command;

.field public static final enum MSETNX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum MULTI:Lredis/clients/jedis/Protocol$Command;

.field public static final enum OBJECT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PERSIST:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PEXPIRE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PEXPIREAT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PFADD:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PFCOUNT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PFMERGE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PING:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PSETEX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PTTL:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PUBLISH:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PUBSUB:Lredis/clients/jedis/Protocol$Command;

.field public static final enum PUNSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum QUIT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum RANDOMKEY:Lredis/clients/jedis/Protocol$Command;

.field public static final enum READONLY:Lredis/clients/jedis/Protocol$Command;

.field public static final enum RENAME:Lredis/clients/jedis/Protocol$Command;

.field public static final enum RENAMENX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum RENAMEX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum RESTORE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum RPOP:Lredis/clients/jedis/Protocol$Command;

.field public static final enum RPOPLPUSH:Lredis/clients/jedis/Protocol$Command;

.field public static final enum RPUSH:Lredis/clients/jedis/Protocol$Command;

.field public static final enum RPUSHX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SADD:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SAVE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SCAN:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SCARD:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SCRIPT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SDIFF:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SDIFFSTORE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SELECT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SENTINEL:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SET:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SETBIT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SETEX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SETNX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SETRANGE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SHUTDOWN:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SINTER:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SINTERSTORE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SISMEMBER:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SLAVEOF:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SLOWLOG:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SMEMBERS:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SMOVE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SORT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SPOP:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SRANDMEMBER:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SREM:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SSCAN:Lredis/clients/jedis/Protocol$Command;

.field public static final enum STRLEN:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SUBSTR:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SUNION:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SUNIONSTORE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum SYNC:Lredis/clients/jedis/Protocol$Command;

.field public static final enum TIME:Lredis/clients/jedis/Protocol$Command;

.field public static final enum TTL:Lredis/clients/jedis/Protocol$Command;

.field public static final enum TYPE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum UNSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum UNWATCH:Lredis/clients/jedis/Protocol$Command;

.field public static final enum WAIT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum WATCH:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZADD:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZCARD:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZCOUNT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZINCRBY:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZINTERSTORE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZLEXCOUNT:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZRANGE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZRANK:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZREM:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZREMRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZREMRANGEBYRANK:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZREMRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZREVRANGE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZREVRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZREVRANK:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZSCAN:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZSCORE:Lredis/clients/jedis/Protocol$Command;

.field public static final enum ZUNIONSTORE:Lredis/clients/jedis/Protocol$Command;


# instance fields
.field public final raw:[B


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 238
    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x0

    const-string v2, "PING"

    invoke-direct {v0, v2, v1}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PING:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/4 v2, 0x1

    const-string v3, "SET"

    invoke-direct {v0, v3, v2}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SET:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/4 v3, 0x2

    const-string v4, "GET"

    invoke-direct {v0, v4, v3}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->GET:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/4 v4, 0x3

    const-string v5, "QUIT"

    invoke-direct {v0, v5, v4}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->QUIT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/4 v5, 0x4

    const-string v6, "EXISTS"

    invoke-direct {v0, v6, v5}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->EXISTS:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/4 v6, 0x5

    const-string v7, "DEL"

    invoke-direct {v0, v7, v6}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->DEL:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/4 v7, 0x6

    const-string v8, "TYPE"

    invoke-direct {v0, v8, v7}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->TYPE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/4 v8, 0x7

    const-string v9, "FLUSHDB"

    invoke-direct {v0, v9, v8}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->FLUSHDB:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/16 v9, 0x8

    const-string v10, "KEYS"

    invoke-direct {v0, v10, v9}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->KEYS:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/16 v10, 0x9

    const-string v11, "RANDOMKEY"

    invoke-direct {v0, v11, v10}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->RANDOMKEY:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/16 v11, 0xa

    const-string v12, "RENAME"

    invoke-direct {v0, v12, v11}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->RENAME:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/16 v12, 0xb

    const-string v13, "RENAMENX"

    invoke-direct {v0, v13, v12}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->RENAMENX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/16 v13, 0xc

    const-string v14, "RENAMEX"

    invoke-direct {v0, v14, v13}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->RENAMEX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/16 v14, 0xd

    const-string v15, "DBSIZE"

    invoke-direct {v0, v15, v14}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->DBSIZE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const/16 v15, 0xe

    const-string v14, "EXPIRE"

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->EXPIRE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "EXPIREAT"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->EXPIREAT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "TTL"

    const/16 v15, 0x10

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->TTL:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SELECT"

    const/16 v15, 0x11

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SELECT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "MOVE"

    const/16 v15, 0x12

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->MOVE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "FLUSHALL"

    const/16 v15, 0x13

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->FLUSHALL:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "GETSET"

    const/16 v15, 0x14

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->GETSET:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "MGET"

    const/16 v15, 0x15

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->MGET:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SETNX"

    const/16 v15, 0x16

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SETNX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SETEX"

    const/16 v15, 0x17

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SETEX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "MSET"

    const/16 v15, 0x18

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->MSET:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "MSETNX"

    const/16 v15, 0x19

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->MSETNX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "DECRBY"

    const/16 v15, 0x1a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->DECRBY:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "DECR"

    const/16 v15, 0x1b

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->DECR:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "INCRBY"

    const/16 v15, 0x1c

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->INCRBY:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "INCR"

    const/16 v15, 0x1d

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->INCR:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "APPEND"

    const/16 v15, 0x1e

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->APPEND:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SUBSTR"

    const/16 v15, 0x1f

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SUBSTR:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HSET"

    const/16 v15, 0x20

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HSET:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HGET"

    const/16 v15, 0x21

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HGET:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HSETNX"

    const/16 v15, 0x22

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HSETNX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HMSET"

    const/16 v15, 0x23

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HMSET:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HMGET"

    const/16 v15, 0x24

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HMGET:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HINCRBY"

    const/16 v15, 0x25

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HINCRBY:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HEXISTS"

    const/16 v15, 0x26

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HEXISTS:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HDEL"

    const/16 v15, 0x27

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HDEL:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HLEN"

    const/16 v15, 0x28

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HLEN:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HKEYS"

    const/16 v15, 0x29

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HKEYS:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HVALS"

    const/16 v15, 0x2a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HVALS:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HGETALL"

    const/16 v15, 0x2b

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HGETALL:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "RPUSH"

    const/16 v15, 0x2c

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->RPUSH:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LPUSH"

    const/16 v15, 0x2d

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LPUSH:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LLEN"

    const/16 v15, 0x2e

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LLEN:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LRANGE"

    const/16 v15, 0x2f

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LRANGE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LTRIM"

    const/16 v15, 0x30

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LTRIM:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LINDEX"

    const/16 v15, 0x31

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LINDEX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LSET"

    const/16 v15, 0x32

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LSET:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LREM"

    const/16 v15, 0x33

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LREM:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LPOP"

    const/16 v15, 0x34

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LPOP:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "RPOP"

    const/16 v15, 0x35

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->RPOP:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "RPOPLPUSH"

    const/16 v15, 0x36

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->RPOPLPUSH:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SADD"

    const/16 v15, 0x37

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SADD:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SMEMBERS"

    const/16 v15, 0x38

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SMEMBERS:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SREM"

    const/16 v15, 0x39

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SREM:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SPOP"

    const/16 v15, 0x3a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SPOP:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SMOVE"

    const/16 v15, 0x3b

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SMOVE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SCARD"

    const/16 v15, 0x3c

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SCARD:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SISMEMBER"

    const/16 v15, 0x3d

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SISMEMBER:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SINTER"

    const/16 v15, 0x3e

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SINTER:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SINTERSTORE"

    const/16 v15, 0x3f

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SINTERSTORE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SUNION"

    const/16 v15, 0x40

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SUNION:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SUNIONSTORE"

    const/16 v15, 0x41

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SUNIONSTORE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SDIFF"

    const/16 v15, 0x42

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SDIFF:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SDIFFSTORE"

    const/16 v15, 0x43

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SDIFFSTORE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SRANDMEMBER"

    const/16 v15, 0x44

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SRANDMEMBER:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZADD"

    const/16 v15, 0x45

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZADD:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZRANGE"

    const/16 v15, 0x46

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZREM"

    const/16 v15, 0x47

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZREM:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZINCRBY"

    const/16 v15, 0x48

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZINCRBY:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZRANK"

    const/16 v15, 0x49

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANK:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZREVRANK"

    const/16 v15, 0x4a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANK:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZREVRANGE"

    const/16 v15, 0x4b

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZCARD"

    const/16 v15, 0x4c

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZCARD:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZSCORE"

    const/16 v15, 0x4d

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZSCORE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "MULTI"

    const/16 v15, 0x4e

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->MULTI:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "DISCARD"

    const/16 v15, 0x4f

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->DISCARD:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "EXEC"

    const/16 v15, 0x50

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->EXEC:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "WATCH"

    const/16 v15, 0x51

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->WATCH:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "UNWATCH"

    const/16 v15, 0x52

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->UNWATCH:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SORT"

    const/16 v15, 0x53

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SORT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "BLPOP"

    const/16 v15, 0x54

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->BLPOP:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "BRPOP"

    const/16 v15, 0x55

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->BRPOP:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "AUTH"

    const/16 v15, 0x56

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->AUTH:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SUBSCRIBE"

    const/16 v15, 0x57

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PUBLISH"

    const/16 v15, 0x58

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PUBLISH:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "UNSUBSCRIBE"

    const/16 v15, 0x59

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->UNSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PSUBSCRIBE"

    const/16 v15, 0x5a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PUNSUBSCRIBE"

    const/16 v15, 0x5b

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PUNSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PUBSUB"

    const/16 v15, 0x5c

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PUBSUB:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZCOUNT"

    const/16 v15, 0x5d

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZCOUNT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZRANGEBYSCORE"

    const/16 v15, 0x5e

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZREVRANGEBYSCORE"

    const/16 v15, 0x5f

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZREMRANGEBYRANK"

    const/16 v15, 0x60

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZREMRANGEBYRANK:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZREMRANGEBYSCORE"

    const/16 v15, 0x61

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZREMRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZUNIONSTORE"

    const/16 v15, 0x62

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZUNIONSTORE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZINTERSTORE"

    const/16 v15, 0x63

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZINTERSTORE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZLEXCOUNT"

    const/16 v15, 0x64

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZLEXCOUNT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZRANGEBYLEX"

    const/16 v15, 0x65

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZREVRANGEBYLEX"

    const/16 v15, 0x66

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZREMRANGEBYLEX"

    const/16 v15, 0x67

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZREMRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SAVE"

    const/16 v15, 0x68

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SAVE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "BGSAVE"

    const/16 v15, 0x69

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->BGSAVE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "BGREWRITEAOF"

    const/16 v15, 0x6a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->BGREWRITEAOF:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LASTSAVE"

    const/16 v15, 0x6b

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LASTSAVE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SHUTDOWN"

    const/16 v15, 0x6c

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SHUTDOWN:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "INFO"

    const/16 v15, 0x6d

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->INFO:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "MONITOR"

    const/16 v15, 0x6e

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->MONITOR:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SLAVEOF"

    const/16 v15, 0x6f

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SLAVEOF:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "CONFIG"

    const/16 v15, 0x70

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->CONFIG:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "STRLEN"

    const/16 v15, 0x71

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->STRLEN:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SYNC"

    const/16 v15, 0x72

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SYNC:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LPUSHX"

    const/16 v15, 0x73

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LPUSHX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PERSIST"

    const/16 v15, 0x74

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PERSIST:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "RPUSHX"

    const/16 v15, 0x75

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->RPUSHX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ECHO"

    const/16 v15, 0x76

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ECHO:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "LINSERT"

    const/16 v15, 0x77

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->LINSERT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "DEBUG"

    const/16 v15, 0x78

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->DEBUG:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "BRPOPLPUSH"

    const/16 v15, 0x79

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->BRPOPLPUSH:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SETBIT"

    const/16 v15, 0x7a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SETBIT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "GETBIT"

    const/16 v15, 0x7b

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->GETBIT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "BITPOS"

    const/16 v15, 0x7c

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->BITPOS:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SETRANGE"

    const/16 v15, 0x7d

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SETRANGE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "GETRANGE"

    const/16 v15, 0x7e

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->GETRANGE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "EVAL"

    const/16 v15, 0x7f

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->EVAL:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "EVALSHA"

    const/16 v15, 0x80

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->EVALSHA:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SCRIPT"

    const/16 v15, 0x81

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SCRIPT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SLOWLOG"

    const/16 v15, 0x82

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SLOWLOG:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "OBJECT"

    const/16 v15, 0x83

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->OBJECT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "BITCOUNT"

    const/16 v15, 0x84

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->BITCOUNT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "BITOP"

    const/16 v15, 0x85

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->BITOP:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SENTINEL"

    const/16 v15, 0x86

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SENTINEL:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "DUMP"

    const/16 v15, 0x87

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->DUMP:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "RESTORE"

    const/16 v15, 0x88

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->RESTORE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PEXPIRE"

    const/16 v15, 0x89

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PEXPIRE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PEXPIREAT"

    const/16 v15, 0x8a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PEXPIREAT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PTTL"

    const/16 v15, 0x8b

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PTTL:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "INCRBYFLOAT"

    const/16 v15, 0x8c

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->INCRBYFLOAT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PSETEX"

    const/16 v15, 0x8d

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PSETEX:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "CLIENT"

    const/16 v15, 0x8e

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->CLIENT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "TIME"

    const/16 v15, 0x8f

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->TIME:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "MIGRATE"

    const/16 v15, 0x90

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->MIGRATE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HINCRBYFLOAT"

    const/16 v15, 0x91

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HINCRBYFLOAT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SCAN"

    const/16 v15, 0x92

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SCAN:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "HSCAN"

    const/16 v15, 0x93

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->HSCAN:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "SSCAN"

    const/16 v15, 0x94

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->SSCAN:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ZSCAN"

    const/16 v15, 0x95

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ZSCAN:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "WAIT"

    const/16 v15, 0x96

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->WAIT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "CLUSTER"

    const/16 v15, 0x97

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->CLUSTER:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "ASKING"

    const/16 v15, 0x98

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->ASKING:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PFADD"

    const/16 v15, 0x99

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PFADD:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PFCOUNT"

    const/16 v15, 0x9a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PFCOUNT:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "PFMERGE"

    const/16 v15, 0x9b

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->PFMERGE:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "READONLY"

    const/16 v15, 0x9c

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->READONLY:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "GEOADD"

    const/16 v15, 0x9d

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->GEOADD:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "GEODIST"

    const/16 v15, 0x9e

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->GEODIST:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "GEOHASH"

    const/16 v15, 0x9f

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->GEOHASH:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "GEOPOS"

    const/16 v15, 0xa0

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->GEOPOS:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "GEORADIUS"

    const/16 v15, 0xa1

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->GEORADIUS:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "GEORADIUSBYMEMBER"

    const/16 v15, 0xa2

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->GEORADIUSBYMEMBER:Lredis/clients/jedis/Protocol$Command;

    new-instance v0, Lredis/clients/jedis/Protocol$Command;

    const-string v14, "BITFIELD"

    const/16 v15, 0xa3

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->BITFIELD:Lredis/clients/jedis/Protocol$Command;

    const/16 v0, 0xa4

    new-array v0, v0, [Lredis/clients/jedis/Protocol$Command;

    .line 237
    sget-object v14, Lredis/clients/jedis/Protocol$Command;->PING:Lredis/clients/jedis/Protocol$Command;

    aput-object v14, v0, v1

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SET:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GET:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v3

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->QUIT:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v4

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->EXISTS:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v5

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->DEL:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v6

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->TYPE:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v7

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->FLUSHDB:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v8

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->KEYS:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v9

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->RANDOMKEY:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v10

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->RENAME:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v11

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->RENAMENX:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v12

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->RENAMEX:Lredis/clients/jedis/Protocol$Command;

    aput-object v1, v0, v13

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->DBSIZE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->EXPIRE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->EXPIREAT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->TTL:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SELECT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->MOVE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->FLUSHALL:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GETSET:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->MGET:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SETNX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x16

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SETEX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x17

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->MSET:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x18

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->MSETNX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x19

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->DECRBY:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->DECR:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->INCRBY:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->INCR:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->APPEND:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SUBSTR:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HSET:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x20

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HGET:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x21

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HSETNX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x22

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HMSET:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x23

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HMGET:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x24

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HINCRBY:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x25

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HEXISTS:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x26

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HDEL:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x27

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HLEN:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x28

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HKEYS:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x29

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HVALS:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x2a

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HGETALL:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x2b

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->RPUSH:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x2c

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LPUSH:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x2d

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LLEN:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x2e

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LRANGE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x2f

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LTRIM:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x30

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LINDEX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x31

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LSET:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x32

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LREM:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x33

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LPOP:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x34

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->RPOP:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x35

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->RPOPLPUSH:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x36

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SADD:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x37

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SMEMBERS:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x38

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SREM:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x39

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SPOP:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x3a

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SMOVE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x3b

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SCARD:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x3c

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SISMEMBER:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x3d

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SINTER:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x3e

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SINTERSTORE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x3f

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SUNION:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x40

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SUNIONSTORE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x41

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SDIFF:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x42

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SDIFFSTORE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x43

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SRANDMEMBER:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x44

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZADD:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x45

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZRANGE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x46

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZREM:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x47

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZINCRBY:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x48

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZRANK:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x49

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZREVRANK:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x4a

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZREVRANGE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x4b

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZCARD:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x4c

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZSCORE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x4d

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->MULTI:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x4e

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->DISCARD:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x4f

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->EXEC:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x50

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->WATCH:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x51

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->UNWATCH:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x52

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SORT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x53

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->BLPOP:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x54

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->BRPOP:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x55

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->AUTH:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x56

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x57

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PUBLISH:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x58

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->UNSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x59

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x5a

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PUNSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x5b

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PUBSUB:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x5c

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x5d

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x5e

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x5f

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZREMRANGEBYRANK:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x60

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZREMRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x61

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZUNIONSTORE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x62

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZINTERSTORE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x63

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZLEXCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x64

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x65

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x66

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZREMRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x67

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SAVE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x68

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->BGSAVE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x69

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->BGREWRITEAOF:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x6a

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LASTSAVE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x6b

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SHUTDOWN:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x6c

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->INFO:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x6d

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->MONITOR:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x6e

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SLAVEOF:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x6f

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->CONFIG:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x70

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->STRLEN:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x71

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SYNC:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x72

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LPUSHX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x73

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PERSIST:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x74

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->RPUSHX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x75

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ECHO:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x76

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->LINSERT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x77

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->DEBUG:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x78

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->BRPOPLPUSH:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x79

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SETBIT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x7a

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GETBIT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x7b

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->BITPOS:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x7c

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SETRANGE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x7d

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GETRANGE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x7e

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->EVAL:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x7f

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->EVALSHA:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x80

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SCRIPT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x81

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SLOWLOG:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x82

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->OBJECT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x83

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->BITCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x84

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->BITOP:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x85

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SENTINEL:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x86

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->DUMP:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x87

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->RESTORE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x88

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PEXPIRE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x89

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PEXPIREAT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x8a

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PTTL:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x8b

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->INCRBYFLOAT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x8c

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PSETEX:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x8d

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->CLIENT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x8e

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->TIME:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x8f

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->MIGRATE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x90

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HINCRBYFLOAT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x91

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SCAN:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x92

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->HSCAN:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x93

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->SSCAN:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x94

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ZSCAN:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x95

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->WAIT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x96

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->CLUSTER:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x97

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->ASKING:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x98

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PFADD:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x99

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PFCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x9a

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->PFMERGE:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x9b

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->READONLY:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x9c

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GEOADD:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x9d

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GEODIST:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x9e

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GEOHASH:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0x9f

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GEOPOS:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0xa0

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GEORADIUS:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0xa1

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GEORADIUSBYMEMBER:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0xa2

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->BITFIELD:Lredis/clients/jedis/Protocol$Command;

    const/16 v2, 0xa3

    aput-object v1, v0, v2

    sput-object v0, Lredis/clients/jedis/Protocol$Command;->$VALUES:[Lredis/clients/jedis/Protocol$Command;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 242
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 243
    invoke-virtual {p0}, Lredis/clients/jedis/Protocol$Command;->name()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lredis/clients/jedis/Protocol$Command;->raw:[B

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lredis/clients/jedis/Protocol$Command;
    .locals 1

    .line 237
    const-class v0, Lredis/clients/jedis/Protocol$Command;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lredis/clients/jedis/Protocol$Command;

    return-object p0
.end method

.method public static values()[Lredis/clients/jedis/Protocol$Command;
    .locals 1

    .line 237
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->$VALUES:[Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {v0}, [Lredis/clients/jedis/Protocol$Command;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lredis/clients/jedis/Protocol$Command;

    return-object v0
.end method
