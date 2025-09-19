.class public Lcom/yanhua/femv2/device/DeviceManager;
.super Ljava/lang/Object;
.source "DeviceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/device/DeviceManager$Device;
    }
.end annotation


# static fields
.field public static final HARDWARE_TCP_PORT_BIOS:I = 0x1772

.field public static final HARDWARE_UDP_PORT:I = 0x1771

.field public static final LENGTH_AES:I = 0x10

.field public static final LENGTH_DEVICE_ID:I = 0x10

.field public static final LENGTH_DEVICE_VERSION:I = 0x6

.field public static final LENGTH_RSA:I = 0x100

.field public static final LENGTH_SECURITY_VERSION:I = 0x6

.field public static final LENGTH_UUID:I = 0x10

.field public static final LENGTH_VERSION:I = 0x1

.field public static final RESTART_ACTION:Ljava/lang/String; = "COM.YANHUA.FEM.UDP.RESTART"

.field private static mDevice:Lcom/yanhua/femv2/device/DeviceManager$Device;

.field public static mInstance:Lcom/yanhua/femv2/device/DeviceManager;

.field private static mUDP:Lcom/yanhua/femv2/device/udp/UDPProcessor;


# instance fields
.field private cDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor$UDPProcessorFactory;->create()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/DeviceManager;->mUDP:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    .line 29
    new-instance v0, Lcom/yanhua/femv2/device/DeviceManager$Device;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/DeviceManager$Device;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/device/DeviceManager;->mDevice:Lcom/yanhua/femv2/device/DeviceManager$Device;

    .line 31
    new-instance v0, Lcom/yanhua/femv2/device/DeviceManager;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/DeviceManager;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/device/DeviceManager;->mInstance:Lcom/yanhua/femv2/device/DeviceManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;
    .locals 1

    .line 17
    sget-object v0, Lcom/yanhua/femv2/device/DeviceManager;->mUDP:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    return-object v0
.end method

.method public static device()Lcom/yanhua/femv2/device/DeviceManager$Device;
    .locals 1

    .line 34
    sget-object v0, Lcom/yanhua/femv2/device/DeviceManager;->mDevice:Lcom/yanhua/femv2/device/DeviceManager$Device;

    return-object v0
.end method

.method public static getInstance()Lcom/yanhua/femv2/device/DeviceManager;
    .locals 1

    .line 84
    sget-object v0, Lcom/yanhua/femv2/device/DeviceManager;->mInstance:Lcom/yanhua/femv2/device/DeviceManager;

    return-object v0
.end method


# virtual methods
.method public getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/yanhua/femv2/device/DeviceManager;->cDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    return-object v0
.end method

.method public setDeviceInfo(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/yanhua/femv2/device/DeviceManager;->cDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    return-void
.end method
