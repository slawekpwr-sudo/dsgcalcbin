.class public Lcom/yanhua/femv2/device/mode/DeviceInfo;
.super Ljava/lang/Object;
.source "DeviceInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private deviceVersionType:I

.field private loadDevStatue:I

.field private m3GMODE:Ljava/lang/String;

.field private mACDPVersion:Ljava/lang/String;

.field private mDeviceID:Ljava/lang/String;

.field private mIp:Ljava/lang/String;

.field private mIsCheck:Z

.field private mMac:Ljava/lang/String;

.field private mSTM8:Ljava/lang/String;

.field private mTime:J

.field private mVersion:B

.field private mVersionInfo:Ljava/lang/String;

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mMac:Ljava/lang/String;

    .line 37
    iput-object p2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mIp:Ljava/lang/String;

    .line 38
    iput-wide p3, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mTime:J

    return-void
.end method


# virtual methods
.method public get3GMODE()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->m3GMODE:Ljava/lang/String;

    return-object v0
.end method

.method public getACDPVersion()Ljava/lang/String;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mACDPVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceID()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mDeviceID:Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceVersionType()I
    .locals 1

    .line 128
    iget v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->deviceVersionType:I

    return v0
.end method

.method public getIp()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mIp:Ljava/lang/String;

    return-object v0
.end method

.method public getLoadDevStatue()I
    .locals 1

    .line 136
    iget v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->loadDevStatue:I

    return v0
.end method

.method public getMac()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mMac:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getSTM8()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mSTM8:Ljava/lang/String;

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 66
    iget-wide v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mTime:J

    return-wide v0
.end method

.method public getVersion()B
    .locals 1

    .line 98
    iget-byte v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mVersion:B

    return v0
.end method

.method public getVersionInfo()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mVersionInfo:Ljava/lang/String;

    return-object v0
.end method

.method public isCheck()Z
    .locals 1

    .line 109
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mIsCheck:Z

    return v0
.end method

.method public set3GMODE(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->m3GMODE:Ljava/lang/String;

    return-void
.end method

.method public setACDPVersion(Ljava/lang/String;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mACDPVersion:Ljava/lang/String;

    return-void
.end method

.method public setDeviceID(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mDeviceID:Ljava/lang/String;

    return-void
.end method

.method public setDeviceVersionType(I)V
    .locals 0

    .line 132
    iput p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->deviceVersionType:I

    return-void
.end method

.method public setIp(Ljava/lang/String;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mIp:Ljava/lang/String;

    return-void
.end method

.method public setIsCheck(Z)V
    .locals 0

    .line 106
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mIsCheck:Z

    return-void
.end method

.method public setLoadDevStatue(I)V
    .locals 0

    .line 140
    iput p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->loadDevStatue:I

    return-void
.end method

.method public setMac(Ljava/lang/String;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mMac:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public setSTM8(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mSTM8:Ljava/lang/String;

    return-void
.end method

.method public setTime(J)V
    .locals 0

    .line 70
    iput-wide p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mTime:J

    return-void
.end method

.method public setVersion(B)V
    .locals 0

    .line 102
    iput-byte p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mVersion:B

    return-void
.end method

.method public setVersionInfo(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mVersionInfo:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DeviceInfo{mMac=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mMac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mIp=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mIp:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mTime="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mTime:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", mDeviceID=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mDeviceID:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mSTM8=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mSTM8:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", m3GMODE=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->m3GMODE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mVersion="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mVersion:B

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mIsCheck="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mIsCheck:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", name=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mVersionInfo=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mVersionInfo:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mACDPVersion=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->mACDPVersion:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", deviceVersionType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->deviceVersionType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", loadDevStatue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfo;->loadDevStatue:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
