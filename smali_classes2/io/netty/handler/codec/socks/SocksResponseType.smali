.class public final enum Lio/netty/handler/codec/socks/SocksResponseType;
.super Ljava/lang/Enum;
.source "SocksResponseType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/netty/handler/codec/socks/SocksResponseType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/netty/handler/codec/socks/SocksResponseType;

.field public static final enum AUTH:Lio/netty/handler/codec/socks/SocksResponseType;

.field public static final enum CMD:Lio/netty/handler/codec/socks/SocksResponseType;

.field public static final enum INIT:Lio/netty/handler/codec/socks/SocksResponseType;

.field public static final enum UNKNOWN:Lio/netty/handler/codec/socks/SocksResponseType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 23
    new-instance v0, Lio/netty/handler/codec/socks/SocksResponseType;

    const/4 v1, 0x0

    const-string v2, "INIT"

    invoke-direct {v0, v2, v1}, Lio/netty/handler/codec/socks/SocksResponseType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/handler/codec/socks/SocksResponseType;->INIT:Lio/netty/handler/codec/socks/SocksResponseType;

    .line 24
    new-instance v0, Lio/netty/handler/codec/socks/SocksResponseType;

    const/4 v2, 0x1

    const-string v3, "AUTH"

    invoke-direct {v0, v3, v2}, Lio/netty/handler/codec/socks/SocksResponseType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/handler/codec/socks/SocksResponseType;->AUTH:Lio/netty/handler/codec/socks/SocksResponseType;

    .line 25
    new-instance v0, Lio/netty/handler/codec/socks/SocksResponseType;

    const/4 v3, 0x2

    const-string v4, "CMD"

    invoke-direct {v0, v4, v3}, Lio/netty/handler/codec/socks/SocksResponseType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/handler/codec/socks/SocksResponseType;->CMD:Lio/netty/handler/codec/socks/SocksResponseType;

    .line 26
    new-instance v0, Lio/netty/handler/codec/socks/SocksResponseType;

    const/4 v4, 0x3

    const-string v5, "UNKNOWN"

    invoke-direct {v0, v5, v4}, Lio/netty/handler/codec/socks/SocksResponseType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/handler/codec/socks/SocksResponseType;->UNKNOWN:Lio/netty/handler/codec/socks/SocksResponseType;

    const/4 v0, 0x4

    new-array v0, v0, [Lio/netty/handler/codec/socks/SocksResponseType;

    .line 22
    sget-object v5, Lio/netty/handler/codec/socks/SocksResponseType;->INIT:Lio/netty/handler/codec/socks/SocksResponseType;

    aput-object v5, v0, v1

    sget-object v1, Lio/netty/handler/codec/socks/SocksResponseType;->AUTH:Lio/netty/handler/codec/socks/SocksResponseType;

    aput-object v1, v0, v2

    sget-object v1, Lio/netty/handler/codec/socks/SocksResponseType;->CMD:Lio/netty/handler/codec/socks/SocksResponseType;

    aput-object v1, v0, v3

    sget-object v1, Lio/netty/handler/codec/socks/SocksResponseType;->UNKNOWN:Lio/netty/handler/codec/socks/SocksResponseType;

    aput-object v1, v0, v4

    sput-object v0, Lio/netty/handler/codec/socks/SocksResponseType;->$VALUES:[Lio/netty/handler/codec/socks/SocksResponseType;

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

.method public static valueOf(Ljava/lang/String;)Lio/netty/handler/codec/socks/SocksResponseType;
    .locals 1

    .line 22
    const-class v0, Lio/netty/handler/codec/socks/SocksResponseType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/netty/handler/codec/socks/SocksResponseType;

    return-object p0
.end method

.method public static values()[Lio/netty/handler/codec/socks/SocksResponseType;
    .locals 1

    .line 22
    sget-object v0, Lio/netty/handler/codec/socks/SocksResponseType;->$VALUES:[Lio/netty/handler/codec/socks/SocksResponseType;

    invoke-virtual {v0}, [Lio/netty/handler/codec/socks/SocksResponseType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/netty/handler/codec/socks/SocksResponseType;

    return-object v0
.end method
