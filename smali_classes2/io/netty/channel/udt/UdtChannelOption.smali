.class public final Lio/netty/channel/udt/UdtChannelOption;
.super Lio/netty/channel/ChannelOption;
.source "UdtChannelOption.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lio/netty/channel/ChannelOption<",
        "TT;>;"
    }
.end annotation


# static fields
.field public static final PROTOCOL_RECEIVE_BUFFER_SIZE:Lio/netty/channel/udt/UdtChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/udt/UdtChannelOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROTOCOL_SEND_BUFFER_SIZE:Lio/netty/channel/udt/UdtChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/udt/UdtChannelOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final SYSTEM_RECEIVE_BUFFER_SIZE:Lio/netty/channel/udt/UdtChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/udt/UdtChannelOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final SYSTEM_SEND_BUFFER_SIZE:Lio/netty/channel/udt/UdtChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/udt/UdtChannelOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    new-instance v0, Lio/netty/channel/udt/UdtChannelOption;

    const-string v1, "PROTOCOL_RECEIVE_BUFFER_SIZE"

    invoke-direct {v0, v1}, Lio/netty/channel/udt/UdtChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/udt/UdtChannelOption;->PROTOCOL_RECEIVE_BUFFER_SIZE:Lio/netty/channel/udt/UdtChannelOption;

    .line 35
    new-instance v0, Lio/netty/channel/udt/UdtChannelOption;

    const-string v1, "PROTOCOL_SEND_BUFFER_SIZE"

    invoke-direct {v0, v1}, Lio/netty/channel/udt/UdtChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/udt/UdtChannelOption;->PROTOCOL_SEND_BUFFER_SIZE:Lio/netty/channel/udt/UdtChannelOption;

    .line 41
    new-instance v0, Lio/netty/channel/udt/UdtChannelOption;

    const-string v1, "SYSTEM_RECEIVE_BUFFER_SIZE"

    invoke-direct {v0, v1}, Lio/netty/channel/udt/UdtChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/udt/UdtChannelOption;->SYSTEM_RECEIVE_BUFFER_SIZE:Lio/netty/channel/udt/UdtChannelOption;

    .line 47
    new-instance v0, Lio/netty/channel/udt/UdtChannelOption;

    const-string v1, "SYSTEM_SEND_BUFFER_SIZE"

    invoke-direct {v0, v1}, Lio/netty/channel/udt/UdtChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/udt/UdtChannelOption;->SYSTEM_SEND_BUFFER_SIZE:Lio/netty/channel/udt/UdtChannelOption;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lio/netty/channel/ChannelOption;-><init>(Ljava/lang/String;)V

    return-void
.end method
