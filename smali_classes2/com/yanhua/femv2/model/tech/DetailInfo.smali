.class public Lcom/yanhua/femv2/model/tech/DetailInfo;
.super Lcom/yanhua/femv2/model/tech/BasicInfo;
.source "DetailInfo.java"


# static fields
.field public static final MAN:I = 0x1

.field public static final UNKNOW:I = 0x0

.field public static final WOMAN:I = 0x2


# instance fields
.field private address:Ljava/lang/String;

.field private company:Ljava/lang/String;

.field private contact:Ljava/lang/String;

.field private email:Ljava/lang/String;

.field private realName:Ljava/lang/String;

.field private sex:I

.field private zoneCode:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/model/tech/BasicInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 39
    iput p4, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->sex:I

    .line 40
    iput-object p5, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->email:Ljava/lang/String;

    .line 41
    iput-object p6, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->address:Ljava/lang/String;

    .line 42
    iput-object p7, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->company:Ljava/lang/String;

    .line 43
    iput-object p8, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->realName:Ljava/lang/String;

    .line 44
    iput-object p9, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->contact:Ljava/lang/String;

    .line 45
    iput-object p10, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->zoneCode:Ljava/lang/String;

    return-void
.end method

.method public static getSexInt(Landroid/content/Context;Ljava/lang/String;)I
    .locals 1

    const v0, 0x7f10022f

    .line 132
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const v0, 0x7f1005c6

    .line 134
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static getSexStr(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2

    const v0, 0x7f100578

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    .line 127
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const p1, 0x7f1005c6

    .line 123
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const p1, 0x7f10022f

    .line 121
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 125
    :cond_2
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static obtainWithNetJson(ILorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/DetailInfo;
    .locals 12

    .line 50
    new-instance v11, Lcom/yanhua/femv2/model/tech/DetailInfo;

    const-string v0, "nickName"

    .line 51
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "icon"

    .line 52
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "sex"

    .line 53
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v0, "email"

    .line 54
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v0, "address"

    .line 55
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v0, "company"

    .line 56
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v0, "realName"

    .line 57
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v0, "contact"

    .line 58
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v0, "zone"

    .line 59
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v0, v11

    move v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/yanhua/femv2/model/tech/DetailInfo;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v11
.end method


# virtual methods
.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getCompany()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->company:Ljava/lang/String;

    return-object v0
.end method

.method public getContact()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->contact:Ljava/lang/String;

    return-object v0
.end method

.method public getEmail()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->email:Ljava/lang/String;

    return-object v0
.end method

.method public getRealName()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->realName:Ljava/lang/String;

    return-object v0
.end method

.method public getSex()I
    .locals 1

    .line 63
    iget v0, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->sex:I

    return v0
.end method

.method public getZoneCode()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->zoneCode:Ljava/lang/String;

    return-object v0
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->address:Ljava/lang/String;

    return-void
.end method

.method public setCompany(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->company:Ljava/lang/String;

    return-void
.end method

.method public setContact(Ljava/lang/String;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->contact:Ljava/lang/String;

    return-void
.end method

.method public setEmail(Ljava/lang/String;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->email:Ljava/lang/String;

    return-void
.end method

.method public setRealName(Ljava/lang/String;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->realName:Ljava/lang/String;

    return-void
.end method

.method public setSex(I)V
    .locals 0

    .line 67
    iput p1, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->sex:I

    return-void
.end method

.method public setZoneCode(Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/DetailInfo;->zoneCode:Ljava/lang/String;

    return-void
.end method
