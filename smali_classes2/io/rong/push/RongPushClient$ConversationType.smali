.class public final enum Lio/rong/push/RongPushClient$ConversationType;
.super Ljava/lang/Enum;
.source "RongPushClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/push/RongPushClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ConversationType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/push/RongPushClient$ConversationType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/push/RongPushClient$ConversationType;

.field public static final enum APP_PUBLIC_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

.field public static final enum CHATROOM:Lio/rong/push/RongPushClient$ConversationType;

.field public static final enum CUSTOMER_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

.field public static final enum DISCUSSION:Lio/rong/push/RongPushClient$ConversationType;

.field public static final enum GROUP:Lio/rong/push/RongPushClient$ConversationType;

.field public static final enum NONE:Lio/rong/push/RongPushClient$ConversationType;

.field public static final enum PRIVATE:Lio/rong/push/RongPushClient$ConversationType;

.field public static final enum PUBLIC_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

.field public static final enum PUSH_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

.field public static final enum SYSTEM:Lio/rong/push/RongPushClient$ConversationType;


# instance fields
.field private name:Ljava/lang/String;

.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 636
    new-instance v0, Lio/rong/push/RongPushClient$ConversationType;

    const/4 v1, 0x0

    const-string v2, "NONE"

    const-string v3, "none"

    invoke-direct {v0, v2, v1, v1, v3}, Lio/rong/push/RongPushClient$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->NONE:Lio/rong/push/RongPushClient$ConversationType;

    .line 640
    new-instance v0, Lio/rong/push/RongPushClient$ConversationType;

    const/4 v2, 0x1

    const-string v3, "PRIVATE"

    const-string v4, "private"

    invoke-direct {v0, v3, v2, v2, v4}, Lio/rong/push/RongPushClient$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->PRIVATE:Lio/rong/push/RongPushClient$ConversationType;

    .line 645
    new-instance v0, Lio/rong/push/RongPushClient$ConversationType;

    const/4 v3, 0x2

    const-string v4, "DISCUSSION"

    const-string v5, "discussion"

    invoke-direct {v0, v4, v3, v3, v5}, Lio/rong/push/RongPushClient$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->DISCUSSION:Lio/rong/push/RongPushClient$ConversationType;

    .line 650
    new-instance v0, Lio/rong/push/RongPushClient$ConversationType;

    const/4 v4, 0x3

    const-string v5, "GROUP"

    const-string v6, "group"

    invoke-direct {v0, v5, v4, v4, v6}, Lio/rong/push/RongPushClient$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->GROUP:Lio/rong/push/RongPushClient$ConversationType;

    .line 655
    new-instance v0, Lio/rong/push/RongPushClient$ConversationType;

    const/4 v5, 0x4

    const-string v6, "CHATROOM"

    const-string v7, "chatroom"

    invoke-direct {v0, v6, v5, v5, v7}, Lio/rong/push/RongPushClient$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->CHATROOM:Lio/rong/push/RongPushClient$ConversationType;

    .line 660
    new-instance v0, Lio/rong/push/RongPushClient$ConversationType;

    const/4 v6, 0x5

    const-string v7, "CUSTOMER_SERVICE"

    const-string v8, "customer_service"

    invoke-direct {v0, v7, v6, v6, v8}, Lio/rong/push/RongPushClient$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->CUSTOMER_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

    .line 665
    new-instance v0, Lio/rong/push/RongPushClient$ConversationType;

    const/4 v7, 0x6

    const-string v8, "SYSTEM"

    const-string v9, "system"

    invoke-direct {v0, v8, v7, v7, v9}, Lio/rong/push/RongPushClient$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->SYSTEM:Lio/rong/push/RongPushClient$ConversationType;

    .line 670
    new-instance v0, Lio/rong/push/RongPushClient$ConversationType;

    const/4 v8, 0x7

    const-string v9, "APP_PUBLIC_SERVICE"

    const-string v10, "app_public_service"

    invoke-direct {v0, v9, v8, v8, v10}, Lio/rong/push/RongPushClient$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

    .line 675
    new-instance v0, Lio/rong/push/RongPushClient$ConversationType;

    const/16 v9, 0x8

    const-string v10, "PUBLIC_SERVICE"

    const-string v11, "public_service"

    invoke-direct {v0, v10, v9, v9, v11}, Lio/rong/push/RongPushClient$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->PUBLIC_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

    .line 680
    new-instance v0, Lio/rong/push/RongPushClient$ConversationType;

    const/16 v10, 0x9

    const-string v11, "PUSH_SERVICE"

    const-string v12, "push_service"

    invoke-direct {v0, v11, v10, v10, v12}, Lio/rong/push/RongPushClient$ConversationType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->PUSH_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

    const/16 v0, 0xa

    new-array v0, v0, [Lio/rong/push/RongPushClient$ConversationType;

    .line 634
    sget-object v11, Lio/rong/push/RongPushClient$ConversationType;->NONE:Lio/rong/push/RongPushClient$ConversationType;

    aput-object v11, v0, v1

    sget-object v1, Lio/rong/push/RongPushClient$ConversationType;->PRIVATE:Lio/rong/push/RongPushClient$ConversationType;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/push/RongPushClient$ConversationType;->DISCUSSION:Lio/rong/push/RongPushClient$ConversationType;

    aput-object v1, v0, v3

    sget-object v1, Lio/rong/push/RongPushClient$ConversationType;->GROUP:Lio/rong/push/RongPushClient$ConversationType;

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/push/RongPushClient$ConversationType;->CHATROOM:Lio/rong/push/RongPushClient$ConversationType;

    aput-object v1, v0, v5

    sget-object v1, Lio/rong/push/RongPushClient$ConversationType;->CUSTOMER_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

    aput-object v1, v0, v6

    sget-object v1, Lio/rong/push/RongPushClient$ConversationType;->SYSTEM:Lio/rong/push/RongPushClient$ConversationType;

    aput-object v1, v0, v7

    sget-object v1, Lio/rong/push/RongPushClient$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

    aput-object v1, v0, v8

    sget-object v1, Lio/rong/push/RongPushClient$ConversationType;->PUBLIC_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

    aput-object v1, v0, v9

    sget-object v1, Lio/rong/push/RongPushClient$ConversationType;->PUSH_SERVICE:Lio/rong/push/RongPushClient$ConversationType;

    aput-object v1, v0, v10

    sput-object v0, Lio/rong/push/RongPushClient$ConversationType;->$VALUES:[Lio/rong/push/RongPushClient$ConversationType;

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

    .line 691
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x1

    .line 683
    iput p1, p0, Lio/rong/push/RongPushClient$ConversationType;->value:I

    const-string p1, ""

    .line 684
    iput-object p1, p0, Lio/rong/push/RongPushClient$ConversationType;->name:Ljava/lang/String;

    .line 692
    iput p3, p0, Lio/rong/push/RongPushClient$ConversationType;->value:I

    .line 693
    iput-object p4, p0, Lio/rong/push/RongPushClient$ConversationType;->name:Ljava/lang/String;

    return-void
.end method

.method public static setValue(I)Lio/rong/push/RongPushClient$ConversationType;
    .locals 5

    .line 721
    invoke-static {}, Lio/rong/push/RongPushClient$ConversationType;->values()[Lio/rong/push/RongPushClient$ConversationType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 722
    invoke-virtual {v3}, Lio/rong/push/RongPushClient$ConversationType;->getValue()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 726
    :cond_1
    sget-object p0, Lio/rong/push/RongPushClient$ConversationType;->PRIVATE:Lio/rong/push/RongPushClient$ConversationType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/push/RongPushClient$ConversationType;
    .locals 1

    .line 634
    const-class v0, Lio/rong/push/RongPushClient$ConversationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/push/RongPushClient$ConversationType;

    return-object p0
.end method

.method public static values()[Lio/rong/push/RongPushClient$ConversationType;
    .locals 1

    .line 634
    sget-object v0, Lio/rong/push/RongPushClient$ConversationType;->$VALUES:[Lio/rong/push/RongPushClient$ConversationType;

    invoke-virtual {v0}, [Lio/rong/push/RongPushClient$ConversationType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/push/RongPushClient$ConversationType;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 711
    iget-object v0, p0, Lio/rong/push/RongPushClient$ConversationType;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()I
    .locals 1

    .line 702
    iget v0, p0, Lio/rong/push/RongPushClient$ConversationType;->value:I

    return v0
.end method
