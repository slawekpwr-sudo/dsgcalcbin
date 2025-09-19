.class public Lcom/yanhua/femv2/xml/mode/PinConfig;
.super Ljava/lang/Object;
.source "PinConfig.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;,
        Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;
    }
.end annotation


# instance fields
.field private helpPath:Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;

.field private name:Ljava/lang/String;

.field private pinTotal:I

.field private pins:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;",
            ">;"
        }
    .end annotation
.end field

.field private voltage:Ljava/lang/String;

.field private voltageIntFlag:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->pins:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addPins(Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;)V
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->pins:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 121
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public getHelpPath()Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->helpPath:Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;

    return-object v0
.end method

.method public getHelpPathWithVolFlag()Ljava/lang/String;
    .locals 3

    .line 126
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->helpPath:Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 128
    :cond_0
    iget v1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->voltageIntFlag:I

    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;->getObpPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;->getIcpPath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPinTotal()I
    .locals 1

    .line 108
    iget v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->pinTotal:I

    return v0
.end method

.method public getPins()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;",
            ">;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->pins:Ljava/util/List;

    return-object v0
.end method

.method public getVoltage()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->voltage:Ljava/lang/String;

    return-object v0
.end method

.method public getVoltageInt()I
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->voltage:Ljava/lang/String;

    if-eqz v0, :cond_3

    const-string v1, "3V3"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->voltage:Ljava/lang/String;

    const-string v1, "5V0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->voltage:Ljava/lang/String;

    const-string v1, "ICP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    goto :goto_0

    :cond_2
    const/4 v0, -0x2

    goto :goto_0

    :cond_3
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public getVoltageIntFlag()I
    .locals 1

    .line 100
    iget v0, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->voltageIntFlag:I

    return v0
.end method

.method public setHelpPath(Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->helpPath:Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->name:Ljava/lang/String;

    return-void
.end method

.method public setPinTotal(I)V
    .locals 0

    .line 112
    iput p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->pinTotal:I

    return-void
.end method

.method public setVoltage(Ljava/lang/String;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->voltage:Ljava/lang/String;

    return-void
.end method

.method public setVoltageIntFlag(I)V
    .locals 0

    .line 104
    iput p1, p0, Lcom/yanhua/femv2/xml/mode/PinConfig;->voltageIntFlag:I

    return-void
.end method
