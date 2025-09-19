.class public final enum Lredis/clients/jedis/JedisCluster$Reset;
.super Ljava/lang/Enum;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lredis/clients/jedis/JedisCluster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Reset"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lredis/clients/jedis/JedisCluster$Reset;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lredis/clients/jedis/JedisCluster$Reset;

.field public static final enum HARD:Lredis/clients/jedis/JedisCluster$Reset;

.field public static final enum SOFT:Lredis/clients/jedis/JedisCluster$Reset;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 23
    new-instance v0, Lredis/clients/jedis/JedisCluster$Reset;

    const/4 v1, 0x0

    const-string v2, "SOFT"

    invoke-direct {v0, v2, v1}, Lredis/clients/jedis/JedisCluster$Reset;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/JedisCluster$Reset;->SOFT:Lredis/clients/jedis/JedisCluster$Reset;

    new-instance v0, Lredis/clients/jedis/JedisCluster$Reset;

    const/4 v2, 0x1

    const-string v3, "HARD"

    invoke-direct {v0, v3, v2}, Lredis/clients/jedis/JedisCluster$Reset;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lredis/clients/jedis/JedisCluster$Reset;->HARD:Lredis/clients/jedis/JedisCluster$Reset;

    const/4 v0, 0x2

    new-array v0, v0, [Lredis/clients/jedis/JedisCluster$Reset;

    .line 22
    sget-object v3, Lredis/clients/jedis/JedisCluster$Reset;->SOFT:Lredis/clients/jedis/JedisCluster$Reset;

    aput-object v3, v0, v1

    sget-object v1, Lredis/clients/jedis/JedisCluster$Reset;->HARD:Lredis/clients/jedis/JedisCluster$Reset;

    aput-object v1, v0, v2

    sput-object v0, Lredis/clients/jedis/JedisCluster$Reset;->$VALUES:[Lredis/clients/jedis/JedisCluster$Reset;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lredis/clients/jedis/JedisCluster$Reset;
    .locals 1

    .line 22
    const-class v0, Lredis/clients/jedis/JedisCluster$Reset;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lredis/clients/jedis/JedisCluster$Reset;

    return-object p0
.end method

.method public static values()[Lredis/clients/jedis/JedisCluster$Reset;
    .locals 1

    .line 22
    sget-object v0, Lredis/clients/jedis/JedisCluster$Reset;->$VALUES:[Lredis/clients/jedis/JedisCluster$Reset;

    invoke-virtual {v0}, [Lredis/clients/jedis/JedisCluster$Reset;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lredis/clients/jedis/JedisCluster$Reset;

    return-object v0
.end method
