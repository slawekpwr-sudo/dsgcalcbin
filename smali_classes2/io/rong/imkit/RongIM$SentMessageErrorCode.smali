.class public final enum Lio/rong/imkit/RongIM$SentMessageErrorCode;
.super Ljava/lang/Enum;
.source "RongIM.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/RongIM;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SentMessageErrorCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imkit/RongIM$SentMessageErrorCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imkit/RongIM$SentMessageErrorCode;

.field public static final enum FORBIDDEN_IN_GROUP:Lio/rong/imkit/RongIM$SentMessageErrorCode;

.field public static final enum NOT_FOLLOWED:Lio/rong/imkit/RongIM$SentMessageErrorCode;

.field public static final enum NOT_IN_CHATROOM:Lio/rong/imkit/RongIM$SentMessageErrorCode;

.field public static final enum NOT_IN_DISCUSSION:Lio/rong/imkit/RongIM$SentMessageErrorCode;

.field public static final enum NOT_IN_GROUP:Lio/rong/imkit/RongIM$SentMessageErrorCode;

.field public static final enum REJECTED_BY_BLACKLIST:Lio/rong/imkit/RongIM$SentMessageErrorCode;

.field public static final enum UNKNOWN:Lio/rong/imkit/RongIM$SentMessageErrorCode;


# instance fields
.field private code:I

.field private msg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 1429
    new-instance v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    const/4 v3, -0x1

    const-string v4, "Unknown error."

    invoke-direct {v0, v2, v1, v3, v4}, Lio/rong/imkit/RongIM$SentMessageErrorCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->UNKNOWN:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    .line 1434
    new-instance v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;

    const/4 v2, 0x1

    const-string v3, "NOT_IN_DISCUSSION"

    const/16 v4, 0x539e    # 2.9996E-41f

    const-string v5, "not_in_discussion"

    invoke-direct {v0, v3, v2, v4, v5}, Lio/rong/imkit/RongIM$SentMessageErrorCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_IN_DISCUSSION:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    .line 1438
    new-instance v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;

    const/4 v3, 0x2

    const-string v4, "NOT_IN_GROUP"

    const/16 v5, 0x5786

    const-string v6, "not_in_group"

    invoke-direct {v0, v4, v3, v5, v6}, Lio/rong/imkit/RongIM$SentMessageErrorCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_IN_GROUP:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    .line 1442
    new-instance v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;

    const/4 v4, 0x3

    const-string v5, "FORBIDDEN_IN_GROUP"

    const/16 v6, 0x5788

    const-string v7, "forbidden_in_group"

    invoke-direct {v0, v5, v4, v6, v7}, Lio/rong/imkit/RongIM$SentMessageErrorCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->FORBIDDEN_IN_GROUP:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    .line 1446
    new-instance v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;

    const/4 v5, 0x4

    const-string v6, "NOT_IN_CHATROOM"

    const/16 v7, 0x5b6e

    const-string v8, "not_in_chatroom"

    invoke-direct {v0, v6, v5, v7, v8}, Lio/rong/imkit/RongIM$SentMessageErrorCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_IN_CHATROOM:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    .line 1451
    new-instance v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;

    const/4 v6, 0x5

    const-string v7, "REJECTED_BY_BLACKLIST"

    const/16 v8, 0x195

    const-string v9, "rejected by blacklist"

    invoke-direct {v0, v7, v6, v8, v9}, Lio/rong/imkit/RongIM$SentMessageErrorCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->REJECTED_BY_BLACKLIST:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    .line 1456
    new-instance v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;

    const/4 v7, 0x6

    const-string v8, "NOT_FOLLOWED"

    const/16 v9, 0x71b2

    const-string v10, "not followed"

    invoke-direct {v0, v8, v7, v9, v10}, Lio/rong/imkit/RongIM$SentMessageErrorCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_FOLLOWED:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    const/4 v0, 0x7

    new-array v0, v0, [Lio/rong/imkit/RongIM$SentMessageErrorCode;

    .line 1424
    sget-object v8, Lio/rong/imkit/RongIM$SentMessageErrorCode;->UNKNOWN:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    aput-object v8, v0, v1

    sget-object v1, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_IN_DISCUSSION:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_IN_GROUP:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    aput-object v1, v0, v3

    sget-object v1, Lio/rong/imkit/RongIM$SentMessageErrorCode;->FORBIDDEN_IN_GROUP:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_IN_CHATROOM:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    aput-object v1, v0, v5

    sget-object v1, Lio/rong/imkit/RongIM$SentMessageErrorCode;->REJECTED_BY_BLACKLIST:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    aput-object v1, v0, v6

    sget-object v1, Lio/rong/imkit/RongIM$SentMessageErrorCode;->NOT_FOLLOWED:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    aput-object v1, v0, v7

    sput-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->$VALUES:[Lio/rong/imkit/RongIM$SentMessageErrorCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1468
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1469
    iput p3, p0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->code:I

    .line 1470
    iput-object p4, p0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->msg:Ljava/lang/String;

    return-void
.end method

.method public static setValue(I)Lio/rong/imkit/RongIM$SentMessageErrorCode;
    .locals 5

    .line 1498
    invoke-static {}, Lio/rong/imkit/RongIM$SentMessageErrorCode;->values()[Lio/rong/imkit/RongIM$SentMessageErrorCode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 1499
    invoke-virtual {v3}, Lio/rong/imkit/RongIM$SentMessageErrorCode;->getValue()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1504
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SentMessageErrorCode---ErrorCode---code:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "RongIMClient"

    invoke-static {v0, p0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1506
    sget-object p0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->UNKNOWN:Lio/rong/imkit/RongIM$SentMessageErrorCode;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imkit/RongIM$SentMessageErrorCode;
    .locals 1

    .line 1424
    const-class v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imkit/RongIM$SentMessageErrorCode;

    return-object p0
.end method

.method public static values()[Lio/rong/imkit/RongIM$SentMessageErrorCode;
    .locals 1

    .line 1424
    sget-object v0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->$VALUES:[Lio/rong/imkit/RongIM$SentMessageErrorCode;

    invoke-virtual {v0}, [Lio/rong/imkit/RongIM$SentMessageErrorCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imkit/RongIM$SentMessageErrorCode;

    return-object v0
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 1488
    iget-object v0, p0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->msg:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()I
    .locals 1

    .line 1479
    iget v0, p0, Lio/rong/imkit/RongIM$SentMessageErrorCode;->code:I

    return v0
.end method
