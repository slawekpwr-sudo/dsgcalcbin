.class public final enum Lio/rong/imlib/model/Conversation$ConversationType;
.super Ljava/lang/Enum;
.source "Conversation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/model/Conversation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ConversationType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/model/Conversation$ConversationType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/model/Conversation$ConversationType;

.field public static final enum APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

.field public static final enum CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

.field public static final enum CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

.field public static final enum DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

.field public static final enum GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

.field public static final enum NONE:Lio/rong/imlib/model/Conversation$ConversationType;

.field public static final enum PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

.field public static final enum PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

.field public static final enum PUSH_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

.field public static final enum SYSTEM:Lio/rong/imlib/model/Conversation$ConversationType;


# instance fields
.field private name:Ljava/lang/String;

.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 529
    new-instance v0, Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v1, 0x0

    const-string v2, "NONE"

    const-string v3, "none"

    invoke-direct {v0, v2, v1, v1, v3}, Lio/rong/imlib/model/Conversation$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->NONE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 533
    new-instance v0, Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v2, 0x1

    const-string v3, "PRIVATE"

    const-string v4, "private"

    invoke-direct {v0, v3, v2, v2, v4}, Lio/rong/imlib/model/Conversation$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 538
    new-instance v0, Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v3, 0x2

    const-string v4, "DISCUSSION"

    const-string v5, "discussion"

    invoke-direct {v0, v4, v3, v3, v5}, Lio/rong/imlib/model/Conversation$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 543
    new-instance v0, Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v4, 0x3

    const-string v5, "GROUP"

    const-string v6, "group"

    invoke-direct {v0, v5, v4, v4, v6}, Lio/rong/imlib/model/Conversation$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 548
    new-instance v0, Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v5, 0x4

    const-string v6, "CHATROOM"

    const-string v7, "chatroom"

    invoke-direct {v0, v6, v5, v5, v7}, Lio/rong/imlib/model/Conversation$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 553
    new-instance v0, Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v6, 0x5

    const-string v7, "CUSTOMER_SERVICE"

    const-string v8, "customer_service"

    invoke-direct {v0, v7, v6, v6, v8}, Lio/rong/imlib/model/Conversation$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 558
    new-instance v0, Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v7, 0x6

    const-string v8, "SYSTEM"

    const-string v9, "system"

    invoke-direct {v0, v8, v7, v7, v9}, Lio/rong/imlib/model/Conversation$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->SYSTEM:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 563
    new-instance v0, Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v8, 0x7

    const-string v9, "APP_PUBLIC_SERVICE"

    const-string v10, "app_public_service"

    invoke-direct {v0, v9, v8, v8, v10}, Lio/rong/imlib/model/Conversation$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 568
    new-instance v0, Lio/rong/imlib/model/Conversation$ConversationType;

    const/16 v9, 0x8

    const-string v10, "PUBLIC_SERVICE"

    const-string v11, "public_service"

    invoke-direct {v0, v10, v9, v9, v11}, Lio/rong/imlib/model/Conversation$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 573
    new-instance v0, Lio/rong/imlib/model/Conversation$ConversationType;

    const/16 v10, 0x9

    const-string v11, "PUSH_SERVICE"

    const-string v12, "push_service"

    invoke-direct {v0, v11, v10, v10, v12}, Lio/rong/imlib/model/Conversation$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->PUSH_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    const/16 v0, 0xa

    new-array v0, v0, [Lio/rong/imlib/model/Conversation$ConversationType;

    .line 527
    sget-object v11, Lio/rong/imlib/model/Conversation$ConversationType;->NONE:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v11, v0, v1

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v1, v0, v3

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v1, v0, v5

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v1, v0, v6

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->SYSTEM:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v1, v0, v7

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v1, v0, v8

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v1, v0, v9

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PUSH_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    aput-object v1, v0, v10

    sput-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->$VALUES:[Lio/rong/imlib/model/Conversation$ConversationType;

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

    .line 584
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x1

    .line 576
    iput p1, p0, Lio/rong/imlib/model/Conversation$ConversationType;->value:I

    const-string p1, ""

    .line 577
    iput-object p1, p0, Lio/rong/imlib/model/Conversation$ConversationType;->name:Ljava/lang/String;

    .line 585
    iput p3, p0, Lio/rong/imlib/model/Conversation$ConversationType;->value:I

    .line 586
    iput-object p4, p0, Lio/rong/imlib/model/Conversation$ConversationType;->name:Ljava/lang/String;

    return-void
.end method

.method public static setValue(I)Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 5

    .line 614
    invoke-static {}, Lio/rong/imlib/model/Conversation$ConversationType;->values()[Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 615
    invoke-virtual {v3}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 619
    :cond_1
    sget-object p0, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 527
    const-class v0, Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/model/Conversation$ConversationType;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 527
    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->$VALUES:[Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0}, [Lio/rong/imlib/model/Conversation$ConversationType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/model/Conversation$ConversationType;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 604
    iget-object v0, p0, Lio/rong/imlib/model/Conversation$ConversationType;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()I
    .locals 1

    .line 595
    iget v0, p0, Lio/rong/imlib/model/Conversation$ConversationType;->value:I

    return v0
.end method
