.class public Lcom/yanhua/femv2/device/pkg/DevicePackageParser;
.super Ljava/lang/Object;
.source "DevicePackageParser.java"


# static fields
.field private static mSendFmsn:S


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static _split(Lbuffer/IoBuffer;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbuffer/IoBuffer;",
            ")",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 149
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 151
    invoke-virtual {p0}, Lbuffer/IoBuffer;->position()I

    .line 152
    invoke-virtual {p0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 153
    invoke-virtual {p0}, Lbuffer/IoBuffer;->limit()I

    move-result v1

    .line 155
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lbuffer/IoBuffer;->position()I

    move-result v2

    if-lt v2, v1, :cond_1

    .line 159
    invoke-virtual {p0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    return-object v0

    .line 164
    :cond_1
    invoke-virtual {p0}, Lbuffer/IoBuffer;->remaining()I

    move-result v2

    const/4 v3, 0x7

    if-ge v2, v3, :cond_2

    .line 167
    invoke-virtual {p0}, Lbuffer/IoBuffer;->compact()Lbuffer/IoBuffer;

    return-object v0

    .line 171
    :cond_2
    invoke-virtual {p0}, Lbuffer/IoBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0xa5

    if-ne v2, v3, :cond_0

    .line 174
    invoke-virtual {p0}, Lbuffer/IoBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x5a

    if-ne v2, v3, :cond_5

    .line 177
    invoke-virtual {p0}, Lbuffer/IoBuffer;->position()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    .line 179
    invoke-virtual {p0}, Lbuffer/IoBuffer;->getShort()S

    .line 180
    invoke-virtual {p0}, Lbuffer/IoBuffer;->get()B

    .line 181
    invoke-virtual {p0}, Lbuffer/IoBuffer;->getShort()S

    move-result v3

    .line 182
    invoke-virtual {p0}, Lbuffer/IoBuffer;->remaining()I

    move-result v4

    if-ge v3, v4, :cond_4

    add-int/lit8 v3, v3, 0x7

    add-int/lit8 v3, v3, 0x1

    .line 184
    new-array v3, v3, [B

    .line 186
    invoke-virtual {p0, v2}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 188
    invoke-virtual {p0, v3}, Lbuffer/IoBuffer;->get([B)Lbuffer/IoBuffer;

    const/4 v4, 0x0

    .line 190
    array-length v5, v3

    add-int/lit8 v5, v5, -0x1

    invoke-static {v3, v4, v5}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result v4

    .line 191
    array-length v5, v3

    add-int/lit8 v5, v5, -0x1

    aget-byte v5, v3, v5

    if-ne v4, v5, :cond_3

    .line 193
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 197
    invoke-virtual {p0, v2}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    goto :goto_0

    .line 203
    :cond_4
    invoke-virtual {p0, v2}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 204
    invoke-virtual {p0}, Lbuffer/IoBuffer;->compact()Lbuffer/IoBuffer;

    return-object v0

    .line 211
    :cond_5
    invoke-virtual {p0}, Lbuffer/IoBuffer;->position()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .line 212
    invoke-virtual {p0, v2}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    goto :goto_0
.end method

.method public static checksum([BII)B
    .locals 3

    .line 299
    invoke-static {p0, p1, p2}, Lcom/yanhua/femv2/device/pkg/Validator;->valid([BII)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-ge p1, p2, :cond_1

    .line 306
    aget-byte v2, p0, p1

    and-int/lit16 v2, v2, 0xff

    add-int/2addr v0, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 308
    :cond_1
    new-instance p0, Ljava/lang/Integer;

    invoke-direct {p0, v0}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p0}, Ljava/lang/Integer;->byteValue()B

    move-result p0

    sub-int/2addr v1, p0

    int-to-byte p0, v1

    return p0
.end method

.method public static pack(B[B)[B
    .locals 3

    .line 28
    array-length v0, p1

    add-int/lit8 v0, v0, 0x7

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 29
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v1, 0x5a

    .line 30
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 31
    sget-short v1, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    add-int/lit8 v2, v1, 0x1

    int-to-short v2, v2

    sput-short v2, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 32
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 33
    array-length p0, p1

    int-to-short p0, p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 34
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 35
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    const/4 v1, 0x0

    invoke-static {p0, v1, p1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 36
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 38
    sget-short p0, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    const/16 p1, 0x7fff

    if-lt p0, p1, :cond_0

    .line 39
    sput-short v1, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    .line 42
    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public static pack(B[B[B)[B
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 101
    array-length v1, p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz p2, :cond_1

    array-length v2, p2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    add-int/2addr v1, v2

    add-int/lit8 v2, v1, 0x8

    .line 102
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/16 v3, -0x5b

    .line 103
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x5a

    .line 104
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 105
    sget-short v3, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    add-int/lit8 v4, v3, 0x1

    int-to-short v4, v4

    sput-short v4, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 106
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    int-to-short p0, v1

    .line 107
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    if-eqz p1, :cond_2

    .line 109
    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    :cond_2
    if-eqz p2, :cond_3

    .line 112
    invoke-virtual {v2, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 114
    :cond_3
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result p0

    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 115
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 117
    sget-short p0, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    const/16 p1, 0x7fff

    if-lt p0, p1, :cond_4

    .line 118
    sput-short v0, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    .line 121
    :cond_4
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public static pack([B)[B
    .locals 3

    .line 130
    array-length v0, p0

    add-int/lit8 v0, v0, 0x5

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 131
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v1, 0x5a

    .line 132
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 133
    sget-short v1, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    add-int/lit8 v2, v1, 0x1

    int-to-short v2, v2

    sput-short v2, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 134
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 135
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {p0, v2, v1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 136
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 138
    sget-short p0, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    const/16 v1, 0x7fff

    if-lt p0, v1, :cond_0

    .line 139
    sput-short v2, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    .line 142
    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public static pack_serialport6004(B[B)[B
    .locals 4

    .line 52
    array-length v0, p1

    add-int/lit8 v0, v0, 0x7

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v2, -0x5b

    .line 53
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v2, 0x5a

    .line 54
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 55
    sget-short v2, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    add-int/lit8 v3, v2, 0x1

    int-to-short v3, v3

    sput-short v3, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 56
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 57
    array-length p0, p1

    int-to-short p0, p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 58
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 59
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    const/4 v2, 0x0

    invoke-static {p0, v2, p1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 60
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 62
    sget-short p0, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    const/16 p1, 0x7fff

    if-lt p0, p1, :cond_0

    .line 63
    sput-short v2, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    .line 65
    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    const/16 p1, 0x7a

    .line 66
    aput-byte p1, p0, v1

    .line 67
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public static pack_serialport6004(B[B[B)[B
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 78
    array-length v1, p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz p2, :cond_1

    array-length v2, p2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    add-int/2addr v1, v2

    add-int/lit8 v2, v1, 0x8

    .line 79
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/16 v3, -0x5b

    .line 80
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x5a

    .line 81
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 82
    sget-short v3, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    add-int/lit8 v4, v3, 0x1

    int-to-short v4, v4

    sput-short v4, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 83
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    int-to-short p0, v1

    .line 84
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    if-eqz p1, :cond_2

    .line 86
    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    :cond_2
    if-eqz p2, :cond_3

    .line 89
    invoke-virtual {v2, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 91
    :cond_3
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result p0

    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 92
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 94
    sget-short p0, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    const/16 p1, 0x7fff

    if-lt p0, p1, :cond_4

    .line 95
    sput-short v0, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->mSendFmsn:S

    .line 98
    :cond_4
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public static parse([B)Lcom/yanhua/femv2/device/pkg/DevicePackage;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 273
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 274
    new-instance v1, Lcom/yanhua/femv2/device/pkg/DevicePackage;

    invoke-direct {v1}, Lcom/yanhua/femv2/device/pkg/DevicePackage;-><init>()V

    const/4 v2, 0x2

    new-array v2, v2, [B

    .line 275
    iput-object v2, v1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->head:[B

    .line 276
    iget-object v2, v1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->head:[B

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 278
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    iput-short v2, v1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->fns:S

    .line 280
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput-byte v2, v1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->command:B

    .line 282
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const v3, 0xffff

    and-int/2addr v2, v3

    iput v2, v1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->length:I

    .line 285
    iget v2, v1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->length:I

    new-array v2, v2, [B

    iput-object v2, v1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->buffer:[B

    .line 286
    iget-object v2, v1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->buffer:[B

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 288
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    iput-byte p0, v1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->checksum:B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    return-object v0
.end method

.method public static split(Lbuffer/IoBuffer;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbuffer/IoBuffer;",
            ")",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 226
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 228
    invoke-static {p0}, Lcom/yanhua/femv2/device/pkg/Spliter;->split(Lbuffer/IoBuffer;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 229
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_4

    .line 231
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;

    .line 232
    iget v5, v4, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->length:I

    if-lez v5, :cond_0

    .line 233
    iget v3, v4, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->length:I

    new-array v3, v3, [B

    .line 234
    iget v5, v4, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->pos:I

    invoke-virtual {p0, v5}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 235
    invoke-virtual {p0, v3}, Lbuffer/IoBuffer;->get([B)Lbuffer/IoBuffer;

    .line 238
    array-length v5, v3

    add-int/lit8 v5, v5, -0x1

    invoke-static {v3, v2, v5}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result v5

    .line 239
    iget v6, v4, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->length:I

    add-int/lit8 v6, v6, -0x1

    aget-byte v6, v3, v6

    if-ne v5, v6, :cond_1

    .line 241
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 244
    :cond_1
    iget v3, v4, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->pos:I

    iget v4, v4, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->length:I

    add-int/2addr v3, v4

    goto :goto_0

    .line 248
    :cond_2
    invoke-virtual {p0, v3}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 249
    invoke-virtual {p0}, Lbuffer/IoBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 250
    invoke-virtual {p0}, Lbuffer/IoBuffer;->compact()Lbuffer/IoBuffer;

    goto :goto_1

    .line 252
    :cond_3
    invoke-virtual {p0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    goto :goto_1

    .line 255
    :cond_4
    invoke-virtual {p0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    :goto_1
    return-object v0
.end method
