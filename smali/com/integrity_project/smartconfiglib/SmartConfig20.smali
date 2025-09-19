.class public Lcom/integrity_project/smartconfiglib/SmartConfig20;
.super Ljava/lang/Object;
.source "SmartConfig20.java"


# instance fields
.field private hasEncryption:Z

.field private mData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mKey:[B

.field private mSsid:Ljava/lang/String;

.field private mToken:Ljava/lang/String;

.field private mfreeData:[B


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private constructFreeData()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mfreeData:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, 0x1b

    .line 135
    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mfreeData:[B

    invoke-direct {p0, v0}, Lcom/integrity_project/smartconfiglib/SmartConfig20;->encodeFreeData([B)V

    return-void
.end method

.method private constructKey()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mKey:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, 0x1b

    .line 101
    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mKey:[B

    invoke-direct {p0, v0}, Lcom/integrity_project/smartconfiglib/SmartConfig20;->encodeKeyString([B)V

    return-void
.end method

.method private constructSsid()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mSsid:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, 0x1b

    .line 61
    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mSsid:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/integrity_project/smartconfiglib/SmartConfig20;->encodeSsidString(Ljava/lang/String;)V

    return-void
.end method

.method private convertStringToBytes(Ljava/lang/String;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 161
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    return-object p1
.end method

.method private encodeFreeData([B)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 145
    :goto_0
    array-length v3, p1

    if-lt v0, v3, :cond_0

    return-void

    .line 146
    :cond_0
    aget-byte v3, p1, v0

    invoke-direct {p0, v3}, Lcom/integrity_project/smartconfiglib/SmartConfig20;->intToUint8(I)I

    move-result v3

    and-int/lit8 v4, v3, 0xf

    shr-int/lit8 v3, v3, 0x4

    .line 150
    iget-object v5, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    add-int/lit8 v6, v2, 0x1

    xor-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x4

    or-int/2addr v1, v3

    add-int/lit16 v1, v1, 0x251

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    int-to-byte v1, v3

    .line 152
    iget-object v2, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    add-int/lit8 v3, v6, 0x1

    xor-int/2addr v1, v6

    shl-int/lit8 v1, v1, 0x4

    or-int/2addr v1, v4

    add-int/lit16 v1, v1, 0x251

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    int-to-byte v1, v4

    and-int/lit8 v2, v3, 0xf

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private encodeKeyString([B)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 112
    :goto_0
    array-length v3, p1

    if-lt v0, v3, :cond_0

    return-void

    .line 113
    :cond_0
    aget-byte v3, p1, v0

    invoke-direct {p0, v3}, Lcom/integrity_project/smartconfiglib/SmartConfig20;->intToUint8(I)I

    move-result v3

    and-int/lit8 v4, v3, 0xf

    shr-int/lit8 v3, v3, 0x4

    .line 117
    iget-object v5, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    add-int/lit8 v6, v2, 0x1

    xor-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x4

    or-int/2addr v1, v3

    add-int/lit16 v1, v1, 0x251

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    int-to-byte v1, v3

    .line 119
    iget-object v2, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    add-int/lit8 v3, v6, 0x1

    xor-int/2addr v1, v6

    shl-int/lit8 v1, v1, 0x4

    or-int/2addr v1, v4

    add-int/lit16 v1, v1, 0x251

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    int-to-byte v1, v4

    and-int/lit8 v2, v3, 0xf

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private encodeSsidString(Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-array v0, v0, [B

    .line 73
    invoke-direct {p0, p1}, Lcom/integrity_project/smartconfiglib/SmartConfig20;->convertStringToBytes(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 75
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v1, v4, :cond_0

    return-void

    .line 76
    :cond_0
    aget-byte v4, v0, v1

    and-int/lit8 v5, v4, 0xf

    shr-int/lit8 v4, v4, 0x4

    .line 81
    iget-object v6, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    add-int/lit8 v7, v3, 0x1

    xor-int/2addr v2, v3

    shl-int/lit8 v2, v2, 0x4

    or-int/2addr v2, v4

    add-int/lit16 v2, v2, 0x251

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    int-to-byte v2, v4

    .line 83
    iget-object v3, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    add-int/lit8 v4, v7, 0x1

    xor-int/2addr v2, v7

    shl-int/lit8 v2, v2, 0x4

    or-int/2addr v2, v5

    add-int/lit16 v2, v2, 0x251

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    int-to-byte v2, v5

    and-int/lit8 v3, v4, 0xf

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private intToUint8(I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    and-int/lit16 p1, p1, 0xff

    return p1
.end method


# virtual methods
.method public encodePackets()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    .line 39
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    const/16 v1, 0x44b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    invoke-direct {p0}, Lcom/integrity_project/smartconfiglib/SmartConfig20;->constructSsid()V

    .line 41
    iget-boolean v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->hasEncryption:Z

    if-eqz v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    const/16 v1, 0x4b0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 44
    :cond_0
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    const/16 v1, 0x4af

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 46
    :goto_0
    invoke-direct {p0}, Lcom/integrity_project/smartconfiglib/SmartConfig20;->constructKey()V

    .line 47
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mfreeData:[B

    array-length v0, v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 48
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    const/16 v1, 0x47d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 49
    invoke-direct {p0}, Lcom/integrity_project/smartconfiglib/SmartConfig20;->constructFreeData()V

    :cond_1
    return-void
.end method

.method public getmData()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 172
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mData:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getmFreeData()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 196
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mfreeData:[B

    return-object v0
.end method

.method public getmKey()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 187
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mKey:[B

    return-object v0
.end method

.method public getmSsid()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 177
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mSsid:Ljava/lang/String;

    return-object v0
.end method

.method public getmToken()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mToken:Ljava/lang/String;

    return-object v0
.end method

.method public setHasEncryption(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 213
    iput-boolean p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->hasEncryption:Z

    return-void
.end method

.method public setmFreeData([B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 201
    iput-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mfreeData:[B

    return-void
.end method

.method public setmKey([B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 192
    iput-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mKey:[B

    return-void
.end method

.method public setmSsid(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 182
    iput-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mSsid:Ljava/lang/String;

    return-void
.end method

.method public setmToken(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 209
    iput-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig20;->mToken:Ljava/lang/String;

    return-void
.end method
