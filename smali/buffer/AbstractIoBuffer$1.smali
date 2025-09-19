.class Lbuffer/AbstractIoBuffer$1;
.super Ljava/io/InputStream;
.source "AbstractIoBuffer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbuffer/AbstractIoBuffer;->asInputStream()Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbuffer/AbstractIoBuffer;


# direct methods
.method constructor <init>(Lbuffer/AbstractIoBuffer;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    .line 917
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public available()I
    .locals 1

    .line 919
    iget-object v0, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {v0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    return v0
.end method

.method public declared-synchronized mark(I)V
    .locals 0

    monitor-enter p0

    .line 923
    :try_start_0
    iget-object p1, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {p1}, Lbuffer/AbstractIoBuffer;->mark()Lbuffer/IoBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 924
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public markSupported()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public read()I
    .locals 1

    .line 931
    iget-object v0, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {v0}, Lbuffer/AbstractIoBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {v0}, Lbuffer/AbstractIoBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public read([BII)I
    .locals 1

    .line 935
    iget-object v0, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {v0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    if-lez v0, :cond_0

    .line 937
    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 938
    iget-object v0, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lbuffer/AbstractIoBuffer;->get([BII)Lbuffer/IoBuffer;

    return p3

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public declared-synchronized reset()V
    .locals 1

    monitor-enter p0

    .line 946
    :try_start_0
    iget-object v0, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {v0}, Lbuffer/AbstractIoBuffer;->reset()Lbuffer/IoBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 947
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public skip(J)J
    .locals 3

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    .line 952
    iget-object p1, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {p1}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result p1

    goto :goto_0

    .line 954
    :cond_0
    iget-object v0, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {v0}, Lbuffer/AbstractIoBuffer;->remaining()I

    move-result v0

    long-to-int p2, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 957
    :goto_0
    iget-object p2, p0, Lbuffer/AbstractIoBuffer$1;->this$0:Lbuffer/AbstractIoBuffer;

    invoke-virtual {p2, p1}, Lbuffer/AbstractIoBuffer;->skip(I)Lbuffer/IoBuffer;

    int-to-long p1, p1

    return-wide p1
.end method
