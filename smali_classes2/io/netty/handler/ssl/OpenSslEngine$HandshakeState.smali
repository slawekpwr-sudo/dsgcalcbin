.class final enum Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;
.super Ljava/lang/Enum;
.source "OpenSslEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/ssl/OpenSslEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "HandshakeState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

.field public static final enum FINISHED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

.field public static final enum NOT_STARTED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

.field public static final enum STARTED_EXPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

.field public static final enum STARTED_IMPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 133
    new-instance v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    const/4 v1, 0x0

    const-string v2, "NOT_STARTED"

    invoke-direct {v0, v2, v1}, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->NOT_STARTED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    .line 137
    new-instance v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    const/4 v2, 0x1

    const-string v3, "STARTED_IMPLICITLY"

    invoke-direct {v0, v3, v2}, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->STARTED_IMPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    .line 141
    new-instance v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    const/4 v3, 0x2

    const-string v4, "STARTED_EXPLICITLY"

    invoke-direct {v0, v4, v3}, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->STARTED_EXPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    .line 146
    new-instance v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    const/4 v4, 0x3

    const-string v5, "FINISHED"

    invoke-direct {v0, v5, v4}, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->FINISHED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    const/4 v0, 0x4

    new-array v0, v0, [Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    .line 129
    sget-object v5, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->NOT_STARTED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    aput-object v5, v0, v1

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->STARTED_IMPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    aput-object v1, v0, v2

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->STARTED_EXPLICITLY:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    aput-object v1, v0, v3

    sget-object v1, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->FINISHED:Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    aput-object v1, v0, v4

    sput-object v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->$VALUES:[Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 129
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;
    .locals 1

    .line 129
    const-class v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    return-object p0
.end method

.method public static values()[Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;
    .locals 1

    .line 129
    sget-object v0, Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->$VALUES:[Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    invoke-virtual {v0}, [Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/netty/handler/ssl/OpenSslEngine$HandshakeState;

    return-object v0
.end method
