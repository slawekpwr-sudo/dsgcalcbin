.class public Lcom/yanhua/femv2/support/HexCarArg;
.super Ljava/lang/Object;
.source "HexCarArg.java"


# instance fields
.field address:Ljava/lang/String;

.field dev:Ljava/lang/String;

.field ecu:Ljava/lang/String;

.field functionId:Ljava/lang/String;

.field lic:Ljava/lang/String;

.field name:Ljava/lang/String;

.field pub:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/yanhua/femv2/support/HexCarArg;->name:Ljava/lang/String;

    .line 19
    iput-object p2, p0, Lcom/yanhua/femv2/support/HexCarArg;->address:Ljava/lang/String;

    .line 20
    iput-object p3, p0, Lcom/yanhua/femv2/support/HexCarArg;->ecu:Ljava/lang/String;

    .line 21
    iput-object p4, p0, Lcom/yanhua/femv2/support/HexCarArg;->pub:Ljava/lang/String;

    .line 22
    iput-object p5, p0, Lcom/yanhua/femv2/support/HexCarArg;->functionId:Ljava/lang/String;

    .line 23
    iput-object p6, p0, Lcom/yanhua/femv2/support/HexCarArg;->dev:Ljava/lang/String;

    .line 24
    iput-object p7, p0, Lcom/yanhua/femv2/support/HexCarArg;->lic:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/yanhua/femv2/support/HexCarArg;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getDev()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/yanhua/femv2/support/HexCarArg;->dev:Ljava/lang/String;

    return-object v0
.end method

.method public getEcu()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/yanhua/femv2/support/HexCarArg;->ecu:Ljava/lang/String;

    return-object v0
.end method

.method public getFunctionId()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/support/HexCarArg;->functionId:Ljava/lang/String;

    return-object v0
.end method

.method public getLic()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/support/HexCarArg;->lic:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/yanhua/femv2/support/HexCarArg;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPub()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/yanhua/femv2/support/HexCarArg;->pub:Ljava/lang/String;

    return-object v0
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/yanhua/femv2/support/HexCarArg;->address:Ljava/lang/String;

    return-void
.end method

.method public setDev(Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/yanhua/femv2/support/HexCarArg;->dev:Ljava/lang/String;

    return-void
.end method

.method public setEcu(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/yanhua/femv2/support/HexCarArg;->ecu:Ljava/lang/String;

    return-void
.end method

.method public setFunctionId(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/yanhua/femv2/support/HexCarArg;->functionId:Ljava/lang/String;

    return-void
.end method

.method public setLic(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/yanhua/femv2/support/HexCarArg;->lic:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/support/HexCarArg;->name:Ljava/lang/String;

    return-void
.end method

.method public setPub(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/yanhua/femv2/support/HexCarArg;->pub:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HexCarArg{name=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/support/HexCarArg;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", address=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/support/HexCarArg;->address:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", ecu=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/support/HexCarArg;->ecu:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", pub=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/support/HexCarArg;->pub:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", functionId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/support/HexCarArg;->functionId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", dev=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/support/HexCarArg;->dev:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", lic=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/support/HexCarArg;->lic:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
