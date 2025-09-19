.class public final enum Lorg/apache/mina/core/session/IoEventType;
.super Ljava/lang/Enum;
.source "IoEventType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/apache/mina/core/session/IoEventType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/apache/mina/core/session/IoEventType;

.field public static final enum CLOSE:Lorg/apache/mina/core/session/IoEventType;

.field public static final enum EXCEPTION_CAUGHT:Lorg/apache/mina/core/session/IoEventType;

.field public static final enum MESSAGE_RECEIVED:Lorg/apache/mina/core/session/IoEventType;

.field public static final enum MESSAGE_SENT:Lorg/apache/mina/core/session/IoEventType;

.field public static final enum SESSION_CLOSED:Lorg/apache/mina/core/session/IoEventType;

.field public static final enum SESSION_CREATED:Lorg/apache/mina/core/session/IoEventType;

.field public static final enum SESSION_IDLE:Lorg/apache/mina/core/session/IoEventType;

.field public static final enum SESSION_OPENED:Lorg/apache/mina/core/session/IoEventType;

.field public static final enum WRITE:Lorg/apache/mina/core/session/IoEventType;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 30
    new-instance v0, Lorg/apache/mina/core/session/IoEventType;

    const/4 v1, 0x0

    const-string v2, "SESSION_CREATED"

    invoke-direct {v0, v2, v1}, Lorg/apache/mina/core/session/IoEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/mina/core/session/IoEventType;->SESSION_CREATED:Lorg/apache/mina/core/session/IoEventType;

    new-instance v0, Lorg/apache/mina/core/session/IoEventType;

    const/4 v2, 0x1

    const-string v3, "SESSION_OPENED"

    invoke-direct {v0, v3, v2}, Lorg/apache/mina/core/session/IoEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/mina/core/session/IoEventType;->SESSION_OPENED:Lorg/apache/mina/core/session/IoEventType;

    new-instance v0, Lorg/apache/mina/core/session/IoEventType;

    const/4 v3, 0x2

    const-string v4, "SESSION_CLOSED"

    invoke-direct {v0, v4, v3}, Lorg/apache/mina/core/session/IoEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/mina/core/session/IoEventType;->SESSION_CLOSED:Lorg/apache/mina/core/session/IoEventType;

    new-instance v0, Lorg/apache/mina/core/session/IoEventType;

    const/4 v4, 0x3

    const-string v5, "MESSAGE_RECEIVED"

    invoke-direct {v0, v5, v4}, Lorg/apache/mina/core/session/IoEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/mina/core/session/IoEventType;->MESSAGE_RECEIVED:Lorg/apache/mina/core/session/IoEventType;

    new-instance v0, Lorg/apache/mina/core/session/IoEventType;

    const/4 v5, 0x4

    const-string v6, "MESSAGE_SENT"

    invoke-direct {v0, v6, v5}, Lorg/apache/mina/core/session/IoEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/mina/core/session/IoEventType;->MESSAGE_SENT:Lorg/apache/mina/core/session/IoEventType;

    new-instance v0, Lorg/apache/mina/core/session/IoEventType;

    const/4 v6, 0x5

    const-string v7, "SESSION_IDLE"

    invoke-direct {v0, v7, v6}, Lorg/apache/mina/core/session/IoEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/mina/core/session/IoEventType;->SESSION_IDLE:Lorg/apache/mina/core/session/IoEventType;

    new-instance v0, Lorg/apache/mina/core/session/IoEventType;

    const/4 v7, 0x6

    const-string v8, "EXCEPTION_CAUGHT"

    invoke-direct {v0, v8, v7}, Lorg/apache/mina/core/session/IoEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/mina/core/session/IoEventType;->EXCEPTION_CAUGHT:Lorg/apache/mina/core/session/IoEventType;

    new-instance v0, Lorg/apache/mina/core/session/IoEventType;

    const/4 v8, 0x7

    const-string v9, "WRITE"

    invoke-direct {v0, v9, v8}, Lorg/apache/mina/core/session/IoEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/mina/core/session/IoEventType;->WRITE:Lorg/apache/mina/core/session/IoEventType;

    new-instance v0, Lorg/apache/mina/core/session/IoEventType;

    const/16 v9, 0x8

    const-string v10, "CLOSE"

    invoke-direct {v0, v10, v9}, Lorg/apache/mina/core/session/IoEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/mina/core/session/IoEventType;->CLOSE:Lorg/apache/mina/core/session/IoEventType;

    const/16 v0, 0x9

    new-array v0, v0, [Lorg/apache/mina/core/session/IoEventType;

    .line 29
    sget-object v10, Lorg/apache/mina/core/session/IoEventType;->SESSION_CREATED:Lorg/apache/mina/core/session/IoEventType;

    aput-object v10, v0, v1

    sget-object v1, Lorg/apache/mina/core/session/IoEventType;->SESSION_OPENED:Lorg/apache/mina/core/session/IoEventType;

    aput-object v1, v0, v2

    sget-object v1, Lorg/apache/mina/core/session/IoEventType;->SESSION_CLOSED:Lorg/apache/mina/core/session/IoEventType;

    aput-object v1, v0, v3

    sget-object v1, Lorg/apache/mina/core/session/IoEventType;->MESSAGE_RECEIVED:Lorg/apache/mina/core/session/IoEventType;

    aput-object v1, v0, v4

    sget-object v1, Lorg/apache/mina/core/session/IoEventType;->MESSAGE_SENT:Lorg/apache/mina/core/session/IoEventType;

    aput-object v1, v0, v5

    sget-object v1, Lorg/apache/mina/core/session/IoEventType;->SESSION_IDLE:Lorg/apache/mina/core/session/IoEventType;

    aput-object v1, v0, v6

    sget-object v1, Lorg/apache/mina/core/session/IoEventType;->EXCEPTION_CAUGHT:Lorg/apache/mina/core/session/IoEventType;

    aput-object v1, v0, v7

    sget-object v1, Lorg/apache/mina/core/session/IoEventType;->WRITE:Lorg/apache/mina/core/session/IoEventType;

    aput-object v1, v0, v8

    sget-object v1, Lorg/apache/mina/core/session/IoEventType;->CLOSE:Lorg/apache/mina/core/session/IoEventType;

    aput-object v1, v0, v9

    sput-object v0, Lorg/apache/mina/core/session/IoEventType;->$VALUES:[Lorg/apache/mina/core/session/IoEventType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/apache/mina/core/session/IoEventType;
    .locals 1

    .line 29
    const-class v0, Lorg/apache/mina/core/session/IoEventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/apache/mina/core/session/IoEventType;

    return-object p0
.end method

.method public static values()[Lorg/apache/mina/core/session/IoEventType;
    .locals 1

    .line 29
    sget-object v0, Lorg/apache/mina/core/session/IoEventType;->$VALUES:[Lorg/apache/mina/core/session/IoEventType;

    invoke-virtual {v0}, [Lorg/apache/mina/core/session/IoEventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/mina/core/session/IoEventType;

    return-object v0
.end method
