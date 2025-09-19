.class public Lcom/yanhua/femv2/xml/mode/MenualNode;
.super Ljava/lang/Object;
.source "MenualNode.java"


# instance fields
.field private address:Ljava/lang/String;

.field private dev:Ljava/lang/String;

.field private ecu:Ljava/lang/String;

.field private ecuType:Ljava/lang/String;

.field private functionId:Ljava/lang/String;

.field private lic:Ljava/lang/String;

.field private pub:Ljava/lang/String;

.field private pubType:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->address:Ljava/lang/String;

    .line 19
    iput-object p2, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->ecu:Ljava/lang/String;

    .line 20
    iput-object p3, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->ecuType:Ljava/lang/String;

    .line 21
    iput-object p4, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->pub:Ljava/lang/String;

    .line 22
    iput-object p5, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->pubType:Ljava/lang/String;

    .line 23
    iput-object p6, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->functionId:Ljava/lang/String;

    .line 24
    iput-object p7, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->lic:Ljava/lang/String;

    .line 25
    iput-object p8, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->dev:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getDev()Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->dev:Ljava/lang/String;

    return-object v0
.end method

.method public getEcu()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->ecu:Ljava/lang/String;

    return-object v0
.end method

.method public getEcuType()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->ecuType:Ljava/lang/String;

    return-object v0
.end method

.method public getFunctionId()Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->functionId:Ljava/lang/String;

    return-object v0
.end method

.method public getLic()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->lic:Ljava/lang/String;

    return-object v0
.end method

.method public getPub()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->pub:Ljava/lang/String;

    return-object v0
.end method

.method public getPubType()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->pubType:Ljava/lang/String;

    return-object v0
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->address:Ljava/lang/String;

    return-void
.end method

.method public setDev(Ljava/lang/String;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->dev:Ljava/lang/String;

    return-void
.end method

.method public setEcu(Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->ecu:Ljava/lang/String;

    return-void
.end method

.method public setEcuType(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->ecuType:Ljava/lang/String;

    return-void
.end method

.method public setFunctionId(Ljava/lang/String;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->functionId:Ljava/lang/String;

    return-void
.end method

.method public setLic(Ljava/lang/String;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->lic:Ljava/lang/String;

    return-void
.end method

.method public setPub(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->pub:Ljava/lang/String;

    return-void
.end method

.method public setPubType(Ljava/lang/String;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/MenualNode;->pubType:Ljava/lang/String;

    return-void
.end method
