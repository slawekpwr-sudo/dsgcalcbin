.class public Lcom/yanhua/femv2/xml/xml/XmlCarMode;
.super Ljava/lang/Object;
.source "XmlCarMode.java"


# instance fields
.field private attr:Ljava/lang/String;

.field private chipIndex:[B

.field private memorySize:[B

.field private n:Ljava/lang/String;

.field private serIndex:[B


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAttr()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->attr:Ljava/lang/String;

    return-object v0
.end method

.method public getChipIndex()[B
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->chipIndex:[B

    return-object v0
.end method

.method public getMemorySize()[B
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->memorySize:[B

    return-object v0
.end method

.method public getN()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->n:Ljava/lang/String;

    return-object v0
.end method

.method public getSerIndex()[B
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->serIndex:[B

    return-object v0
.end method

.method public setAttr(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->attr:Ljava/lang/String;

    return-void
.end method

.method public setChipIndex([B)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->chipIndex:[B

    return-void
.end method

.method public setMemorySize([B)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->memorySize:[B

    return-void
.end method

.method public setN(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->n:Ljava/lang/String;

    return-void
.end method

.method public setSerIndex([B)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->serIndex:[B

    return-void
.end method
