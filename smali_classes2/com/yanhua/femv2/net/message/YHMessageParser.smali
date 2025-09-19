.class public Lcom/yanhua/femv2/net/message/YHMessageParser;
.super Ljava/lang/Object;
.source "YHMessageParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parser(Lcom/yanhua/femv2/net/message/YHMessage;)Lbuffer/IoBuffer;
    .locals 4

    .line 65
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    const/16 v1, 0x19

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/net/message/YHField;

    add-int/lit8 v1, v1, 0x2

    .line 68
    iget-short v2, v2, Lcom/yanhua/femv2/net/message/YHField;->length:S

    const v3, 0xffff

    and-int/2addr v2, v3

    add-int/2addr v1, v2

    goto :goto_0

    .line 72
    :cond_0
    new-array v0, v1, [B

    .line 73
    invoke-static {v0}, Lbuffer/IoBuffer;->wrap([B)Lbuffer/IoBuffer;

    move-result-object v0

    .line 74
    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->order(Ljava/nio/ByteOrder;)Lbuffer/IoBuffer;

    .line 76
    iget-object v2, p0, Lcom/yanhua/femv2/net/message/YHMessage;->head:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    add-int/lit8 v1, v1, -0x2

    add-int/lit8 v1, v1, -0x2

    add-int/lit8 v1, v1, -0x4

    .line 78
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 80
    iget v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 82
    iget-byte v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->role:B

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 84
    iget-short v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->flag:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 86
    iget v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->srcId:I

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 88
    iget v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->dstId:I

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 90
    iget-object v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-short v1, v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 92
    iget-object v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    if-eqz v1, :cond_2

    .line 93
    iget-object v1, p0, Lcom/yanhua/femv2/net/message/YHMessage;->fields:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/net/message/YHField;

    .line 94
    iget-short v3, v2, Lcom/yanhua/femv2/net/message/YHField;->length:S

    invoke-virtual {v0, v3}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 95
    iget-object v2, v2, Lcom/yanhua/femv2/net/message/YHField;->data:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    goto :goto_2

    .line 99
    :cond_2
    iget-object p0, p0, Lcom/yanhua/femv2/net/message/YHMessage;->tail:[B

    invoke-virtual {v0, p0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 100
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    return-object v0
.end method

.method public static parser([B)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 20
    :try_start_0
    array-length v2, p0

    invoke-static {p0, v1, v2}, Lcom/yanhua/femv2/net/message/YHMessageParser;->parser([BII)Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v1

    .line 22
    invoke-static {p0}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object p0

    .line 23
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "YHMessage parser-buffer:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 24
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 25
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "YHMessage parser:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-object v0
.end method

.method public static parser([BII)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 33
    sget-object p1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 35
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object p1

    .line 36
    sget-object p2, Lcom/yanhua/femv2/net/message/YHMessageConst;->HEAD:[B

    array-length p2, p2

    new-array p2, p2, [B

    .line 37
    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 38
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->head([B)V

    .line 39
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->length(I)V

    .line 40
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->cmd(I)V

    .line 41
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->role(B)V

    .line 42
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->flag(S)V

    .line 43
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->srcId(I)V

    .line 44
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->dstId(I)V

    .line 45
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    const v0, 0xffff

    and-int/2addr p2, v0

    if-lez p2, :cond_1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_1

    .line 48
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    and-int/2addr v2, v0

    .line 49
    new-array v3, v2, [B

    if-lez v2, :cond_0

    .line 51
    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 53
    :cond_0
    invoke-virtual {p1, v3}, Lcom/yanhua/femv2/net/message/YHMessage;->put([B)V

    add-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    goto :goto_0

    .line 56
    :cond_1
    sget-object p2, Lcom/yanhua/femv2/net/message/YHMessageConst;->TAIL:[B

    array-length p2, p2

    new-array p2, p2, [B

    .line 57
    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 58
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->tail([B)V

    return-object p1
.end method
