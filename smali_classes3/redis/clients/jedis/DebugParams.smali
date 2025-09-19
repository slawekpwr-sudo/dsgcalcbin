.class public Lredis/clients/jedis/DebugParams;
.super Ljava/lang/Object;
.source "DebugParams.java"


# instance fields
.field private command:[Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static OBJECT(Ljava/lang/String;)Lredis/clients/jedis/DebugParams;
    .locals 4

    .line 21
    new-instance v0, Lredis/clients/jedis/DebugParams;

    invoke-direct {v0}, Lredis/clients/jedis/DebugParams;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "OBJECT"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p0, v1, v2

    .line 22
    iput-object v1, v0, Lredis/clients/jedis/DebugParams;->command:[Ljava/lang/String;

    return-object v0
.end method

.method public static RELOAD()Lredis/clients/jedis/DebugParams;
    .locals 2

    .line 27
    new-instance v0, Lredis/clients/jedis/DebugParams;

    invoke-direct {v0}, Lredis/clients/jedis/DebugParams;-><init>()V

    const-string v1, "RELOAD"

    .line 28
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lredis/clients/jedis/DebugParams;->command:[Ljava/lang/String;

    return-object v0
.end method

.method public static SEGFAULT()Lredis/clients/jedis/DebugParams;
    .locals 2

    .line 15
    new-instance v0, Lredis/clients/jedis/DebugParams;

    invoke-direct {v0}, Lredis/clients/jedis/DebugParams;-><init>()V

    const-string v1, "SEGFAULT"

    .line 16
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lredis/clients/jedis/DebugParams;->command:[Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public getCommand()[Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lredis/clients/jedis/DebugParams;->command:[Ljava/lang/String;

    return-object v0
.end method
