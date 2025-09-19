.class public final Lio/netty/channel/rxtx/RxtxChannelOption;
.super Lio/netty/channel/ChannelOption;
.source "RxtxChannelOption.java"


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
.field public static final BAUD_RATE:Lio/netty/channel/rxtx/RxtxChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/rxtx/RxtxChannelOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final DATA_BITS:Lio/netty/channel/rxtx/RxtxChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/rxtx/RxtxChannelOption<",
            "Lio/netty/channel/rxtx/RxtxChannelConfig$Databits;",
            ">;"
        }
    .end annotation
.end field

.field public static final DTR:Lio/netty/channel/rxtx/RxtxChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/rxtx/RxtxChannelOption<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final PARITY_BIT:Lio/netty/channel/rxtx/RxtxChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/rxtx/RxtxChannelOption<",
            "Lio/netty/channel/rxtx/RxtxChannelConfig$Paritybit;",
            ">;"
        }
    .end annotation
.end field

.field public static final READ_TIMEOUT:Lio/netty/channel/rxtx/RxtxChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/rxtx/RxtxChannelOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final RTS:Lio/netty/channel/rxtx/RxtxChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/rxtx/RxtxChannelOption<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final STOP_BITS:Lio/netty/channel/rxtx/RxtxChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/rxtx/RxtxChannelOption<",
            "Lio/netty/channel/rxtx/RxtxChannelConfig$Stopbits;",
            ">;"
        }
    .end annotation
.end field

.field public static final WAIT_TIME:Lio/netty/channel/rxtx/RxtxChannelOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/channel/rxtx/RxtxChannelOption<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Lio/netty/channel/rxtx/RxtxChannelOption;

    const-string v1, "BAUD_RATE"

    invoke-direct {v0, v1}, Lio/netty/channel/rxtx/RxtxChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->BAUD_RATE:Lio/netty/channel/rxtx/RxtxChannelOption;

    .line 30
    new-instance v0, Lio/netty/channel/rxtx/RxtxChannelOption;

    const-string v1, "DTR"

    invoke-direct {v0, v1}, Lio/netty/channel/rxtx/RxtxChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->DTR:Lio/netty/channel/rxtx/RxtxChannelOption;

    .line 33
    new-instance v0, Lio/netty/channel/rxtx/RxtxChannelOption;

    const-string v1, "RTS"

    invoke-direct {v0, v1}, Lio/netty/channel/rxtx/RxtxChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->RTS:Lio/netty/channel/rxtx/RxtxChannelOption;

    .line 36
    new-instance v0, Lio/netty/channel/rxtx/RxtxChannelOption;

    const-string v1, "STOP_BITS"

    invoke-direct {v0, v1}, Lio/netty/channel/rxtx/RxtxChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->STOP_BITS:Lio/netty/channel/rxtx/RxtxChannelOption;

    .line 39
    new-instance v0, Lio/netty/channel/rxtx/RxtxChannelOption;

    const-string v1, "DATA_BITS"

    invoke-direct {v0, v1}, Lio/netty/channel/rxtx/RxtxChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->DATA_BITS:Lio/netty/channel/rxtx/RxtxChannelOption;

    .line 42
    new-instance v0, Lio/netty/channel/rxtx/RxtxChannelOption;

    const-string v1, "PARITY_BIT"

    invoke-direct {v0, v1}, Lio/netty/channel/rxtx/RxtxChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->PARITY_BIT:Lio/netty/channel/rxtx/RxtxChannelOption;

    .line 45
    new-instance v0, Lio/netty/channel/rxtx/RxtxChannelOption;

    const-string v1, "WAIT_TIME"

    invoke-direct {v0, v1}, Lio/netty/channel/rxtx/RxtxChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->WAIT_TIME:Lio/netty/channel/rxtx/RxtxChannelOption;

    .line 48
    new-instance v0, Lio/netty/channel/rxtx/RxtxChannelOption;

    const-string v1, "READ_TIMEOUT"

    invoke-direct {v0, v1}, Lio/netty/channel/rxtx/RxtxChannelOption;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/netty/channel/rxtx/RxtxChannelOption;->READ_TIMEOUT:Lio/netty/channel/rxtx/RxtxChannelOption;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lio/netty/channel/ChannelOption;-><init>(Ljava/lang/String;)V

    return-void
.end method
