.class public Lio/netty/channel/sctp/SctpChannelOption;
.super Lio/netty/channel/ChannelOption;
.source "SctpChannelOption.java"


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
.field public static final SCTP_DISABLE_FRAGMENTS:Lio/netty/channel/sctp/SctpChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/sctp/SctpChannelOption<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final SCTP_EXPLICIT_COMPLETE:Lio/netty/channel/sctp/SctpChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/sctp/SctpChannelOption<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final SCTP_FRAGMENT_INTERLEAVE:Lio/netty/channel/sctp/SctpChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/sctp/SctpChannelOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final SCTP_INIT_MAXSTREAMS:Lio/netty/channel/sctp/SctpChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/sctp/SctpChannelOption<",
            "Lcom/sun/nio/sctp/SctpStandardSocketOptions$InitMaxStreams;",
            ">;"
        }
    .end annotation
.end field

.field public static final SCTP_NODELAY:Lio/netty/channel/sctp/SctpChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/sctp/SctpChannelOption<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final SCTP_PRIMARY_ADDR:Lio/netty/channel/sctp/SctpChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/sctp/SctpChannelOption<",
            "Ljava/net/SocketAddress;",
            ">;"
        }
    .end annotation
.end field

.field public static final SCTP_SET_PEER_PRIMARY_ADDR:Lio/netty/channel/sctp/SctpChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/sctp/SctpChannelOption<",
            "Ljava/net/SocketAddress;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 28
    new-instance v0, Lio/netty/channel/sctp/SctpChannelOption;

    const-string v1, "SCTP_DISABLE_FRAGMENTS"

    invoke-direct {v0, v1}, Lio/netty/channel/sctp/SctpChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/sctp/SctpChannelOption;->SCTP_DISABLE_FRAGMENTS:Lio/netty/channel/sctp/SctpChannelOption;

    .line 30
    new-instance v0, Lio/netty/channel/sctp/SctpChannelOption;

    const-string v1, "SCTP_EXPLICIT_COMPLETE"

    invoke-direct {v0, v1}, Lio/netty/channel/sctp/SctpChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/sctp/SctpChannelOption;->SCTP_EXPLICIT_COMPLETE:Lio/netty/channel/sctp/SctpChannelOption;

    .line 32
    new-instance v0, Lio/netty/channel/sctp/SctpChannelOption;

    const-string v1, "SCTP_FRAGMENT_INTERLEAVE"

    invoke-direct {v0, v1}, Lio/netty/channel/sctp/SctpChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/sctp/SctpChannelOption;->SCTP_FRAGMENT_INTERLEAVE:Lio/netty/channel/sctp/SctpChannelOption;

    .line 34
    new-instance v0, Lio/netty/channel/sctp/SctpChannelOption;

    const-string v1, "SCTP_INIT_MAXSTREAMS"

    invoke-direct {v0, v1}, Lio/netty/channel/sctp/SctpChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/sctp/SctpChannelOption;->SCTP_INIT_MAXSTREAMS:Lio/netty/channel/sctp/SctpChannelOption;

    .line 37
    new-instance v0, Lio/netty/channel/sctp/SctpChannelOption;

    const-string v1, "SCTP_NODELAY"

    invoke-direct {v0, v1}, Lio/netty/channel/sctp/SctpChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/sctp/SctpChannelOption;->SCTP_NODELAY:Lio/netty/channel/sctp/SctpChannelOption;

    .line 39
    new-instance v0, Lio/netty/channel/sctp/SctpChannelOption;

    const-string v1, "SCTP_PRIMARY_ADDR"

    invoke-direct {v0, v1}, Lio/netty/channel/sctp/SctpChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/sctp/SctpChannelOption;->SCTP_PRIMARY_ADDR:Lio/netty/channel/sctp/SctpChannelOption;

    .line 41
    new-instance v0, Lio/netty/channel/sctp/SctpChannelOption;

    const-string v1, "SCTP_SET_PEER_PRIMARY_ADDR"

    invoke-direct {v0, v1}, Lio/netty/channel/sctp/SctpChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/sctp/SctpChannelOption;->SCTP_SET_PEER_PRIMARY_ADDR:Lio/netty/channel/sctp/SctpChannelOption;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 49
    invoke-direct {p0, p1}, Lio/netty/channel/ChannelOption;-><init>(Ljava/lang/String;)V

    return-void
.end method
