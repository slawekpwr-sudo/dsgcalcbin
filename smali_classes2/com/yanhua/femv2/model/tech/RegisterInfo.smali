.class public Lcom/yanhua/femv2/model/tech/RegisterInfo;
.super Ljava/lang/Object;
.source "RegisterInfo.java"


# instance fields
.field private address:Ljava/lang/String;

.field private authType:I

.field private captcha:Ljava/lang/String;

.field private company:Ljava/lang/String;

.field private devIMEI:Ljava/lang/String;

.field private devId:Ljava/lang/String;

.field private devName:Ljava/lang/String;

.field private email:Ljava/lang/String;

.field private nickName:Ljava/lang/String;

.field private password:Ljava/lang/String;

.field private userName:Ljava/lang/String;

.field private zone:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->zone:Ljava/lang/String;

    .line 28
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->userName:Ljava/lang/String;

    .line 29
    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->password:Ljava/lang/String;

    .line 30
    iput-object p4, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->captcha:Ljava/lang/String;

    .line 31
    iput-object p5, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->email:Ljava/lang/String;

    .line 32
    iput-object p6, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->company:Ljava/lang/String;

    .line 33
    iput-object p7, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->address:Ljava/lang/String;

    .line 34
    iput p8, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->authType:I

    .line 35
    iput-object p9, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->devId:Ljava/lang/String;

    .line 36
    iput-object p10, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->devName:Ljava/lang/String;

    .line 37
    iput-object p11, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->devIMEI:Ljava/lang/String;

    .line 38
    iput-object p12, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->nickName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthType()I
    .locals 1

    .line 98
    iget v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->authType:I

    return v0
.end method

.method public getCaptcha()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->captcha:Ljava/lang/String;

    return-object v0
.end method

.method public getCompany()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->company:Ljava/lang/String;

    return-object v0
.end method

.method public getDevIMEI()Ljava/lang/String;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->devIMEI:Ljava/lang/String;

    return-object v0
.end method

.method public getDevId()Ljava/lang/String;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->devId:Ljava/lang/String;

    return-object v0
.end method

.method public getDevName()Ljava/lang/String;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->devName:Ljava/lang/String;

    return-object v0
.end method

.method public getEmail()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->email:Ljava/lang/String;

    return-object v0
.end method

.method public getNickName()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->nickName:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->userName:Ljava/lang/String;

    return-object v0
.end method

.method public getZone()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->zone:Ljava/lang/String;

    return-object v0
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->address:Ljava/lang/String;

    return-void
.end method

.method public setAuthType(I)V
    .locals 0

    .line 102
    iput p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->authType:I

    return-void
.end method

.method public setCaptcha(Ljava/lang/String;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->captcha:Ljava/lang/String;

    return-void
.end method

.method public setCompany(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->company:Ljava/lang/String;

    return-void
.end method

.method public setDevIMEI(Ljava/lang/String;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->devIMEI:Ljava/lang/String;

    return-void
.end method

.method public setDevId(Ljava/lang/String;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->devId:Ljava/lang/String;

    return-void
.end method

.method public setDevName(Ljava/lang/String;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->devName:Ljava/lang/String;

    return-void
.end method

.method public setEmail(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->email:Ljava/lang/String;

    return-void
.end method

.method public setNickName(Ljava/lang/String;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->nickName:Ljava/lang/String;

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->password:Ljava/lang/String;

    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->userName:Ljava/lang/String;

    return-void
.end method

.method public setZone(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/RegisterInfo;->zone:Ljava/lang/String;

    return-void
.end method
