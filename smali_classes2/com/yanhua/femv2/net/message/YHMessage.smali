.class public Lcom/yanhua/femv2/net/message/YHMessage;
.super Ljava/lang/Object;
.source "YHMessage.java"

# interfaces
.implements Lnet/Sync$Id;


# static fields
.field public static final REQ_STATUS_ERR:I = 0x1

.field public static final REQ_STATUS_OK:I


# instance fields
.field public cmd:I

.field public dstId:I

.field public fields:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/net/message/YHField;",
            ">;"
        }
    .end annotation
.end field

.field public flag:S

.field public head:[B

.field public length:I

.field public role:B

.field public srcId:I

.field public tail:[B

.field public time:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    sget-object v0, Lcom/yanhua/femv2/net/message/YHMessageConst;->HEAD:[B

    iput-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->head:[B

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    .line 56
    sget-object v0, Lcom/yanhua/femv2/net/message/YHMessageConst;->TAIL:[B

    iput-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->tail:[B

    return-void
.end method

.method public static rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 3

    .line 340
    new-instance v0, Lcom/yanhua/femv2/net/message/YHMessage;

    invoke-direct {v0}, Lcom/yanhua/femv2/net/message/YHMessage;-><init>()V

    .line 341
    sget-object v1, Lcom/yanhua/femv2/net/message/YHMessageConst;->HEAD:[B

    iput-object v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->head:[B

    const/4 v1, 0x0

    .line 342
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->length:I

    .line 343
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    const/4 v2, 0x1

    .line 344
    iput-byte v2, v0, Lcom/yanhua/femv2/net/message/YHMessage;->role:B

    .line 345
    iput-short v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->flag:S

    const/4 v2, -0x1

    .line 346
    iput v2, v0, Lcom/yanhua/femv2/net/message/YHMessage;->srcId:I

    .line 347
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->dstId:I

    .line 348
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    .line 349
    sget-object v1, Lcom/yanhua/femv2/net/message/YHMessageConst;->TAIL:[B

    iput-object v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->tail:[B

    return-object v0
.end method


# virtual methods
.method public clearFields()V
    .locals 1

    .line 308
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 309
    iput-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    return-void
.end method

.method public cmd()I
    .locals 1

    .line 84
    iget v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return v0
.end method

.method public cmd(I)V
    .locals 0

    .line 88
    iput p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-void
.end method

.method public dstId()I
    .locals 1

    .line 116
    iget v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->dstId:I

    return v0
.end method

.method public dstId(I)V
    .locals 0

    .line 120
    iput p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->dstId:I

    return-void
.end method

.method public fieldCnt()S
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-short v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public fields()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/net/message/YHField;",
            ">;"
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    return-object v0
.end method

.method public fields(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/net/message/YHField;",
            ">;)V"
        }
    .end annotation

    .line 140
    iput-object p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    return-void
.end method

.method public flag()S
    .locals 1

    .line 100
    iget-short v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->flag:S

    return v0
.end method

.method public flag(S)V
    .locals 0

    .line 104
    iput-short p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->flag:S

    return-void
.end method

.method public get(I)B
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->byteVal()B

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public get(IB)B
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 208
    iget-object p2, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->byteVal()B

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public getBytes(I)[B
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 264
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->val()[B

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    new-array p1, p1, [B

    return-object p1
.end method

.method public getBytes(I[B)[B
    .locals 1

    .line 271
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 272
    iget-object p2, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->val()[B

    move-result-object p1

    return-object p1

    :cond_0
    return-object p2
.end method

.method public getField(I)Lcom/yanhua/femv2/net/message/YHField;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 184
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getField(ILcom/yanhua/femv2/net/message/YHField;)Lcom/yanhua/femv2/net/message/YHField;
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 192
    iget-object p2, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    return-object p1

    :cond_0
    return-object p2
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 361
    iget-short v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->flag:S

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInt(I)I
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 232
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->intVal()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getInt(II)I
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 240
    iget-object p2, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->intVal()I

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public getLong(I)J
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 248
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->longVal()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getLong(IJ)J
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 256
    iget-object p2, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->longVal()J

    move-result-wide p1

    return-wide p1

    :cond_0
    return-wide p2
.end method

.method public getShort(I)S
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 216
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->shortVal()S

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getShort(IS)S
    .locals 1

    .line 223
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 224
    iget-object p2, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->shortVal()S

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public getStr(I)Ljava/lang/String;
    .locals 1

    .line 279
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 280
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->str()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method public getStr(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 288
    iget-object p2, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/message/YHField;->str()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p2
.end method

.method public head([B)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->head:[B

    return-void
.end method

.method public head()[B
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->head:[B

    return-object v0
.end method

.method public length()I
    .locals 1

    .line 76
    iget v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->length:I

    return v0
.end method

.method public length(I)V
    .locals 0

    .line 80
    iput p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->length:I

    return-void
.end method

.method public put(B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 159
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-static {p1}, Lcom/yanhua/femv2/net/message/YHConverter;->byte2bytes(B)[B

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/yanhua/femv2/net/message/YHField;-><init>([B)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public put(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-direct {v1, p1}, Lcom/yanhua/femv2/net/message/YHField;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public put([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-direct {v1, p1}, Lcom/yanhua/femv2/net/message/YHField;-><init>([B)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public putField(Lcom/yanhua/femv2/net/message/YHField;)V
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public putInt(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-static {p1}, Lcom/yanhua/femv2/net/message/YHConverter;->toHH(I)[B

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/yanhua/femv2/net/message/YHField;-><init>([B)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public putLong(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/net/message/YHConverter;->toHH(J)[B

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/yanhua/femv2/net/message/YHField;-><init>([B)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public putShort(S)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 167
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/net/message/YHField;

    invoke-static {p1}, Lcom/yanhua/femv2/net/message/YHConverter;->toHH(S)[B

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/yanhua/femv2/net/message/YHField;-><init>([B)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public reset()V
    .locals 2

    .line 295
    sget-object v0, Lcom/yanhua/femv2/net/message/YHMessageConst;->HEAD:[B

    iput-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->head:[B

    const/4 v0, 0x0

    .line 296
    iput v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->length:I

    .line 297
    iput v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    const/4 v1, 0x1

    .line 298
    iput-byte v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->role:B

    .line 299
    iput-short v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->flag:S

    const/4 v1, -0x1

    .line 300
    iput v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->srcId:I

    .line 301
    iput v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->dstId:I

    .line 302
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 303
    sget-object v0, Lcom/yanhua/femv2/net/message/YHMessageConst;->TAIL:[B

    iput-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->tail:[B

    .line 304
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public role()B
    .locals 1

    .line 92
    iget-byte v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->role:B

    return v0
.end method

.method public role(B)V
    .locals 0

    .line 96
    iput-byte p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->role:B

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 356
    invoke-static {p1}, Ljava/lang/Short;->valueOf(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Short;->shortValue()S

    move-result p1

    iput-short p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->flag:S

    return-void
.end method

.method public show()V
    .locals 2

    .line 336
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Lcom/yanhua/femv2/net/message/YHMessage;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public srcId()I
    .locals 1

    .line 108
    iget v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->srcId:I

    return v0
.end method

.method public srcId(I)V
    .locals 0

    .line 112
    iput p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->srcId:I

    return-void
.end method

.method public tail([B)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->tail:[B

    return-void
.end method

.method public tail()[B
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->tail:[B

    return-object v0
.end method

.method public time()J
    .locals 2

    .line 124
    iget-wide v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->time:J

    return-wide v0
.end method

.method public time(J)V
    .locals 0

    .line 128
    iput-wide p1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->time:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5e27\u5934:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/net/message/YHMessage;->head:[B

    invoke-static {v2}, Lcom/yanhua/femv2/net/message/YHConverter;->toHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5305\u957f:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/yanhua/femv2/net/message/YHMessage;->length:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u547d\u4ee4:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u89d2\u8272:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v3, p0, Lcom/yanhua/femv2/net/message/YHMessage;->role:B

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6807\u5fd7:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v3, p0, Lcom/yanhua/femv2/net/message/YHMessage;->flag:S

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6e90ID:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/yanhua/femv2/net/message/YHMessage;->srcId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u76ee\u6807ID:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/yanhua/femv2/net/message/YHMessage;->dstId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6570\u636e\u57df:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    iget-object v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v1, :cond_1

    .line 324
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/net/message/YHField;

    .line 325
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u6570\u636e\u957f-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v7, v3, Lcom/yanhua/femv2/net/message/YHField;->length:S

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u6570\u636e-"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v3, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    invoke-static {v3}, Lcom/yanhua/femv2/net/message/YHConverter;->toHexString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 330
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5e27\u5c3e:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/net/message/YHMessage;->tail:[B

    invoke-static {v3}, Lcom/yanhua/femv2/net/message/YHConverter;->toHexString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
