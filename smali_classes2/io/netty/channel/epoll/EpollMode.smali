.class public final enum Lio/netty/channel/epoll/EpollMode;
.super Ljava/lang/Enum;
.source "EpollMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/netty/channel/epoll/EpollMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/netty/channel/epoll/EpollMode;

.field public static final enum EDGE_TRIGGERED:Lio/netty/channel/epoll/EpollMode;

.field public static final enum LEVEL_TRIGGERED:Lio/netty/channel/epoll/EpollMode;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 28
    new-instance v0, Lio/netty/channel/epoll/EpollMode;

    const/4 v1, 0x0

    const-string v2, "EDGE_TRIGGERED"

    invoke-direct {v0, v2, v1}, Lio/netty/channel/epoll/EpollMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/channel/epoll/EpollMode;->EDGE_TRIGGERED:Lio/netty/channel/epoll/EpollMode;

    .line 35
    new-instance v0, Lio/netty/channel/epoll/EpollMode;

    const/4 v2, 0x1

    const-string v3, "LEVEL_TRIGGERED"

    invoke-direct {v0, v3, v2}, Lio/netty/channel/epoll/EpollMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/channel/epoll/EpollMode;->LEVEL_TRIGGERED:Lio/netty/channel/epoll/EpollMode;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/netty/channel/epoll/EpollMode;

    .line 21
    sget-object v3, Lio/netty/channel/epoll/EpollMode;->EDGE_TRIGGERED:Lio/netty/channel/epoll/EpollMode;

    aput-object v3, v0, v1

    sget-object v1, Lio/netty/channel/epoll/EpollMode;->LEVEL_TRIGGERED:Lio/netty/channel/epoll/EpollMode;

    aput-object v1, v0, v2

    sput-object v0, Lio/netty/channel/epoll/EpollMode;->$VALUES:[Lio/netty/channel/epoll/EpollMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/netty/channel/epoll/EpollMode;
    .locals 1

    .line 21
    const-class v0, Lio/netty/channel/epoll/EpollMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/netty/channel/epoll/EpollMode;

    return-object p0
.end method

.method public static values()[Lio/netty/channel/epoll/EpollMode;
    .locals 1

    .line 21
    sget-object v0, Lio/netty/channel/epoll/EpollMode;->$VALUES:[Lio/netty/channel/epoll/EpollMode;

    invoke-virtual {v0}, [Lio/netty/channel/epoll/EpollMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/netty/channel/epoll/EpollMode;

    return-object v0
.end method
