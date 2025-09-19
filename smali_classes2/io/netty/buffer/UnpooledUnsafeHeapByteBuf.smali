.class final Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;
.super Lio/netty/buffer/UnpooledHeapByteBuf;
.source "UnpooledUnsafeHeapByteBuf.java"


# direct methods
.method constructor <init>(Lio/netty/buffer/ByteBufAllocator;II)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Lio/netty/buffer/UnpooledHeapByteBuf;-><init>(Lio/netty/buffer/ByteBufAllocator;II)V

    return-void
.end method


# virtual methods
.method protected _getByte(I)B
    .locals 1

    .line 41
    iget-object v0, p0, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->array:[B

    invoke-static {v0, p1}, Lio/netty/buffer/UnsafeByteBufUtil;->getByte([BI)B

    move-result p1

    return p1
.end method

.method protected _getInt(I)I
    .locals 1

    .line 74
    iget-object v0, p0, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->array:[B

    invoke-static {v0, p1}, Lio/netty/buffer/UnsafeByteBufUtil;->getInt([BI)I

    move-result p1

    return p1
.end method

.method protected _getLong(I)J
    .locals 2

    .line 85
    iget-object v0, p0, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->array:[B

    invoke-static {v0, p1}, Lio/netty/buffer/UnsafeByteBufUtil;->getLong([BI)J

    move-result-wide v0

    return-wide v0
.end method

.method protected _getShort(I)S
    .locals 1

    .line 52
    iget-object v0, p0, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->array:[B

    invoke-static {v0, p1}, Lio/netty/buffer/UnsafeByteBufUtil;->getShort([BI)S

    move-result p1

    return p1
.end method

.method protected _getUnsignedMedium(I)I
    .locals 1

    .line 63
    iget-object v0, p0, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->array:[B

    invoke-static {v0, p1}, Lio/netty/buffer/UnsafeByteBufUtil;->getUnsignedMedium([BI)I

    move-result p1

    return p1
.end method

.method protected _setByte(II)V
    .locals 1

    .line 97
    iget-object v0, p0, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->array:[B

    invoke-static {v0, p1, p2}, Lio/netty/buffer/UnsafeByteBufUtil;->setByte([BII)V

    return-void
.end method

.method protected _setInt(II)V
    .locals 1

    .line 133
    iget-object v0, p0, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->array:[B

    invoke-static {v0, p1, p2}, Lio/netty/buffer/UnsafeByteBufUtil;->setInt([BII)V

    return-void
.end method

.method protected _setLong(IJ)V
    .locals 1

    .line 145
    iget-object v0, p0, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->array:[B

    invoke-static {v0, p1, p2, p3}, Lio/netty/buffer/UnsafeByteBufUtil;->setLong([BIJ)V

    return-void
.end method

.method protected _setMedium(II)V
    .locals 1

    .line 121
    iget-object v0, p0, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->array:[B

    invoke-static {v0, p1, p2}, Lio/netty/buffer/UnsafeByteBufUtil;->setMedium([BII)V

    return-void
.end method

.method protected _setShort(II)V
    .locals 1

    .line 109
    iget-object v0, p0, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->array:[B

    invoke-static {v0, p1, p2}, Lio/netty/buffer/UnsafeByteBufUtil;->setShort([BII)V

    return-void
.end method

.method public getByte(I)B
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->checkIndex(I)V

    .line 36
    invoke-virtual {p0, p1}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->_getByte(I)B

    move-result p1

    return p1
.end method

.method public getInt(I)I
    .locals 1

    const/4 v0, 0x4

    .line 68
    invoke-virtual {p0, p1, v0}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->checkIndex(II)V

    .line 69
    invoke-virtual {p0, p1}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->_getInt(I)I

    move-result p1

    return p1
.end method

.method public getLong(I)J
    .locals 2

    const/16 v0, 0x8

    .line 79
    invoke-virtual {p0, p1, v0}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->checkIndex(II)V

    .line 80
    invoke-virtual {p0, p1}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->_getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getShort(I)S
    .locals 1

    const/4 v0, 0x2

    .line 46
    invoke-virtual {p0, p1, v0}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->checkIndex(II)V

    .line 47
    invoke-virtual {p0, p1}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->_getShort(I)S

    move-result p1

    return p1
.end method

.method public getUnsignedMedium(I)I
    .locals 1

    const/4 v0, 0x3

    .line 57
    invoke-virtual {p0, p1, v0}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->checkIndex(II)V

    .line 58
    invoke-virtual {p0, p1}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->_getUnsignedMedium(I)I

    move-result p1

    return p1
.end method

.method protected newSwappedByteBuf()Lio/netty/buffer/SwappedByteBuf;
    .locals 1

    .line 150
    invoke-static {}, Lio/netty/util/internal/PlatformDependent;->isUnaligned()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    new-instance v0, Lio/netty/buffer/UnsafeHeapSwappedByteBuf;

    invoke-direct {v0, p0}, Lio/netty/buffer/UnsafeHeapSwappedByteBuf;-><init>(Lio/netty/buffer/AbstractByteBuf;)V

    return-object v0

    .line 154
    :cond_0
    invoke-super {p0}, Lio/netty/buffer/UnpooledHeapByteBuf;->newSwappedByteBuf()Lio/netty/buffer/SwappedByteBuf;

    move-result-object v0

    return-object v0
.end method

.method public setByte(II)Lio/netty/buffer/ByteBuf;
    .locals 0

    .line 90
    invoke-virtual {p0, p1}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->checkIndex(I)V

    .line 91
    invoke-virtual {p0, p1, p2}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->_setByte(II)V

    return-object p0
.end method

.method public setInt(II)Lio/netty/buffer/ByteBuf;
    .locals 1

    const/4 v0, 0x4

    .line 126
    invoke-virtual {p0, p1, v0}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->checkIndex(II)V

    .line 127
    invoke-virtual {p0, p1, p2}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->_setInt(II)V

    return-object p0
.end method

.method public setLong(IJ)Lio/netty/buffer/ByteBuf;
    .locals 1

    const/16 v0, 0x8

    .line 138
    invoke-virtual {p0, p1, v0}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->checkIndex(II)V

    .line 139
    invoke-virtual {p0, p1, p2, p3}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->_setLong(IJ)V

    return-object p0
.end method

.method public setMedium(II)Lio/netty/buffer/ByteBuf;
    .locals 1

    const/4 v0, 0x3

    .line 114
    invoke-virtual {p0, p1, v0}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->checkIndex(II)V

    .line 115
    invoke-virtual {p0, p1, p2}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->_setMedium(II)V

    return-object p0
.end method

.method public setShort(II)Lio/netty/buffer/ByteBuf;
    .locals 1

    const/4 v0, 0x2

    .line 102
    invoke-virtual {p0, p1, v0}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->checkIndex(II)V

    .line 103
    invoke-virtual {p0, p1, p2}, Lio/netty/buffer/UnpooledUnsafeHeapByteBuf;->_setShort(II)V

    return-object p0
.end method
