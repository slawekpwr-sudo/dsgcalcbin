.class public Lio/netty/util/internal/chmv8/LongAdderV8;
.super Lio/netty/util/internal/chmv8/Striped64;
.source "LongAdderV8.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Lio/netty/util/internal/LongCounter;


# static fields
.field private static final serialVersionUID:J = 0x6499de12a37d0a3dL


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Lio/netty/util/internal/chmv8/Striped64;-><init>()V

    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 215
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    const/4 v0, 0x0

    .line 216
    iput v0, p0, Lio/netty/util/internal/chmv8/LongAdderV8;->busy:I

    const/4 v0, 0x0

    .line 217
    iput-object v0, p0, Lio/netty/util/internal/chmv8/LongAdderV8;->cells:[Lio/netty/util/internal/chmv8/Striped64$Cell;

    .line 218
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lio/netty/util/internal/chmv8/LongAdderV8;->base:J

    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 210
    invoke-virtual {p0}, Lio/netty/util/internal/chmv8/LongAdderV8;->sum()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/io/ObjectOutputStream;->writeLong(J)V

    return-void
.end method


# virtual methods
.method public add(J)V
    .locals 6

    .line 82
    iget-object v0, p0, Lio/netty/util/internal/chmv8/LongAdderV8;->cells:[Lio/netty/util/internal/chmv8/Striped64$Cell;

    if-nez v0, :cond_0

    iget-wide v1, p0, Lio/netty/util/internal/chmv8/LongAdderV8;->base:J

    add-long v3, v1, p1

    invoke-virtual {p0, v1, v2, v3, v4}, Lio/netty/util/internal/chmv8/LongAdderV8;->casBase(JJ)Z

    move-result v1

    if-nez v1, :cond_2

    .line 84
    :cond_0
    sget-object v1, Lio/netty/util/internal/chmv8/LongAdderV8;->threadHashCode:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    array-length v3, v0

    if-lt v3, v2, :cond_1

    sub-int/2addr v3, v2

    const/4 v4, 0x0

    aget v4, v1, v4

    and-int/2addr v3, v4

    aget-object v0, v0, v3

    if-eqz v0, :cond_1

    iget-wide v2, v0, Lio/netty/util/internal/chmv8/Striped64$Cell;->value:J

    add-long v4, v2, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Lio/netty/util/internal/chmv8/Striped64$Cell;->cas(JJ)Z

    move-result v2

    if-nez v2, :cond_2

    .line 88
    :cond_1
    invoke-virtual {p0, p1, p2, v1, v2}, Lio/netty/util/internal/chmv8/LongAdderV8;->retryUpdate(J[IZ)V

    :cond_2
    return-void
.end method

.method public decrement()V
    .locals 2

    const-wide/16 v0, -0x1

    .line 103
    invoke-virtual {p0, v0, v1}, Lio/netty/util/internal/chmv8/LongAdderV8;->add(J)V

    return-void
.end method

.method public doubleValue()D
    .locals 2

    .line 205
    invoke-virtual {p0}, Lio/netty/util/internal/chmv8/LongAdderV8;->sum()J

    move-result-wide v0

    long-to-double v0, v0

    return-wide v0
.end method

.method public floatValue()F
    .locals 2

    .line 197
    invoke-virtual {p0}, Lio/netty/util/internal/chmv8/LongAdderV8;->sum()J

    move-result-wide v0

    long-to-float v0, v0

    return v0
.end method

.method final fn(JJ)J
    .locals 0

    add-long/2addr p1, p3

    return-wide p1
.end method

.method public increment()V
    .locals 2

    const-wide/16 v0, 0x1

    .line 96
    invoke-virtual {p0, v0, v1}, Lio/netty/util/internal/chmv8/LongAdderV8;->add(J)V

    return-void
.end method

.method public intValue()I
    .locals 2

    .line 189
    invoke-virtual {p0}, Lio/netty/util/internal/chmv8/LongAdderV8;->sum()J

    move-result-wide v0

    long-to-int v1, v0

    return v1
.end method

.method public longValue()J
    .locals 2

    .line 181
    invoke-virtual {p0}, Lio/netty/util/internal/chmv8/LongAdderV8;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public reset()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 137
    invoke-virtual {p0, v0, v1}, Lio/netty/util/internal/chmv8/LongAdderV8;->internalReset(J)V

    return-void
.end method

.method public sum()J
    .locals 7

    .line 116
    iget-wide v0, p0, Lio/netty/util/internal/chmv8/LongAdderV8;->base:J

    .line 117
    iget-object v2, p0, Lio/netty/util/internal/chmv8/LongAdderV8;->cells:[Lio/netty/util/internal/chmv8/Striped64$Cell;

    if-eqz v2, :cond_1

    .line 119
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    .line 121
    aget-object v5, v2, v4

    if-eqz v5, :cond_0

    .line 123
    iget-wide v5, v5, Lio/netty/util/internal/chmv8/Striped64$Cell;->value:J

    add-long/2addr v0, v5

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-wide v0
.end method

.method public sumThenReset()J
    .locals 10

    .line 151
    iget-wide v0, p0, Lio/netty/util/internal/chmv8/LongAdderV8;->base:J

    .line 152
    iget-object v2, p0, Lio/netty/util/internal/chmv8/LongAdderV8;->cells:[Lio/netty/util/internal/chmv8/Striped64$Cell;

    const-wide/16 v3, 0x0

    .line 153
    iput-wide v3, p0, Lio/netty/util/internal/chmv8/LongAdderV8;->base:J

    if-eqz v2, :cond_1

    .line 155
    array-length v5, v2

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_1

    .line 157
    aget-object v7, v2, v6

    if-eqz v7, :cond_0

    .line 159
    iget-wide v8, v7, Lio/netty/util/internal/chmv8/Striped64$Cell;->value:J

    add-long/2addr v0, v8

    .line 160
    iput-wide v3, v7, Lio/netty/util/internal/chmv8/Striped64$Cell;->value:J

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 172
    invoke-virtual {p0}, Lio/netty/util/internal/chmv8/LongAdderV8;->sum()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public value()J
    .locals 2

    .line 223
    invoke-virtual {p0}, Lio/netty/util/internal/chmv8/LongAdderV8;->sum()J

    move-result-wide v0

    return-wide v0
.end method
