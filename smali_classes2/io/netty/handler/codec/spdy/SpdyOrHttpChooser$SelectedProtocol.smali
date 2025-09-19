.class public final enum Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;
.super Ljava/lang/Enum;
.source "SpdyOrHttpChooser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/spdy/SpdyOrHttpChooser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SelectedProtocol"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

.field public static final enum HTTP_1_0:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

.field public static final enum HTTP_1_1:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

.field public static final enum SPDY_3_1:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;


# instance fields
.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 40
    new-instance v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    const/4 v1, 0x0

    const-string v2, "SPDY_3_1"

    const-string v3, "spdy/3.1"

    invoke-direct {v0, v2, v1, v3}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->SPDY_3_1:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    .line 41
    new-instance v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    const/4 v2, 0x1

    const-string v3, "HTTP_1_1"

    const-string v4, "http/1.1"

    invoke-direct {v0, v3, v2, v4}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->HTTP_1_1:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    .line 42
    new-instance v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    const/4 v3, 0x2

    const-string v4, "HTTP_1_0"

    const-string v5, "http/1.0"

    invoke-direct {v0, v4, v3, v5}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->HTTP_1_0:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    const/4 v0, 0x3

    new-array v0, v0, [Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    .line 39
    sget-object v4, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->SPDY_3_1:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    aput-object v4, v0, v1

    sget-object v1, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->HTTP_1_1:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    aput-object v1, v0, v2

    sget-object v1, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->HTTP_1_0:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    aput-object v1, v0, v3

    sput-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->$VALUES:[Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 47
    iput-object p3, p0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->name:Ljava/lang/String;

    return-void
.end method

.method public static protocol(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;
    .locals 5

    .line 61
    invoke-static {}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->values()[Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 62
    invoke-virtual {v3}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->protocolName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;
    .locals 1

    .line 39
    const-class v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    return-object p0
.end method

.method public static values()[Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;
    .locals 1

    .line 39
    sget-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->$VALUES:[Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    invoke-virtual {v0}, [Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    return-object v0
.end method


# virtual methods
.method public protocolName()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->name:Ljava/lang/String;

    return-object v0
.end method
