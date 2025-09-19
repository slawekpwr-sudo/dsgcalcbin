.class public Lcom/yanhua/femv2/model/hex/DevConnInfo;
.super Ljava/lang/Object;
.source "DevConnInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private args2:[Ljava/lang/String;

.field private config:Lcom/yanhua/femv2/xml/mode/PinConfig;

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/yanhua/femv2/model/hex/DevConnInfo;->name:Ljava/lang/String;

    .line 30
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/model/hex/DevConnInfo;->getHelpConfig(Ljava/lang/String;)Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/model/hex/DevConnInfo;->config:Lcom/yanhua/femv2/xml/mode/PinConfig;

    return-void
.end method

.method private getHelpConfig(Ljava/lang/String;)Lcom/yanhua/femv2/xml/mode/PinConfig;
    .locals 6

    const-string v0, ""

    const-string v1, "\\s+"

    .line 61
    :try_start_0
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "ICProg"

    .line 62
    invoke-static {v4}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "Eeprom"

    .line 63
    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x1

    aput-object p1, v3, v4

    .line 62
    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 67
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 68
    invoke-static {}, Lcom/yanhua/femv2/xml/XmlManager;->clearRootNode()V

    .line 69
    invoke-static {p1, v3}, Lcom/yanhua/femv2/xml/XmlManager;->readXML(Ljava/lang/String;Ljava/util/List;)V

    .line 73
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;

    invoke-virtual {v3}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->getN()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/model/hex/DevConnInfo;->args2:[Ljava/lang/String;

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/DevConnInfo;->args2:[Ljava/lang/String;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    new-array v1, v2, [Ljava/lang/String;

    .line 75
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFolderName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v5

    aput-object v0, v1, v4

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 76
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/yanhua/femv2/xml/XmlManager;->parserXml(Ljava/io/File;)Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 78
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public getArgs2()[Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/DevConnInfo;->args2:[Ljava/lang/String;

    return-object v0
.end method

.method public getConfig()Lcom/yanhua/femv2/xml/mode/PinConfig;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/DevConnInfo;->config:Lcom/yanhua/femv2/xml/mode/PinConfig;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/DevConnInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public setArgs2([Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/yanhua/femv2/model/hex/DevConnInfo;->args2:[Ljava/lang/String;

    return-void
.end method

.method public setConfig(Lcom/yanhua/femv2/xml/mode/PinConfig;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/yanhua/femv2/model/hex/DevConnInfo;->config:Lcom/yanhua/femv2/xml/mode/PinConfig;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/yanhua/femv2/model/hex/DevConnInfo;->name:Ljava/lang/String;

    return-void
.end method
