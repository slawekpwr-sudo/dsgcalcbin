.class public final enum Lorg/zbus/mq/Protocol$MqMode;
.super Ljava/lang/Enum;
.source "Protocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/mq/Protocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MqMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/zbus/mq/Protocol$MqMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/zbus/mq/Protocol$MqMode;

.field public static final enum MQ:Lorg/zbus/mq/Protocol$MqMode;

.field public static final enum Memory:Lorg/zbus/mq/Protocol$MqMode;

.field public static final enum PubSub:Lorg/zbus/mq/Protocol$MqMode;

.field public static final enum RPC:Lorg/zbus/mq/Protocol$MqMode;


# instance fields
.field private final mask:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 52
    new-instance v0, Lorg/zbus/mq/Protocol$MqMode;

    const/4 v1, 0x0

    const-string v2, "MQ"

    invoke-direct {v0, v2, v1}, Lorg/zbus/mq/Protocol$MqMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zbus/mq/Protocol$MqMode;->MQ:Lorg/zbus/mq/Protocol$MqMode;

    .line 53
    new-instance v0, Lorg/zbus/mq/Protocol$MqMode;

    const/4 v2, 0x1

    const-string v3, "PubSub"

    invoke-direct {v0, v3, v2}, Lorg/zbus/mq/Protocol$MqMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zbus/mq/Protocol$MqMode;->PubSub:Lorg/zbus/mq/Protocol$MqMode;

    .line 54
    new-instance v0, Lorg/zbus/mq/Protocol$MqMode;

    const/4 v3, 0x2

    const-string v4, "Memory"

    invoke-direct {v0, v4, v3}, Lorg/zbus/mq/Protocol$MqMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zbus/mq/Protocol$MqMode;->Memory:Lorg/zbus/mq/Protocol$MqMode;

    .line 55
    new-instance v0, Lorg/zbus/mq/Protocol$MqMode;

    const/4 v4, 0x3

    const-string v5, "RPC"

    invoke-direct {v0, v5, v4}, Lorg/zbus/mq/Protocol$MqMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zbus/mq/Protocol$MqMode;->RPC:Lorg/zbus/mq/Protocol$MqMode;

    const/4 v0, 0x4

    new-array v0, v0, [Lorg/zbus/mq/Protocol$MqMode;

    .line 51
    sget-object v5, Lorg/zbus/mq/Protocol$MqMode;->MQ:Lorg/zbus/mq/Protocol$MqMode;

    aput-object v5, v0, v1

    sget-object v1, Lorg/zbus/mq/Protocol$MqMode;->PubSub:Lorg/zbus/mq/Protocol$MqMode;

    aput-object v1, v0, v2

    sget-object v1, Lorg/zbus/mq/Protocol$MqMode;->Memory:Lorg/zbus/mq/Protocol$MqMode;

    aput-object v1, v0, v3

    sget-object v1, Lorg/zbus/mq/Protocol$MqMode;->RPC:Lorg/zbus/mq/Protocol$MqMode;

    aput-object v1, v0, v4

    sput-object v0, Lorg/zbus/mq/Protocol$MqMode;->$VALUES:[Lorg/zbus/mq/Protocol$MqMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 57
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 58
    invoke-virtual {p0}, Lorg/zbus/mq/Protocol$MqMode;->ordinal()I

    move-result p1

    const/4 p2, 0x1

    shl-int p1, p2, p1

    iput p1, p0, Lorg/zbus/mq/Protocol$MqMode;->mask:I

    return-void
.end method

.method public static varargs intValue([Lorg/zbus/mq/Protocol$MqMode;)I
    .locals 4

    .line 77
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v3, p0, v1

    .line 78
    iget v3, v3, Lorg/zbus/mq/Protocol$MqMode;->mask:I

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public static isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z
    .locals 0

    .line 72
    invoke-virtual {p1}, Lorg/zbus/mq/Protocol$MqMode;->getMask()I

    move-result p1

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/zbus/mq/Protocol$MqMode;
    .locals 1

    .line 51
    const-class v0, Lorg/zbus/mq/Protocol$MqMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/zbus/mq/Protocol$MqMode;

    return-object p0
.end method

.method public static values()[Lorg/zbus/mq/Protocol$MqMode;
    .locals 1

    .line 51
    sget-object v0, Lorg/zbus/mq/Protocol$MqMode;->$VALUES:[Lorg/zbus/mq/Protocol$MqMode;

    invoke-virtual {v0}, [Lorg/zbus/mq/Protocol$MqMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/zbus/mq/Protocol$MqMode;

    return-object v0
.end method


# virtual methods
.method public final getMask()I
    .locals 1

    .line 64
    iget v0, p0, Lorg/zbus/mq/Protocol$MqMode;->mask:I

    return v0
.end method

.method public intValue()I
    .locals 1

    .line 68
    iget v0, p0, Lorg/zbus/mq/Protocol$MqMode;->mask:I

    return v0
.end method
