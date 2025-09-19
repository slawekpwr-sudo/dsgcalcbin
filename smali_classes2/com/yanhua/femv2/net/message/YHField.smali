.class public Lcom/yanhua/femv2/net/message/YHField;
.super Ljava/lang/Object;
.source "YHField.java"


# instance fields
.field public data:[B

.field public length:S


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_3

    if-eqz p1, :cond_0

    const-string v0, "utf-8"

    .line 43
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    .line 44
    iget-object p1, p0, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    array-length v0, p1

    const v1, 0xffff

    if-ge v0, v1, :cond_2

    if-eqz p1, :cond_1

    .line 47
    array-length p1, p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    int-to-short p1, p1

    iput-short p1, p0, Lcom/yanhua/femv2/net/message/YHField;->length:S

    return-void

    .line 45
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "too long for a field to send."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 41
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "null data for YHField."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_2

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    .line 33
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    array-length v0, v0

    const v1, 0xffff

    if-ge v0, v1, :cond_1

    if-eqz p1, :cond_0

    .line 36
    array-length p1, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    int-to-short p1, p1

    iput-short p1, p0, Lcom/yanhua/femv2/net/message/YHField;->length:S

    return-void

    .line 34
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "too long for a field to send."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 30
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "null data for YHField."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public byteVal()B
    .locals 2

    .line 51
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    aget-byte v1, v0, v1

    :cond_0
    return v1
.end method

.method public intVal()I
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    invoke-static {v0}, Lcom/yanhua/femv2/net/message/YHConverter;->hBytesToInt([B)I

    move-result v0

    return v0
.end method

.method public longVal()J
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    invoke-static {v0}, Lcom/yanhua/femv2/net/message/YHConverter;->getLong([B)J

    move-result-wide v0

    return-wide v0
.end method

.method public shortVal()S
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    invoke-static {v0}, Lcom/yanhua/femv2/net/message/YHConverter;->hBytesToShort([B)S

    move-result v0

    return v0
.end method

.method public str()Ljava/lang/String;
    .locals 3

    .line 71
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    const-string v2, "utf-8"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public val()[B
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    return-object v0
.end method
