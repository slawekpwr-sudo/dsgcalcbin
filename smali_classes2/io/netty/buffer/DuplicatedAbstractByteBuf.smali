.class final Lio/netty/buffer/DuplicatedAbstractByteBuf;
.super Lio/netty/buffer/DuplicatedByteBuf;
.source "DuplicatedAbstractByteBuf.java"


# direct methods
.method public constructor <init>(Lio/netty/buffer/AbstractByteBuf;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lio/netty/buffer/DuplicatedByteBuf;-><init>(Lio/netty/buffer/ByteBuf;)V

    return-void
.end method

.method private unwrap0()Lio/netty/buffer/AbstractByteBuf;
    .locals 1

    .line 78
    invoke-virtual {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap()Lio/netty/buffer/ByteBuf;

    move-result-object v0

    check-cast v0, Lio/netty/buffer/AbstractByteBuf;

    return-object v0
.end method


# virtual methods
.method protected _getByte(I)B
    .locals 1

    .line 29
    invoke-direct {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/netty/buffer/AbstractByteBuf;->_getByte(I)B

    move-result p1

    return p1
.end method

.method protected _getInt(I)I
    .locals 1

    .line 44
    invoke-direct {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/netty/buffer/AbstractByteBuf;->_getInt(I)I

    move-result p1

    return p1
.end method

.method protected _getLong(I)J
    .locals 2

    .line 49
    invoke-direct {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/netty/buffer/AbstractByteBuf;->_getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method protected _getShort(I)S
    .locals 1

    .line 34
    invoke-direct {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/netty/buffer/AbstractByteBuf;->_getShort(I)S

    move-result p1

    return p1
.end method

.method protected _getUnsignedMedium(I)I
    .locals 1

    .line 39
    invoke-direct {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/netty/buffer/AbstractByteBuf;->_getUnsignedMedium(I)I

    move-result p1

    return p1
.end method

.method protected _setByte(II)V
    .locals 1

    .line 54
    invoke-direct {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/netty/buffer/AbstractByteBuf;->_setByte(II)V

    return-void
.end method

.method protected _setInt(II)V
    .locals 1

    .line 69
    invoke-direct {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/netty/buffer/AbstractByteBuf;->_setInt(II)V

    return-void
.end method

.method protected _setLong(IJ)V
    .locals 1

    .line 74
    invoke-direct {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lio/netty/buffer/AbstractByteBuf;->_setLong(IJ)V

    return-void
.end method

.method protected _setMedium(II)V
    .locals 1

    .line 64
    invoke-direct {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/netty/buffer/AbstractByteBuf;->_setMedium(II)V

    return-void
.end method

.method protected _setShort(II)V
    .locals 1

    .line 59
    invoke-direct {p0}, Lio/netty/buffer/DuplicatedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/netty/buffer/AbstractByteBuf;->_setShort(II)V

    return-void
.end method
