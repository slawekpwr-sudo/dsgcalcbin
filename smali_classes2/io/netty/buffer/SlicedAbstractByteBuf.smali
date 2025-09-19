.class final Lio/netty/buffer/SlicedAbstractByteBuf;
.super Lio/netty/buffer/SlicedByteBuf;
.source "SlicedAbstractByteBuf.java"


# direct methods
.method constructor <init>(Lio/netty/buffer/AbstractByteBuf;II)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2, p3}, Lio/netty/buffer/SlicedByteBuf;-><init>(Lio/netty/buffer/ByteBuf;II)V

    return-void
.end method

.method private unwrap0()Lio/netty/buffer/AbstractByteBuf;
    .locals 1

    .line 79
    invoke-virtual {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap()Lio/netty/buffer/ByteBuf;

    move-result-object v0

    check-cast v0, Lio/netty/buffer/AbstractByteBuf;

    return-object v0
.end method


# virtual methods
.method protected _getByte(I)B
    .locals 1

    .line 30
    invoke-direct {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/netty/buffer/SlicedAbstractByteBuf;->idx(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lio/netty/buffer/AbstractByteBuf;->_getByte(I)B

    move-result p1

    return p1
.end method

.method protected _getInt(I)I
    .locals 1

    .line 45
    invoke-direct {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/netty/buffer/SlicedAbstractByteBuf;->idx(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lio/netty/buffer/AbstractByteBuf;->_getInt(I)I

    move-result p1

    return p1
.end method

.method protected _getLong(I)J
    .locals 2

    .line 50
    invoke-direct {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/netty/buffer/SlicedAbstractByteBuf;->idx(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lio/netty/buffer/AbstractByteBuf;->_getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method protected _getShort(I)S
    .locals 1

    .line 35
    invoke-direct {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/netty/buffer/SlicedAbstractByteBuf;->idx(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lio/netty/buffer/AbstractByteBuf;->_getShort(I)S

    move-result p1

    return p1
.end method

.method protected _getUnsignedMedium(I)I
    .locals 1

    .line 40
    invoke-direct {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/netty/buffer/SlicedAbstractByteBuf;->idx(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lio/netty/buffer/AbstractByteBuf;->_getUnsignedMedium(I)I

    move-result p1

    return p1
.end method

.method protected _setByte(II)V
    .locals 1

    .line 55
    invoke-direct {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/netty/buffer/SlicedAbstractByteBuf;->idx(I)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Lio/netty/buffer/AbstractByteBuf;->_setByte(II)V

    return-void
.end method

.method protected _setInt(II)V
    .locals 1

    .line 70
    invoke-direct {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/netty/buffer/SlicedAbstractByteBuf;->idx(I)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Lio/netty/buffer/AbstractByteBuf;->_setInt(II)V

    return-void
.end method

.method protected _setLong(IJ)V
    .locals 1

    .line 75
    invoke-direct {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/netty/buffer/SlicedAbstractByteBuf;->idx(I)I

    move-result p1

    invoke-virtual {v0, p1, p2, p3}, Lio/netty/buffer/AbstractByteBuf;->_setLong(IJ)V

    return-void
.end method

.method protected _setMedium(II)V
    .locals 1

    .line 65
    invoke-direct {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/netty/buffer/SlicedAbstractByteBuf;->idx(I)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Lio/netty/buffer/AbstractByteBuf;->_setMedium(II)V

    return-void
.end method

.method protected _setShort(II)V
    .locals 1

    .line 60
    invoke-direct {p0}, Lio/netty/buffer/SlicedAbstractByteBuf;->unwrap0()Lio/netty/buffer/AbstractByteBuf;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/netty/buffer/SlicedAbstractByteBuf;->idx(I)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Lio/netty/buffer/AbstractByteBuf;->_setShort(II)V

    return-void
.end method
