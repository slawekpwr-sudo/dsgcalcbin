.class public final enum Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;
.super Ljava/lang/Enum;
.source "ConstDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/acdp2tcp/ConstDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DeviceActionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

.field public static final enum ACDP_II:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

.field public static final enum MINI_ACDP:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

.field public static final enum UNCONNECT:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;


# instance fields
.field public value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 17
    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    const/4 v1, 0x0

    const-string v2, "UNCONNECT"

    const/4 v3, -0x1

    invoke-direct {v0, v2, v1, v3}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->UNCONNECT:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    .line 18
    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    const/4 v2, 0x1

    const-string v3, "MINI_ACDP"

    invoke-direct {v0, v3, v2, v2}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->MINI_ACDP:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    .line 19
    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    const/4 v3, 0x2

    const-string v4, "ACDP_II"

    invoke-direct {v0, v4, v3, v3}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->ACDP_II:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    .line 16
    sget-object v4, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->UNCONNECT:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    aput-object v4, v0, v1

    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->MINI_ACDP:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->ACDP_II:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->$VALUES:[Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 22
    iput p3, p0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;
    .locals 1

    .line 16
    const-class v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    return-object p0
.end method

.method public static values()[Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;
    .locals 1

    .line 16
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->$VALUES:[Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    invoke-virtual {v0}, [Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->value:I

    return v0
.end method
