.class public Lcom/yanhua/femv2/net/http/exchange/CustomRequest;
.super Ljava/lang/Object;
.source "CustomRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/net/http/exchange/CustomRequest$Platform;,
        Lcom/yanhua/femv2/net/http/exchange/CustomRequest$Language;
    }
.end annotation


# static fields
.field private static final BUSINESS_INDEX_LENGTH:I = 0x4

.field private static final CLIENT_TYPE_LENGTH:I = 0x4

.field private static final DEVICE_ID_LENGTH:I = 0x10

.field private static final FUNCTION_ID_LENGTH:I = 0x10

.field private static final LANGUAGE_LENGTH:I = 0x8

.field private static final RSA_DATA_LENGTH:I = 0x100

.field private static final SECURITY_VERSION_LENGTH:I = 0x8

.field private static final SOFTWARE_VERSION_SIZE:I = 0x4

.field public static final TOTAL_LOGIN_LENGTH:I = 0x40


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static language(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "zh-cn"

    .line 67
    invoke-virtual {p0, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "chs"

    return-object p0

    :cond_0
    const-string v0, "en"

    .line 69
    invoke-virtual {p0, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_1

    :cond_1
    return-object v0
.end method

.method public static login(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[B[B[BLjava/lang/String;)[B
    .locals 2

    const/16 v0, 0x40

    .line 45
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->setAutoExpand(Z)Lbuffer/IoBuffer;

    move-result-object v0

    .line 46
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->order(Ljava/nio/ByteOrder;)Lbuffer/IoBuffer;

    .line 47
    invoke-virtual {v0, p0}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    const/4 p0, 0x4

    .line 48
    invoke-static {v0, p1, p0}, Lcom/yanhua/femv2/net/http/exchange/CustomRequest;->putVersion(Lbuffer/IoBuffer;Ljava/lang/String;I)V

    .line 49
    invoke-static {p2}, Lcom/yanhua/femv2/net/http/exchange/CustomRequest;->language(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x8

    invoke-static {v0, p1, p2}, Lcom/yanhua/femv2/net/http/exchange/CustomRequest;->putString(Lbuffer/IoBuffer;Ljava/lang/String;I)V

    const/16 p1, 0x10

    .line 50
    invoke-static {v0, p3, p1}, Lcom/yanhua/femv2/net/http/exchange/CustomRequest;->putString(Lbuffer/IoBuffer;Ljava/lang/String;I)V

    .line 51
    invoke-static {v0, p4, p1}, Lcom/yanhua/femv2/net/http/exchange/CustomRequest;->putBytes(Lbuffer/IoBuffer;[BI)V

    const/16 p1, 0x100

    .line 52
    invoke-static {v0, p5, p1}, Lcom/yanhua/femv2/net/http/exchange/CustomRequest;->putBytes(Lbuffer/IoBuffer;[BI)V

    .line 53
    invoke-static {v0, p6, p2}, Lcom/yanhua/femv2/net/http/exchange/CustomRequest;->putBytes(Lbuffer/IoBuffer;[BI)V

    .line 54
    invoke-static {v0, p7, p0}, Lcom/yanhua/femv2/net/http/exchange/CustomRequest;->putString(Lbuffer/IoBuffer;Ljava/lang/String;I)V

    .line 56
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 58
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method private static parse(Ljava/lang/String;)S
    .locals 0

    .line 121
    :try_start_0
    invoke-static {p0}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private static putBytes(Lbuffer/IoBuffer;[BI)V
    .locals 1

    .line 89
    array-length v0, p1

    if-lt v0, p2, :cond_0

    const/4 v0, 0x0

    .line 90
    invoke-virtual {p0, p1, v0, p2}, Lbuffer/IoBuffer;->put([BII)Lbuffer/IoBuffer;

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {p0, p1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 93
    array-length p1, p1

    sub-int/2addr p2, p1

    new-array p1, p2, [B

    invoke-virtual {p0, p1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    :goto_0
    return-void
.end method

.method private static putString(Lbuffer/IoBuffer;Ljava/lang/String;I)V
    .locals 2

    .line 77
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v0, p2, :cond_0

    const/4 v0, 0x0

    add-int/lit8 v1, p2, -0x1

    .line 78
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 80
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, p2, :cond_1

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u0000"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p2, "US-ASCII"

    .line 84
    invoke-static {p2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    return-void
.end method

.method private static putVersion(Lbuffer/IoBuffer;Ljava/lang/String;I)V
    .locals 3

    const-string v0, "\\."

    .line 104
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 105
    array-length v0, p1

    if-le v0, p2, :cond_0

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ltz p2, :cond_2

    .line 107
    aget-object v0, p1, p2

    invoke-static {v0}, Lcom/yanhua/femv2/net/http/exchange/CustomRequest;->parse(Ljava/lang/String;)S

    move-result v0

    invoke-virtual {p0, v0}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 110
    :cond_0
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_1

    .line 111
    aget-object v1, p1, v0

    invoke-static {v1}, Lcom/yanhua/femv2/net/http/exchange/CustomRequest;->parse(Ljava/lang/String;)S

    move-result v1

    invoke-virtual {p0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 113
    :goto_2
    array-length v2, p1

    sub-int v2, p2, v2

    if-ge v1, v2, :cond_2

    .line 114
    invoke-virtual {p0, v0}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method
