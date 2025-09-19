.class public Lcom/yanhua/femv2/device/mode/FileInfoStruct;
.super Ljava/lang/Object;
.source "FileInfoStruct.java"


# static fields
.field public static final ENC_TYPE_LEN:I = 0x2

.field public static final FILE_NAME_LEN:I = 0x20

.field public static final FILE_TYPE_LEN:I = 0x2

.field public static final MD5_LEN:I = 0x10


# instance fields
.field private count:I

.field private encType:S

.field private index:I

.field private md5:[B

.field private name:Ljava/lang/String;

.field private relativePath:Ljava/lang/String;

.field private size:I

.field private type:S


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 6

    const-string v0, "US-ASCII"

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    :try_start_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    const/16 v2, 0x20

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x4

    const/16 v3, 0x10

    sub-int/2addr v1, v3

    add-int/lit8 v1, v1, -0x2

    add-int/lit8 v1, v1, -0x2

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v1, v1, -0x1

    .line 103
    new-array v1, v1, [B

    .line 104
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 105
    new-instance v4, Ljava/lang/String;

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-direct {v4, v1, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v4, "\\"

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->relativePath:Ljava/lang/String;

    new-array v1, v2, [B

    .line 107
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 108
    new-instance v2, Ljava/lang/String;

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {v2, v1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->name:Ljava/lang/String;

    .line 109
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->size:I

    new-array v0, v3, [B

    .line 110
    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->md5:[B

    .line 111
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->md5:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 112
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    iput-short v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->encType:S

    .line 113
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    iput-short v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->type:S

    .line 114
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->count:I

    .line 115
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->index:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 117
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 83
    iget v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->count:I

    return v0
.end method

.method public getEncType()S
    .locals 1

    .line 67
    iget-short v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->encType:S

    return v0
.end method

.method public getIndex()I
    .locals 1

    .line 91
    iget v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->index:I

    return v0
.end method

.method public getMd5()[B
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->md5:[B

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNameBytes()[B
    .locals 5

    const/16 v0, 0x20

    new-array v1, v0, [B

    .line 137
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "utf-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    const/4 v3, 0x0

    .line 138
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_0

    if-ge v3, v0, :cond_0

    .line 139
    aget-byte v4, v2, v3

    aput-byte v4, v1, v3
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v1

    :catch_0
    move-exception v0

    .line 142
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRelativePath()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->relativePath:Ljava/lang/String;

    return-object v0
.end method

.method public getSize()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->size:I

    return v0
.end method

.method public getType()S
    .locals 1

    .line 75
    iget-short v0, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->type:S

    return v0
.end method

.method public setCount(I)V
    .locals 0

    .line 87
    iput p1, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->count:I

    return-void
.end method

.method public setEncType(S)V
    .locals 0

    .line 71
    iput-short p1, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->encType:S

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 95
    iput p1, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->index:I

    return-void
.end method

.method public setMd5([B)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->md5:[B

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->name:Ljava/lang/String;

    return-void
.end method

.method public setRelativePath(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->relativePath:Ljava/lang/String;

    return-void
.end method

.method public setSize(I)V
    .locals 0

    .line 55
    iput p1, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->size:I

    return-void
.end method

.method public setType(S)V
    .locals 0

    .line 79
    iput-short p1, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->type:S

    return-void
.end method

.method public toHexString(JI)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 122
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JIZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toHexString(JIZ)Ljava/lang/String;
    .locals 7

    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 126
    new-array v2, p3, [B

    const/4 v3, 0x0

    if-eqz p4, :cond_0

    .line 127
    array-length p4, v1

    sub-int/2addr p4, p3

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    const/4 v4, 0x0

    :goto_1
    if-ge v4, v0, :cond_1

    rsub-int/lit8 v5, v4, 0x7

    mul-int/lit8 v5, v5, 0x8

    shr-long v5, p1, v5

    long-to-int v6, v5

    int-to-byte v5, v6

    .line 129
    aput-byte v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 131
    :cond_1
    invoke-static {v1, p4, v2, v3, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 132
    invoke-static {v2}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 148
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/Object;

    .line 150
    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->relativePath:Ljava/lang/String;

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "[null]"

    :goto_0
    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->name:Ljava/lang/String;

    aput-object v3, v1, v2

    iget v2, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->size:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const/4 v2, 0x3

    iget-object v4, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->md5:[B

    .line 151
    invoke-static {v4}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([B)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    const/4 v2, 0x4

    iget-short v4, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->encType:S

    int-to-long v4, v4

    invoke-virtual {p0, v4, v5, v3}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    const/4 v2, 0x5

    iget-short v4, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->type:S

    int-to-long v4, v4

    invoke-virtual {p0, v4, v5, v3}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x6

    iget v3, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->count:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x7

    iget v3, p0, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->index:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "relativePath:%s\r\nname:%s\r\nsize:%d\r\nmd5:%s\r\nencType:%s\r\ntype:%s\r\ncount:%d\r\nindex:%d\r\n"

    .line 148
    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
