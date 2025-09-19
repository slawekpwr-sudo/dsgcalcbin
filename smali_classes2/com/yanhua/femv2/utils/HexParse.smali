.class public Lcom/yanhua/femv2/utils/HexParse;
.super Ljava/lang/Object;
.source "HexParse.java"


# static fields
.field public static final row:I = 0x10


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertHexToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 21
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_2

    add-int/lit8 v3, v2, 0x2

    .line 24
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    .line 26
    invoke-static {v2, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v4, 0x7e

    const/16 v5, 0x2e

    if-le v2, v4, :cond_0

    const/16 v2, 0x2e

    :cond_0
    const/16 v4, 0x21

    if-ge v2, v4, :cond_1

    const/16 v2, 0x2e

    :cond_1
    int-to-char v4, v2

    .line 34
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 36
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move v2, v3

    goto :goto_0

    .line 39
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fill(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/HexMode;",
            ">;"
        }
    .end annotation

    .line 108
    new-array p0, p0, [B

    const/4 v0, 0x0

    .line 109
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_0

    const/4 v1, -0x1

    .line 110
    aput-byte v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 112
    :cond_0
    invoke-static {p0}, Lcom/yanhua/femv2/utils/HexParse;->parseFile([B)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static parseFile(Ljava/io/File;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/HexMode;",
            ">;"
        }
    .end annotation

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 45
    invoke-static {p0}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object p0

    .line 46
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    add-int/lit8 v4, v3, 0x10

    if-lt v1, v4, :cond_0

    .line 49
    new-instance v5, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-direct {v5}, Lcom/yanhua/femv2/device/mode/HexMode;-><init>()V

    .line 50
    invoke-virtual {v5, v3}, Lcom/yanhua/femv2/device/mode/HexMode;->setAddressByte(I)V

    const/16 v6, 0x10

    new-array v6, v6, [B

    .line 52
    array-length v7, v6

    invoke-static {p0, v3, v6, v2, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 61
    invoke-virtual {v5, v6}, Lcom/yanhua/femv2/device/mode/HexMode;->setDataByte([B)V

    .line 62
    invoke-virtual {v5, v6}, Lcom/yanhua/femv2/device/mode/HexMode;->setOriginBytes([B)V

    .line 63
    invoke-static {v6, v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v3

    .line 64
    invoke-virtual {v5, v3}, Lcom/yanhua/femv2/device/mode/HexMode;->setData(Ljava/lang/String;)V

    .line 65
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v4

    goto :goto_0

    :cond_0
    if-le v1, v3, :cond_1

    sub-int/2addr v1, v3

    .line 69
    new-array v1, v1, [B

    .line 70
    array-length v4, v1

    invoke-static {p0, v3, v1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 71
    new-instance p0, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-direct {p0}, Lcom/yanhua/femv2/device/mode/HexMode;-><init>()V

    .line 72
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/device/mode/HexMode;->setAddressByte(I)V

    .line 73
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/device/mode/HexMode;->setDataByte([B)V

    .line 74
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/device/mode/HexMode;->setOriginBytes([B)V

    .line 75
    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v1

    .line 76
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/device/mode/HexMode;->setData(Ljava/lang/String;)V

    .line 77
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object v0
.end method

.method public static parseFile([B)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/HexMode;",
            ">;"
        }
    .end annotation

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 85
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-le v1, v3, :cond_2

    .line 88
    new-instance v4, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-direct {v4}, Lcom/yanhua/femv2/device/mode/HexMode;-><init>()V

    .line 89
    invoke-virtual {v4, v3}, Lcom/yanhua/femv2/device/mode/HexMode;->setAddressByte(I)V

    const/16 v5, 0x10

    new-array v6, v5, [B

    move v7, v3

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v5, :cond_1

    .line 92
    array-length v8, p0

    if-le v8, v7, :cond_0

    .line 93
    aget-byte v8, p0, v7

    aput-byte v8, v6, v3

    add-int/lit8 v7, v7, 0x1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 97
    :cond_1
    invoke-virtual {v4, v6}, Lcom/yanhua/femv2/device/mode/HexMode;->setDataByte([B)V

    .line 98
    invoke-virtual {v4, v6}, Lcom/yanhua/femv2/device/mode/HexMode;->setOriginBytes([B)V

    .line 99
    invoke-static {v6, v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v3

    .line 100
    invoke-virtual {v4, v3}, Lcom/yanhua/femv2/device/mode/HexMode;->setData(Ljava/lang/String;)V

    .line 101
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v7

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static parseString(Ljava/util/List;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/HexMode;",
            ">;)[B"
        }
    .end annotation

    .line 116
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x10

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->setAutoExpand(Z)Lbuffer/IoBuffer;

    move-result-object v0

    .line 117
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/device/mode/HexMode;

    .line 119
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v1

    .line 120
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    goto :goto_0

    .line 122
    :cond_0
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 123
    invoke-virtual {v0}, Lbuffer/IoBuffer;->limit()I

    move-result p0

    new-array p0, p0, [B

    .line 124
    invoke-virtual {v0, p0}, Lbuffer/IoBuffer;->get([B)Lbuffer/IoBuffer;

    return-object p0
.end method

.method public static saveData()V
    .locals 0

    return-void
.end method
