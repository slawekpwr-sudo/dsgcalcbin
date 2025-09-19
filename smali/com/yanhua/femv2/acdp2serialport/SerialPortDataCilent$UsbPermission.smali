.class final enum Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;
.super Ljava/lang/Enum;
.source "SerialPortDataCilent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "UsbPermission"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

.field public static final enum Denied:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

.field public static final enum Granted:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

.field public static final enum Requested:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

.field public static final enum Unknown:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 57
    new-instance v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    const/4 v1, 0x0

    const-string v2, "Unknown"

    invoke-direct {v0, v2, v1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->Unknown:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    new-instance v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    const/4 v2, 0x1

    const-string v3, "Requested"

    invoke-direct {v0, v3, v2}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->Requested:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    new-instance v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    const/4 v3, 0x2

    const-string v4, "Granted"

    invoke-direct {v0, v4, v3}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->Granted:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    new-instance v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    const/4 v4, 0x3

    const-string v5, "Denied"

    invoke-direct {v0, v5, v4}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->Denied:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    sget-object v5, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->Unknown:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    aput-object v5, v0, v1

    sget-object v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->Requested:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    aput-object v1, v0, v2

    sget-object v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->Granted:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    aput-object v1, v0, v3

    sget-object v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->Denied:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    aput-object v1, v0, v4

    sput-object v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->$VALUES:[Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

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

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;
    .locals 1

    .line 57
    const-class v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    return-object p0
.end method

.method public static values()[Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;
    .locals 1

    .line 57
    sget-object v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->$VALUES:[Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    invoke-virtual {v0}, [Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$UsbPermission;

    return-object v0
.end method
