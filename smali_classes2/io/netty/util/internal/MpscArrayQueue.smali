.class final Lio/netty/util/internal/MpscArrayQueue;
.super Lio/netty/util/internal/MpscArrayQueueConsumerField;
.source "MpscArrayQueue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/netty/util/internal/MpscArrayQueueConsumerField<",
        "TE;>;"
    }
.end annotation


# instance fields
.field p30:J

.field p31:J

.field p32:J

.field p33:J

.field p34:J

.field p35:J

.field p36:J

.field p37:J

.field p40:J

.field p41:J

.field p42:J

.field p43:J

.field p44:J

.field p45:J

.field p46:J


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lio/netty/util/internal/MpscArrayQueueConsumerField;-><init>(I)V

    return-void
.end method


# virtual methods
.method public isEmpty()Z
    .locals 5

    .line 234
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvConsumerIndex()J

    move-result-wide v0

    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvProducerIndex()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public offer(Ljava/lang/Object;)Z
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 68
    iget-wide v0, p0, Lio/netty/util/internal/MpscArrayQueue;->mask:J

    const-wide/16 v2, 0x1

    add-long v4, v0, v2

    .line 70
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvConsumerIndexCache()J

    move-result-wide v6

    .line 73
    :cond_0
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvProducerIndex()J

    move-result-wide v8

    sub-long v10, v8, v4

    cmp-long v12, v6, v10

    if-gtz v12, :cond_2

    .line 76
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvConsumerIndex()J

    move-result-wide v6

    cmp-long v12, v6, v10

    if-gtz v12, :cond_1

    const/4 p1, 0x0

    return p1

    .line 81
    :cond_1
    invoke-virtual {p0, v6, v7}, Lio/netty/util/internal/MpscArrayQueue;->svConsumerIndexCache(J)V

    :cond_2
    add-long v10, v8, v2

    .line 86
    invoke-virtual {p0, v8, v9, v10, v11}, Lio/netty/util/internal/MpscArrayQueue;->casProducerIndex(JJ)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 93
    invoke-static {v8, v9, v0, v1}, Lio/netty/util/internal/MpscArrayQueue;->calcElementOffset(JJ)J

    move-result-wide v0

    .line 94
    invoke-virtual {p0, v0, v1, p1}, Lio/netty/util/internal/MpscArrayQueue;->soElement(JLjava/lang/Object;)V

    const/4 p1, 0x1

    return p1

    .line 64
    :cond_3
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Null is not a valid element"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public peek()Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 181
    iget-object v0, p0, Lio/netty/util/internal/MpscArrayQueue;->buffer:[Ljava/lang/Object;

    .line 183
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvConsumerIndex()J

    move-result-wide v1

    .line 184
    invoke-virtual {p0, v1, v2}, Lio/netty/util/internal/MpscArrayQueue;->calcElementOffset(J)J

    move-result-wide v3

    .line 185
    invoke-static {v0, v3, v4}, Lio/netty/util/internal/MpscArrayQueue;->lvElement([Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_2

    .line 192
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvProducerIndex()J

    move-result-wide v5

    cmp-long v7, v1, v5

    if-eqz v7, :cond_1

    .line 194
    :cond_0
    invoke-static {v0, v3, v4}, Lio/netty/util/internal/MpscArrayQueue;->lvElement([Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0

    :cond_2
    :goto_0
    return-object v5
.end method

.method public poll()Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 143
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvConsumerIndex()J

    move-result-wide v0

    .line 144
    invoke-virtual {p0, v0, v1}, Lio/netty/util/internal/MpscArrayQueue;->calcElementOffset(J)J

    move-result-wide v2

    .line 146
    iget-object v4, p0, Lio/netty/util/internal/MpscArrayQueue;->buffer:[Ljava/lang/Object;

    .line 149
    invoke-static {v4, v2, v3}, Lio/netty/util/internal/MpscArrayQueue;->lvElement([Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x0

    if-nez v5, :cond_2

    .line 156
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvProducerIndex()J

    move-result-wide v7

    cmp-long v5, v0, v7

    if-eqz v5, :cond_1

    .line 158
    :cond_0
    invoke-static {v4, v2, v3}, Lio/netty/util/internal/MpscArrayQueue;->lvElement([Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_1
    return-object v6

    .line 165
    :cond_2
    :goto_0
    invoke-static {v4, v2, v3, v6}, Lio/netty/util/internal/MpscArrayQueue;->spElement([Ljava/lang/Object;JLjava/lang/Object;)V

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    .line 166
    invoke-virtual {p0, v0, v1}, Lio/netty/util/internal/MpscArrayQueue;->soConsumerIndex(J)V

    return-object v5
.end method

.method public size()I
    .locals 7

    .line 216
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvConsumerIndex()J

    move-result-wide v0

    .line 219
    :goto_0
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvProducerIndex()J

    move-result-wide v2

    .line 220
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvConsumerIndex()J

    move-result-wide v4

    cmp-long v6, v0, v4

    if-nez v6, :cond_0

    sub-long/2addr v2, v4

    long-to-int v0, v2

    return v0

    :cond_0
    move-wide v0, v4

    goto :goto_0
.end method

.method public weakOffer(Ljava/lang/Object;)I
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)I"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 108
    iget-wide v0, p0, Lio/netty/util/internal/MpscArrayQueue;->mask:J

    const-wide/16 v2, 0x1

    add-long v4, v0, v2

    .line 110
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvProducerIndex()J

    move-result-wide v6

    .line 111
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvConsumerIndexCache()J

    move-result-wide v8

    sub-long v4, v6, v4

    cmp-long v10, v8, v4

    if-gtz v10, :cond_1

    .line 114
    invoke-virtual {p0}, Lio/netty/util/internal/MpscArrayQueue;->lvConsumerIndex()J

    move-result-wide v8

    cmp-long v10, v8, v4

    if-gtz v10, :cond_0

    const/4 p1, 0x1

    return p1

    .line 118
    :cond_0
    invoke-virtual {p0, v8, v9}, Lio/netty/util/internal/MpscArrayQueue;->svConsumerIndexCache(J)V

    :cond_1
    add-long/2addr v2, v6

    .line 123
    invoke-virtual {p0, v6, v7, v2, v3}, Lio/netty/util/internal/MpscArrayQueue;->casProducerIndex(JJ)Z

    move-result v2

    if-nez v2, :cond_2

    const/4 p1, -0x1

    return p1

    .line 128
    :cond_2
    invoke-static {v6, v7, v0, v1}, Lio/netty/util/internal/MpscArrayQueue;->calcElementOffset(JJ)J

    move-result-wide v0

    .line 129
    invoke-virtual {p0, v0, v1, p1}, Lio/netty/util/internal/MpscArrayQueue;->soElement(JLjava/lang/Object;)V

    const/4 p1, 0x0

    return p1

    .line 106
    :cond_3
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Null is not a valid element"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
