.class public Lcom/yanhua/femv2/model/tech/BindDeviceInfo;
.super Ljava/lang/Object;
.source "BindDeviceInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private deviceId:Ljava/lang/String;

.field private deviceName:Ljava/lang/String;

.field private primary:Ljava/lang/String;

.field private type:I

.field private userName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p1, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->type:I

    .line 28
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->userName:Ljava/lang/String;

    .line 29
    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->deviceId:Ljava/lang/String;

    .line 30
    iput-object p5, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->primary:Ljava/lang/String;

    .line 31
    iput-object p4, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->deviceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDeviceId()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->deviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceName()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->deviceName:Ljava/lang/String;

    return-object v0
.end method

.method public getPrimary()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->primary:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 67
    iget v0, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->type:I

    return v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->userName:Ljava/lang/String;

    return-object v0
.end method

.method public setDeviceId(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->deviceId:Ljava/lang/String;

    return-void
.end method

.method public setDeviceName(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->deviceName:Ljava/lang/String;

    return-void
.end method

.method public setPrimary(Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->primary:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->type:I

    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/BindDeviceInfo;->userName:Ljava/lang/String;

    return-void
.end method
