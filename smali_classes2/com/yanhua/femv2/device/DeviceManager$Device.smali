.class public Lcom/yanhua/femv2/device/DeviceManager$Device;
.super Ljava/lang/Object;
.source "DeviceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/DeviceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Device"
.end annotation


# instance fields
.field public bHost:[B

.field public devName:Ljava/lang/String;

.field public m3GMODE:Ljava/lang/String;

.field public mAES:[B

.field public mConnected:Z

.field public mCurrentStep:Lcom/yanhua/femv2/device/business/FlowStep;

.field public mDTC:B

.field public mDeviceID:[B

.field public mDeviceVersion:[B

.field public mHost:Ljava/lang/String;

.field public mRequestRSA:[B

.field public mResponseRSA:[B

.field public mSTM8:Ljava/lang/String;

.field public mSecurityVersion:[B

.field public mSignal:B

.field public mUUID:[B

.field public mVersion:B

.field public mVoltage:Ljava/lang/String;

.field public mVoltageH:B

.field public mVoltageL:B

.field public sDeviceID:Ljava/lang/String;

.field public sDeviceVersion:Ljava/lang/String;

.field public sSecurityVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [B

    .line 48
    iput-object v1, p0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mDeviceID:[B

    const/4 v1, 0x6

    new-array v2, v1, [B

    .line 50
    iput-object v2, p0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mDeviceVersion:[B

    new-array v1, v1, [B

    .line 52
    iput-object v1, p0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSecurityVersion:[B

    const/16 v1, 0x100

    new-array v2, v1, [B

    .line 53
    iput-object v2, p0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mRequestRSA:[B

    new-array v1, v1, [B

    .line 54
    iput-object v1, p0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mResponseRSA:[B

    new-array v1, v0, [B

    .line 55
    iput-object v1, p0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mAES:[B

    new-array v0, v0, [B

    .line 56
    iput-object v0, p0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mUUID:[B

    const/4 v0, 0x0

    .line 64
    iput-byte v0, p0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mVoltageH:B

    .line 65
    iput-byte v0, p0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mVoltageL:B

    const-string v0, ""

    .line 66
    iput-object v0, p0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mVoltage:Ljava/lang/String;

    return-void
.end method
