.class public Lcom/yanhua/femv2/device/cmd/Cmd;
.super Ljava/lang/Object;
.source "Cmd.java"


# static fields
.field private static final CHECK_PIN:[B

.field private static final CHK_DEDUCT_POINT:[B

.field private static final CHK_LOAD_DEV_FILE:[B

.field private static final CONNECT2OBD:[B

.field public static final ERROR_7F:B = 0x7ft

.field private static final EXE_LOAD_DEV_FILE:[B

.field private static final FIX_DEDUCT_POINT:[B

.field public static final MARK_A0:B = -0x60t

.field public static final MARK_C0:B = -0x40t

.field private static final REQ_AES:[B

.field private static final REQ_CHA2BIOS:[B

.field private static final REQ_DEV_INFO:[B

.field private static final REQ_LOAD_DEV_FILE:[B

.field private static final REQ_RSA:[B

.field private static final REQ_SC_INFO:[B

.field private static final RUN_PROGRAM:[B

.field private static final START_BN_CHECK:[B


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x2

    new-array v1, v0, [B

    .line 17
    fill-array-data v1, :array_0

    sput-object v1, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_SC_INFO:[B

    new-array v1, v0, [B

    .line 21
    fill-array-data v1, :array_1

    sput-object v1, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_DEV_INFO:[B

    new-array v1, v0, [B

    .line 22
    fill-array-data v1, :array_2

    sput-object v1, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_CHA2BIOS:[B

    const/4 v1, 0x3

    new-array v2, v1, [B

    .line 26
    fill-array-data v2, :array_3

    sput-object v2, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_RSA:[B

    new-array v2, v1, [B

    .line 30
    fill-array-data v2, :array_4

    sput-object v2, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_AES:[B

    const/4 v2, 0x4

    new-array v3, v2, [B

    .line 34
    fill-array-data v3, :array_5

    sput-object v3, Lcom/yanhua/femv2/device/cmd/Cmd;->CHK_DEDUCT_POINT:[B

    new-array v3, v2, [B

    .line 38
    fill-array-data v3, :array_6

    sput-object v3, Lcom/yanhua/femv2/device/cmd/Cmd;->FIX_DEDUCT_POINT:[B

    new-array v2, v2, [B

    .line 41
    fill-array-data v2, :array_7

    sput-object v2, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_LOAD_DEV_FILE:[B

    new-array v2, v0, [B

    .line 44
    fill-array-data v2, :array_8

    sput-object v2, Lcom/yanhua/femv2/device/cmd/Cmd;->EXE_LOAD_DEV_FILE:[B

    new-array v2, v0, [B

    .line 47
    fill-array-data v2, :array_9

    sput-object v2, Lcom/yanhua/femv2/device/cmd/Cmd;->CHK_LOAD_DEV_FILE:[B

    new-array v0, v0, [B

    .line 50
    fill-array-data v0, :array_a

    sput-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->RUN_PROGRAM:[B

    new-array v0, v1, [B

    .line 57
    fill-array-data v0, :array_b

    sput-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->START_BN_CHECK:[B

    new-array v0, v1, [B

    .line 60
    fill-array-data v0, :array_c

    sput-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->CONNECT2OBD:[B

    const/4 v0, 0x7

    new-array v0, v0, [B

    .line 65
    fill-array-data v0, :array_d

    sput-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->CHECK_PIN:[B

    return-void

    nop

    :array_0
    .array-data 1
        -0x60t
        -0x65t
    .end array-data

    nop

    :array_1
    .array-data 1
        -0x40t
        -0x65t
    .end array-data

    nop

    :array_2
    .array-data 1
        -0x60t
        0x11t
    .end array-data

    nop

    :array_3
    .array-data 1
        -0x60t
        0x27t
        0x5t
    .end array-data

    :array_4
    .array-data 1
        -0x60t
        0x27t
        0x7t
    .end array-data

    :array_5
    .array-data 1
        -0x60t
        -0x7at
        0x0t
        0x1t
    .end array-data

    :array_6
    .array-data 1
        -0x60t
        -0x7at
        0x0t
        0x2t
    .end array-data

    :array_7
    .array-data 1
        -0x40t
        -0x7bt
        0x0t
        0x0t
    .end array-data

    :array_8
    .array-data 1
        -0x40t
        0x2et
    .end array-data

    nop

    :array_9
    .array-data 1
        -0x40t
        0x31t
    .end array-data

    nop

    :array_a
    .array-data 1
        -0x40t
        0x11t
    .end array-data

    nop

    :array_b
    .array-data 1
        0x11t
        0x4t
        0x1t
    .end array-data

    :array_c
    .array-data 1
        0x31t
        0x9t
        0x1t
    .end array-data

    :array_d
    .array-data 1
        0x31t
        0x9t
        0x60t
        0x0t
        0x0t
        0x9t
        0x6t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getChang2bios()[B
    .locals 1

    .line 80
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_CHA2BIOS:[B

    return-object v0
.end method

.method public static getCheckLoadDevFile(II)[B
    .locals 1

    .line 111
    sget-object p1, Lcom/yanhua/femv2/device/cmd/Cmd;->CHK_LOAD_DEV_FILE:[B

    invoke-static {p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->int2Bytes(I)[B

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p1

    invoke-static {p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->int2Bytes(I)[B

    move-result-object p0

    invoke-static {p1, p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static getCheckPin(ISSI)[B
    .locals 2

    .line 130
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->CHECK_PIN:[B

    int-to-byte p0, p0

    const/4 v1, 0x3

    aput-byte p0, v0, v1

    .line 131
    invoke-static {p1}, Lcom/yanhua/femv2/device/cmd/Cmd;->short2Bytes(S)[B

    move-result-object p0

    .line 132
    invoke-static {p2}, Lcom/yanhua/femv2/device/cmd/Cmd;->short2Bytes(S)[B

    move-result-object p1

    .line 131
    invoke-static {p0, p1}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    .line 132
    invoke-static {p3}, Lcom/yanhua/femv2/device/cmd/Cmd;->int2Bytes(I)[B

    move-result-object p1

    .line 131
    invoke-static {p0, p1}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static getChkDeductPoint()[B
    .locals 1

    .line 92
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->CHK_DEDUCT_POINT:[B

    return-object v0
.end method

.method public static getConnect2OBD([B[B[B)[B
    .locals 1

    .line 125
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->CONNECT2OBD:[B

    invoke-static {p0, p1}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    invoke-static {p0, p2}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static getDevAES([B)[B
    .locals 1

    .line 88
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_AES:[B

    invoke-static {v0, p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static getDevInfo()[B
    .locals 1

    .line 76
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_DEV_INFO:[B

    return-object v0
.end method

.method public static getDevRSA()[B
    .locals 1

    .line 84
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_RSA:[B

    return-object v0
.end method

.method public static getExeLoadDevFile(I[B)[B
    .locals 2

    .line 106
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->EXE_LOAD_DEV_FILE:[B

    array-length v1, p1

    int-to-short v1, v1

    invoke-static {v1}, Lcom/yanhua/femv2/device/cmd/Cmd;->short2Bytes(S)[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object v0

    .line 107
    invoke-static {p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->int2Bytes(I)[B

    move-result-object p0

    .line 106
    invoke-static {v0, p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    invoke-static {p0, p1}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static getFixDeductPoint([B)[B
    .locals 1

    if-nez p0, :cond_0

    .line 97
    sget-object p0, Lcom/yanhua/femv2/device/cmd/Cmd;->FIX_DEDUCT_POINT:[B

    return-object p0

    .line 98
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->FIX_DEDUCT_POINT:[B

    invoke-static {v0, p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static getReqLoadDevFile(I[B)[B
    .locals 1

    .line 102
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_LOAD_DEV_FILE:[B

    invoke-static {p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->int2Bytes(I)[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    invoke-static {p0, p1}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static getRunProgram(I)[B
    .locals 1

    .line 115
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->RUN_PROGRAM:[B

    invoke-static {p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->int2Bytes(I)[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/yanhua/femv2/device/cmd/Cmd;->joinBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static getSCInfo()[B
    .locals 1

    .line 72
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->REQ_SC_INFO:[B

    return-object v0
.end method

.method public static getStartBnCheck()[B
    .locals 1

    .line 121
    sget-object v0, Lcom/yanhua/femv2/device/cmd/Cmd;->START_BN_CHECK:[B

    return-object v0
.end method

.method private static int2Bytes(I)[B
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [B

    shr-int/lit8 v1, p0, 0x18

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x10

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    int-to-byte p0, p0

    const/4 v1, 0x3

    aput-byte p0, v0, v1

    return-object v0
.end method

.method private static joinBytes([B[B)[B
    .locals 3

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 152
    :cond_0
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 153
    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 154
    array-length p0, p0

    array-length v1, p1

    invoke-static {p1, v2, v0, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static short2Bytes(S)[B
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [B

    shr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    int-to-byte p0, p0

    const/4 v1, 0x1

    aput-byte p0, v0, v1

    return-object v0
.end method
