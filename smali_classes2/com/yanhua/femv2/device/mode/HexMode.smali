.class public Lcom/yanhua/femv2/device/mode/HexMode;
.super Ljava/lang/Object;
.source "HexMode.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private address:Ljava/lang/String;

.field private addressInt:I

.field private ascii:Ljava/lang/String;

.field private cursorPosition:I

.field private data:Ljava/lang/String;

.field private dataByte:[B

.field private isChange:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private originBytes:[B

.field private selectEnd:I

.field private selectStart:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 23
    iput v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->selectStart:I

    .line 24
    iput v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->selectEnd:I

    .line 26
    iput v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->cursorPosition:I

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->isChange:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public aplayModify()V
    .locals 4

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->originBytes:[B

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/yanhua/femv2/device/mode/HexMode;->dataByte:[B

    if-eqz v1, :cond_0

    array-length v2, v0

    array-length v3, v1

    if-ne v2, v3, :cond_0

    .line 61
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->isChange:Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 64
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_1
    return-void
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getAscii()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->ascii:Ljava/lang/String;

    return-object v0
.end method

.method public getCursorPosition()I
    .locals 1

    .line 128
    iget v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->cursorPosition:I

    return v0
.end method

.method public getData()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->data:Ljava/lang/String;

    return-object v0
.end method

.method public getDataByte()[B
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->dataByte:[B

    return-object v0
.end method

.method public getIsChange()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->isChange:Ljava/util/Map;

    return-object v0
.end method

.method public getOriginBytes()[B
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->originBytes:[B

    return-object v0
.end method

.method public getSelectEnd()I
    .locals 1

    .line 120
    iget v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->selectEnd:I

    return v0
.end method

.method public getSelectStart()I
    .locals 1

    .line 112
    iget v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->selectStart:I

    return v0
.end method

.method public getaddressInt()I
    .locals 1

    .line 84
    iget v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->addressInt:I

    return v0
.end method

.method public hasModified()Z
    .locals 5

    .line 47
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->originBytes:[B

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->dataByte:[B

    if-nez v0, :cond_0

    return v1

    .line 49
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->originBytes:[B

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    iget-object v3, p0, Lcom/yanhua/femv2/device/mode/HexMode;->dataByte:[B

    if-nez v3, :cond_1

    goto :goto_1

    .line 51
    :cond_1
    array-length v0, v0

    array-length v3, v3

    if-eq v0, v3, :cond_2

    return v2

    :cond_2
    const/4 v0, 0x0

    .line 53
    :goto_0
    iget-object v3, p0, Lcom/yanhua/femv2/device/mode/HexMode;->originBytes:[B

    array-length v4, v3

    if-ge v0, v4, :cond_4

    .line 54
    aget-byte v3, v3, v0

    iget-object v4, p0, Lcom/yanhua/femv2/device/mode/HexMode;->dataByte:[B

    aget-byte v4, v4, v0

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return v1

    :cond_5
    :goto_1
    return v2
.end method

.method public hasTheSameContent(Lcom/yanhua/femv2/device/mode/HexMode;)Z
    .locals 1

    if-eqz p1, :cond_1

    if-eq p0, p1, :cond_0

    .line 136
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object p1

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/HexMode;->address:Ljava/lang/String;

    return-void
.end method

.method public setAddressByte(I)V
    .locals 0

    .line 88
    iput p1, p0, Lcom/yanhua/femv2/device/mode/HexMode;->addressInt:I

    return-void
.end method

.method public setAscii(Ljava/lang/String;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/HexMode;->ascii:Ljava/lang/String;

    return-void
.end method

.method public setCursorPosition(I)V
    .locals 0

    .line 132
    iput p1, p0, Lcom/yanhua/femv2/device/mode/HexMode;->cursorPosition:I

    return-void
.end method

.method public setData(Ljava/lang/String;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/HexMode;->data:Ljava/lang/String;

    return-void
.end method

.method public setDataByte([B)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/HexMode;->dataByte:[B

    return-void
.end method

.method public setOriginBytes([B)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->originBytes:[B

    if-nez v0, :cond_1

    .line 42
    array-length v0, p1

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->originBytes:[B

    .line 43
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/HexMode;->originBytes:[B

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public setSelectEnd(I)V
    .locals 0

    .line 124
    iput p1, p0, Lcom/yanhua/femv2/device/mode/HexMode;->selectEnd:I

    return-void
.end method

.method public setSelectStart(I)V
    .locals 0

    .line 116
    iput p1, p0, Lcom/yanhua/femv2/device/mode/HexMode;->selectStart:I

    return-void
.end method
