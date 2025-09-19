.class public Lcom/hoho/android/usbserial/util/HexUtils;
.super Ljava/lang/Object;
.source "HexUtils.java"


# static fields
.field private static final DIGITS_LOWER:[C

.field private static final DIGITS_UPPER:[C


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x10

    new-array v1, v0, [C

    .line 12
    fill-array-data v1, :array_0

    sput-object v1, Lcom/hoho/android/usbserial/util/HexUtils;->DIGITS_LOWER:[C

    new-array v0, v0, [C

    .line 18
    fill-array-data v0, :array_1

    sput-object v0, Lcom/hoho/android/usbserial/util/HexUtils;->DIGITS_UPPER:[C

    return-void

    nop

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data

    :array_1
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static IntToHexBytes(I)[B
    .locals 2

    .line 175
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    .line 176
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 179
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    invoke-static {p0}, Lcom/hoho/android/usbserial/util/HexUtils;->decodeHex([C)[B

    move-result-object p0

    return-object p0
.end method

.method public static convertHexToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 152
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_1

    add-int/lit8 v3, v2, 0x2

    .line 155
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    .line 157
    invoke-static {v2, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_0

    int-to-char v4, v2

    .line 160
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 162
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_0
    move v2, v3

    goto :goto_0

    .line 166
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static convertStringToHex(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 136
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 138
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    .line 139
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 140
    aget-char v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 143
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decodeHex([C)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 105
    array-length v0, p0

    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_1

    shr-int/lit8 v1, v0, 0x1

    .line 111
    new-array v1, v1, [B

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 115
    aget-char v4, p0, v2

    invoke-static {v4, v2}, Lcom/hoho/android/usbserial/util/HexUtils;->toDigit(CI)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    add-int/lit8 v2, v2, 0x1

    .line 117
    aget-char v5, p0, v2

    invoke-static {v5, v2}, Lcom/hoho/android/usbserial/util/HexUtils;->toDigit(CI)I

    move-result v5

    or-int/2addr v4, v5

    add-int/lit8 v2, v2, 0x1

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 119
    aput-byte v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v1

    .line 108
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Odd number of characters."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static encodeHex([B)[C
    .locals 1

    const/4 v0, 0x1

    .line 23
    invoke-static {p0, v0}, Lcom/hoho/android/usbserial/util/HexUtils;->encodeHex([BZ)[C

    move-result-object p0

    return-object p0
.end method

.method public static encodeHex([BZ)[C
    .locals 0

    if-eqz p1, :cond_0

    .line 32
    sget-object p1, Lcom/hoho/android/usbserial/util/HexUtils;->DIGITS_LOWER:[C

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/hoho/android/usbserial/util/HexUtils;->DIGITS_UPPER:[C

    :goto_0
    invoke-static {p0, p1}, Lcom/hoho/android/usbserial/util/HexUtils;->encodeHex([B[C)[C

    move-result-object p0

    return-object p0
.end method

.method protected static encodeHex([B[C)[C
    .locals 6

    .line 41
    array-length v0, p0

    shl-int/lit8 v1, v0, 0x1

    .line 42
    new-array v1, v1, [C

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    add-int/lit8 v4, v3, 0x1

    .line 45
    aget-byte v5, p0, v2

    and-int/lit16 v5, v5, 0xf0

    ushr-int/lit8 v5, v5, 0x4

    aget-char v5, p1, v5

    aput-char v5, v1, v3

    add-int/lit8 v3, v4, 0x1

    .line 46
    aget-byte v5, p0, v2

    and-int/lit8 v5, v5, 0xf

    aget-char v5, p1, v5

    aput-char v5, v1, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static encodeHexStr([B)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 77
    invoke-static {p0, v0}, Lcom/hoho/android/usbserial/util/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encodeHexStr([BZ)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 87
    sget-object p1, Lcom/hoho/android/usbserial/util/HexUtils;->DIGITS_LOWER:[C

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/hoho/android/usbserial/util/HexUtils;->DIGITS_UPPER:[C

    :goto_0
    invoke-static {p0, p1}, Lcom/hoho/android/usbserial/util/HexUtils;->encodeHexStr([B[C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static encodeHexStr([B[C)Ljava/lang/String;
    .locals 1

    .line 95
    new-instance v0, Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/hoho/android/usbserial/util/HexUtils;->encodeHex([B[C)[C

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public static encodeHexStrWithSpase([BI)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 82
    invoke-static {p0, v0, p1}, Lcom/hoho/android/usbserial/util/HexUtils;->encodeHexStrWithSpase([BZI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encodeHexStrWithSpase([BZI)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 91
    sget-object p1, Lcom/hoho/android/usbserial/util/HexUtils;->DIGITS_LOWER:[C

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/hoho/android/usbserial/util/HexUtils;->DIGITS_UPPER:[C

    :goto_0
    invoke-static {p0, p1, p2}, Lcom/hoho/android/usbserial/util/HexUtils;->encodeHexStrWithSpase([B[CI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static encodeHexStrWithSpase([B[CI)Ljava/lang/String;
    .locals 1

    .line 99
    new-instance v0, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/hoho/android/usbserial/util/HexUtils;->encodeHexWithSpase([B[CI)[C

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public static encodeHexWithSpase([BI)[C
    .locals 1

    const/4 v0, 0x1

    .line 27
    invoke-static {p0, v0, p1}, Lcom/hoho/android/usbserial/util/HexUtils;->encodeHexWithSpase([BZI)[C

    move-result-object p0

    return-object p0
.end method

.method public static encodeHexWithSpase([BZI)[C
    .locals 0

    if-eqz p1, :cond_0

    .line 36
    sget-object p1, Lcom/hoho/android/usbserial/util/HexUtils;->DIGITS_LOWER:[C

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/hoho/android/usbserial/util/HexUtils;->DIGITS_UPPER:[C

    :goto_0
    invoke-static {p0, p1, p2}, Lcom/hoho/android/usbserial/util/HexUtils;->encodeHexWithSpase([B[CI)[C

    move-result-object p0

    return-object p0
.end method

.method protected static encodeHexWithSpase([B[CI)[C
    .locals 6

    .line 53
    array-length v0, p0

    if-gtz p2, :cond_0

    move p2, v0

    :cond_0
    shl-int/lit8 v1, v0, 0x1

    add-int/2addr v1, v0

    .line 60
    div-int v2, v0, p2

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    new-array v1, v1, [C

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    add-int/lit8 v4, v3, 0x1

    .line 63
    aget-byte v5, p0, v2

    and-int/lit16 v5, v5, 0xf0

    ushr-int/lit8 v5, v5, 0x4

    aget-char v5, p1, v5

    aput-char v5, v1, v3

    add-int/lit8 v3, v4, 0x1

    .line 64
    aget-byte v5, p0, v2

    and-int/lit8 v5, v5, 0xf

    aget-char v5, p1, v5

    aput-char v5, v1, v4

    add-int/lit8 v4, v3, 0x1

    const/16 v5, 0x20

    .line 65
    aput-char v5, v1, v3

    add-int/lit8 v2, v2, 0x1

    .line 67
    rem-int v3, v2, p2

    if-nez v3, :cond_1

    add-int/lit8 v3, v4, 0x1

    const/16 v5, 0xd

    .line 68
    aput-char v5, v1, v4

    add-int/lit8 v4, v3, 0x1

    const/16 v5, 0xa

    .line 69
    aput-char v5, v1, v3

    :cond_1
    move v3, v4

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method protected static toDigit(CI)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    const/16 v0, 0x10

    .line 127
    invoke-static {p0, v0}, Ljava/lang/Character;->digit(CI)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    .line 129
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal hexadecimal character "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p0, " at index "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
