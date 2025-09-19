.class public final enum Lio/rong/push/core/PushProtocalStack$Message$Type;
.super Ljava/lang/Enum;
.source "PushProtocalStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/push/core/PushProtocalStack$Message;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/push/core/PushProtocalStack$Message$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum CONNACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum CONNECT:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum DISCONNECT:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum PINGREQ:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum PINGRESP:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum PUBACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum PUBLISH:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum QUERY:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum QUERYACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum QUERYCON:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum SUBACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum SUBSCRIBE:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum UNSUBACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

.field public static final enum UNSUBSCRIBE:Lio/rong/push/core/PushProtocalStack$Message$Type;


# instance fields
.field private final val:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 486
    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "CONNECT"

    invoke-direct {v0, v3, v1, v2}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->CONNECT:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/4 v3, 0x2

    const-string v4, "CONNACK"

    invoke-direct {v0, v4, v2, v3}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->CONNACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/4 v4, 0x3

    const-string v5, "PUBLISH"

    invoke-direct {v0, v5, v3, v4}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->PUBLISH:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/4 v5, 0x4

    const-string v6, "PUBACK"

    invoke-direct {v0, v6, v4, v5}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->PUBACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/4 v6, 0x5

    const-string v7, "QUERY"

    invoke-direct {v0, v7, v5, v6}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->QUERY:Lio/rong/push/core/PushProtocalStack$Message$Type;

    .line 487
    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/4 v7, 0x6

    const-string v8, "QUERYACK"

    invoke-direct {v0, v8, v6, v7}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->QUERYACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    .line 488
    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/4 v8, 0x7

    const-string v9, "QUERYCON"

    invoke-direct {v0, v9, v7, v8}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->QUERYCON:Lio/rong/push/core/PushProtocalStack$Message$Type;

    .line 489
    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/16 v9, 0x8

    const-string v10, "SUBSCRIBE"

    invoke-direct {v0, v10, v8, v9}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->SUBSCRIBE:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/16 v10, 0x9

    const-string v11, "SUBACK"

    invoke-direct {v0, v11, v9, v10}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->SUBACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/16 v11, 0xa

    const-string v12, "UNSUBSCRIBE"

    invoke-direct {v0, v12, v10, v11}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->UNSUBSCRIBE:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/16 v12, 0xb

    const-string v13, "UNSUBACK"

    invoke-direct {v0, v13, v11, v12}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->UNSUBACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/16 v13, 0xc

    const-string v14, "PINGREQ"

    invoke-direct {v0, v14, v12, v13}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->PINGREQ:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/16 v14, 0xd

    const-string v15, "PINGRESP"

    invoke-direct {v0, v15, v13, v14}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->PINGRESP:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-instance v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/16 v15, 0xe

    const-string v13, "DISCONNECT"

    invoke-direct {v0, v13, v14, v15}, Lio/rong/push/core/PushProtocalStack$Message$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->DISCONNECT:Lio/rong/push/core/PushProtocalStack$Message$Type;

    new-array v0, v15, [Lio/rong/push/core/PushProtocalStack$Message$Type;

    .line 485
    sget-object v13, Lio/rong/push/core/PushProtocalStack$Message$Type;->CONNECT:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v13, v0, v1

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->CONNACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->PUBLISH:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v3

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->PUBACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->QUERY:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v5

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->QUERYACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v6

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->QUERYCON:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v7

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->SUBSCRIBE:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v8

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->SUBACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v9

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->UNSUBSCRIBE:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v10

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->UNSUBACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v11

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->PINGREQ:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v12

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->PINGRESP:Lio/rong/push/core/PushProtocalStack$Message$Type;

    const/16 v2, 0xc

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/push/core/PushProtocalStack$Message$Type;->DISCONNECT:Lio/rong/push/core/PushProtocalStack$Message$Type;

    aput-object v1, v0, v14

    sput-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->$VALUES:[Lio/rong/push/core/PushProtocalStack$Message$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 493
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 494
    iput p3, p0, Lio/rong/push/core/PushProtocalStack$Message$Type;->val:I

    return-void
.end method

.method static synthetic access$000(Lio/rong/push/core/PushProtocalStack$Message$Type;)I
    .locals 0

    .line 485
    iget p0, p0, Lio/rong/push/core/PushProtocalStack$Message$Type;->val:I

    return p0
.end method

.method static valueOf(I)Lio/rong/push/core/PushProtocalStack$Message$Type;
    .locals 5

    .line 498
    invoke-static {}, Lio/rong/push/core/PushProtocalStack$Message$Type;->values()[Lio/rong/push/core/PushProtocalStack$Message$Type;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 499
    iget v4, v3, Lio/rong/push/core/PushProtocalStack$Message$Type;->val:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/push/core/PushProtocalStack$Message$Type;
    .locals 1

    .line 485
    const-class v0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/push/core/PushProtocalStack$Message$Type;

    return-object p0
.end method

.method public static values()[Lio/rong/push/core/PushProtocalStack$Message$Type;
    .locals 1

    .line 485
    sget-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->$VALUES:[Lio/rong/push/core/PushProtocalStack$Message$Type;

    invoke-virtual {v0}, [Lio/rong/push/core/PushProtocalStack$Message$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/push/core/PushProtocalStack$Message$Type;

    return-object v0
.end method
