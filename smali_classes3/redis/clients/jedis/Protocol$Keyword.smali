.class public final enum Lredis/clients/jedis/Protocol$Keyword;
.super Ljava/lang/Enum;
.source "Protocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lredis/clients/jedis/Protocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Keyword"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lredis/clients/jedis/Protocol$Keyword;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum AGGREGATE:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum ALPHA:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum AND:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum ASC:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum BY:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum COUNT:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum DESC:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum ENCODING:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum EXISTS:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum FLUSH:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum GET:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum GETNAME:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum IDLETIME:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum KILL:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum LEN:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum LIMIT:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum LIST:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum LOAD:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum MATCH:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum MESSAGE:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum NO:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum NOSORT:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum NOT:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum OK:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum ONE:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum OR:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum PING:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum PMESSAGE:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum PONG:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum PSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum PUNSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum QUEUED:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum REFCOUNT:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum RESET:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum RESETSTAT:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum SET:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum SETNAME:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum STORE:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum SUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum UNSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum WEIGHTS:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

.field public static final enum XOR:Lredis/clients/jedis/Protocol$Keyword;


# instance fields
.field public final raw:[B


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 249
    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/4 v1, 0x0

    const-string v2, "AGGREGATE"

    invoke-direct {v0, v2, v1}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->AGGREGATE:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/4 v2, 0x1

    const-string v3, "ALPHA"

    invoke-direct {v0, v3, v2}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->ALPHA:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/4 v3, 0x2

    const-string v4, "ASC"

    invoke-direct {v0, v4, v3}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->ASC:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/4 v4, 0x3

    const-string v5, "BY"

    invoke-direct {v0, v5, v4}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->BY:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/4 v5, 0x4

    const-string v6, "DESC"

    invoke-direct {v0, v6, v5}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->DESC:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/4 v6, 0x5

    const-string v7, "GET"

    invoke-direct {v0, v7, v6}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->GET:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/4 v7, 0x6

    const-string v8, "LIMIT"

    invoke-direct {v0, v8, v7}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/4 v8, 0x7

    const-string v9, "MESSAGE"

    invoke-direct {v0, v9, v8}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->MESSAGE:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/16 v9, 0x8

    const-string v10, "NO"

    invoke-direct {v0, v10, v9}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->NO:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/16 v10, 0x9

    const-string v11, "NOSORT"

    invoke-direct {v0, v11, v10}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->NOSORT:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/16 v11, 0xa

    const-string v12, "PMESSAGE"

    invoke-direct {v0, v12, v11}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->PMESSAGE:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/16 v12, 0xb

    const-string v13, "PSUBSCRIBE"

    invoke-direct {v0, v13, v12}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->PSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/16 v13, 0xc

    const-string v14, "PUNSUBSCRIBE"

    invoke-direct {v0, v14, v13}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->PUNSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/16 v14, 0xd

    const-string v15, "OK"

    invoke-direct {v0, v15, v14}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->OK:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const/16 v15, 0xe

    const-string v14, "ONE"

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->ONE:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "QUEUED"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->QUEUED:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "SET"

    const/16 v15, 0x10

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->SET:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "STORE"

    const/16 v15, 0x11

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->STORE:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "SUBSCRIBE"

    const/16 v15, 0x12

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->SUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "UNSUBSCRIBE"

    const/16 v15, 0x13

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->UNSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "WEIGHTS"

    const/16 v15, 0x14

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->WEIGHTS:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "WITHSCORES"

    const/16 v15, 0x15

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "RESETSTAT"

    const/16 v15, 0x16

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->RESETSTAT:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "RESET"

    const/16 v15, 0x17

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->RESET:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "FLUSH"

    const/16 v15, 0x18

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->FLUSH:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "EXISTS"

    const/16 v15, 0x19

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->EXISTS:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "LOAD"

    const/16 v15, 0x1a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->LOAD:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "KILL"

    const/16 v15, 0x1b

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->KILL:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "LEN"

    const/16 v15, 0x1c

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->LEN:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "REFCOUNT"

    const/16 v15, 0x1d

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->REFCOUNT:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "ENCODING"

    const/16 v15, 0x1e

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->ENCODING:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "IDLETIME"

    const/16 v15, 0x1f

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->IDLETIME:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "AND"

    const/16 v15, 0x20

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->AND:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "OR"

    const/16 v15, 0x21

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->OR:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "XOR"

    const/16 v15, 0x22

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->XOR:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "NOT"

    const/16 v15, 0x23

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->NOT:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "GETNAME"

    const/16 v15, 0x24

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->GETNAME:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "SETNAME"

    const/16 v15, 0x25

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->SETNAME:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "LIST"

    const/16 v15, 0x26

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->LIST:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "MATCH"

    const/16 v15, 0x27

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->MATCH:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "COUNT"

    const/16 v15, 0x28

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->COUNT:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "PING"

    const/16 v15, 0x29

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->PING:Lredis/clients/jedis/Protocol$Keyword;

    new-instance v0, Lredis/clients/jedis/Protocol$Keyword;

    const-string v14, "PONG"

    const/16 v15, 0x2a

    invoke-direct {v0, v14, v15}, Lredis/clients/jedis/Protocol$Keyword;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->PONG:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v0, 0x2b

    new-array v0, v0, [Lredis/clients/jedis/Protocol$Keyword;

    .line 248
    sget-object v14, Lredis/clients/jedis/Protocol$Keyword;->AGGREGATE:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v14, v0, v1

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->ALPHA:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->ASC:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v3

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->BY:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v4

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->DESC:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v5

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->GET:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v6

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v7

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->MESSAGE:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v8

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->NO:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v9

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->NOSORT:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v10

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->PMESSAGE:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v11

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->PSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v12

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->PUNSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    aput-object v1, v0, v13

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->OK:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->ONE:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->QUEUED:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->SET:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->STORE:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->SUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->UNSUBSCRIBE:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->WEIGHTS:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->RESETSTAT:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x16

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->RESET:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x17

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->FLUSH:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x18

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->EXISTS:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x19

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->LOAD:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->KILL:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->LEN:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->REFCOUNT:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->ENCODING:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->IDLETIME:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->AND:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x20

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->OR:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x21

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->XOR:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x22

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->NOT:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x23

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->GETNAME:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x24

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->SETNAME:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x25

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->LIST:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x26

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->MATCH:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x27

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->COUNT:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x28

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->PING:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x29

    aput-object v1, v0, v2

    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->PONG:Lredis/clients/jedis/Protocol$Keyword;

    const/16 v2, 0x2a

    aput-object v1, v0, v2

    sput-object v0, Lredis/clients/jedis/Protocol$Keyword;->$VALUES:[Lredis/clients/jedis/Protocol$Keyword;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 252
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 253
    invoke-virtual {p0}, Lredis/clients/jedis/Protocol$Keyword;->name()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lredis/clients/jedis/Protocol$Keyword;
    .locals 1

    .line 248
    const-class v0, Lredis/clients/jedis/Protocol$Keyword;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lredis/clients/jedis/Protocol$Keyword;

    return-object p0
.end method

.method public static values()[Lredis/clients/jedis/Protocol$Keyword;
    .locals 1

    .line 248
    sget-object v0, Lredis/clients/jedis/Protocol$Keyword;->$VALUES:[Lredis/clients/jedis/Protocol$Keyword;

    invoke-virtual {v0}, [Lredis/clients/jedis/Protocol$Keyword;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lredis/clients/jedis/Protocol$Keyword;

    return-object v0
.end method
