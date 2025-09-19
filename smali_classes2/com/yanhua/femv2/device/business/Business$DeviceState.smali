.class public final enum Lcom/yanhua/femv2/device/business/Business$DeviceState;
.super Ljava/lang/Enum;
.source "Business.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/business/Business;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DeviceState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yanhua/femv2/device/business/Business$DeviceState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/yanhua/femv2/device/business/Business$DeviceState;

.field public static final enum NONE:Lcom/yanhua/femv2/device/business/Business$DeviceState;

.field public static final enum START_OK:Lcom/yanhua/femv2/device/business/Business$DeviceState;

.field public static final enum TRANS_FILE_DATA:Lcom/yanhua/femv2/device/business/Business$DeviceState;

.field public static final enum TRANS_FILE_DONE:Lcom/yanhua/femv2/device/business/Business$DeviceState;

.field public static final enum TRANS_FILE_INFO:Lcom/yanhua/femv2/device/business/Business$DeviceState;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 104
    new-instance v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1}, Lcom/yanhua/femv2/device/business/Business$DeviceState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;->NONE:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 108
    new-instance v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;

    const/4 v2, 0x1

    const-string v3, "START_OK"

    invoke-direct {v0, v3, v2}, Lcom/yanhua/femv2/device/business/Business$DeviceState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;->START_OK:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 112
    new-instance v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;

    const/4 v3, 0x2

    const-string v4, "TRANS_FILE_INFO"

    invoke-direct {v0, v4, v3}, Lcom/yanhua/femv2/device/business/Business$DeviceState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_INFO:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 116
    new-instance v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;

    const/4 v4, 0x3

    const-string v5, "TRANS_FILE_DATA"

    invoke-direct {v0, v5, v4}, Lcom/yanhua/femv2/device/business/Business$DeviceState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DATA:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 120
    new-instance v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;

    const/4 v5, 0x4

    const-string v6, "TRANS_FILE_DONE"

    invoke-direct {v0, v6, v5}, Lcom/yanhua/femv2/device/business/Business$DeviceState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DONE:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 100
    sget-object v6, Lcom/yanhua/femv2/device/business/Business$DeviceState;->NONE:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    aput-object v6, v0, v1

    sget-object v1, Lcom/yanhua/femv2/device/business/Business$DeviceState;->START_OK:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_INFO:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    aput-object v1, v0, v3

    sget-object v1, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DATA:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    aput-object v1, v0, v4

    sget-object v1, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DONE:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    aput-object v1, v0, v5

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;->$VALUES:[Lcom/yanhua/femv2/device/business/Business$DeviceState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 100
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yanhua/femv2/device/business/Business$DeviceState;
    .locals 1

    .line 100
    const-class v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/yanhua/femv2/device/business/Business$DeviceState;

    return-object p0
.end method

.method public static values()[Lcom/yanhua/femv2/device/business/Business$DeviceState;
    .locals 1

    .line 100
    sget-object v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;->$VALUES:[Lcom/yanhua/femv2/device/business/Business$DeviceState;

    invoke-virtual {v0}, [Lcom/yanhua/femv2/device/business/Business$DeviceState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/yanhua/femv2/device/business/Business$DeviceState;

    return-object v0
.end method
