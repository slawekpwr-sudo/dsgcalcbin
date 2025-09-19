.class Lbuffer/CachedBufferAllocator$CachedBuffer;
.super Lbuffer/AbstractIoBuffer;
.source "CachedBufferAllocator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbuffer/CachedBufferAllocator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CachedBuffer"
.end annotation


# instance fields
.field private buf:Ljava/nio/ByteBuffer;

.field private final ownerThread:Ljava/lang/Thread;

.field final synthetic this$0:Lbuffer/CachedBufferAllocator;


# direct methods
.method protected constructor <init>(Lbuffer/CachedBufferAllocator;Lbuffer/CachedBufferAllocator$CachedBuffer;Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    .line 123
    invoke-direct {p0, p2}, Lbuffer/AbstractIoBuffer;-><init>(Lbuffer/AbstractIoBuffer;)V

    .line 113
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->ownerThread:Ljava/lang/Thread;

    .line 124
    iput-object p3, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf:Ljava/nio/ByteBuffer;

    return-void
.end method

.method protected constructor <init>(Lbuffer/CachedBufferAllocator;Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 116
    iput-object p1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    .line 117
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;-><init>(Lbuffer/IoBufferAllocator;I)V

    .line 113
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->ownerThread:Ljava/lang/Thread;

    .line 118
    iput-object p2, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf:Ljava/nio/ByteBuffer;

    .line 119
    sget-object p1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private free(Ljava/nio/ByteBuffer;)V
    .locals 3

    if-eqz p1, :cond_3

    .line 171
    iget-object v0, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-static {v0}, Lbuffer/CachedBufferAllocator;->access$0(Lbuffer/CachedBufferAllocator;)I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    iget-object v1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-static {v1}, Lbuffer/CachedBufferAllocator;->access$0(Lbuffer/CachedBufferAllocator;)I

    move-result v1

    if-gt v0, v1, :cond_3

    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lbuffer/CachedBufferAllocator$CachedBuffer;->isDerived()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->ownerThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_3

    .line 173
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 174
    iget-object v0, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-static {v0}, Lbuffer/CachedBufferAllocator;->access$1(Lbuffer/CachedBufferAllocator;)Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Queue;

    goto :goto_0

    .line 176
    :cond_1
    iget-object v0, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-static {v0}, Lbuffer/CachedBufferAllocator;->access$2(Lbuffer/CachedBufferAllocator;)Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Queue;

    :goto_0
    if-eqz v0, :cond_3

    .line 180
    iget-object v1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-static {v1}, Lbuffer/CachedBufferAllocator;->access$3(Lbuffer/CachedBufferAllocator;)I

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Queue;->size()I

    move-result v1

    iget-object v2, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-static {v2}, Lbuffer/CachedBufferAllocator;->access$3(Lbuffer/CachedBufferAllocator;)I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 181
    :cond_2
    new-instance v1, Lbuffer/CachedBufferAllocator$CachedBuffer;

    iget-object v2, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v1, v2, p1}, Lbuffer/CachedBufferAllocator$CachedBuffer;-><init>(Lbuffer/CachedBufferAllocator;Ljava/nio/ByteBuffer;)V

    invoke-interface {v0, v1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    :cond_3
    return-void
.end method


# virtual methods
.method public array()[B
    .locals 1

    .line 154
    invoke-virtual {p0}, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method public arrayOffset()I
    .locals 1

    .line 158
    invoke-virtual {p0}, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    return v0
.end method

.method protected asReadOnlyBuffer0()Lbuffer/IoBuffer;
    .locals 3

    .line 150
    new-instance v0, Lbuffer/CachedBufferAllocator$CachedBuffer;

    iget-object v1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v0, v1, p0, v2}, Lbuffer/CachedBufferAllocator$CachedBuffer;-><init>(Lbuffer/CachedBufferAllocator;Lbuffer/CachedBufferAllocator$CachedBuffer;Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method public buf()Ljava/nio/ByteBuffer;
    .locals 2

    .line 128
    iget-object v0, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_0

    return-object v0

    .line 129
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Buffer has been freed already."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected buf(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 136
    iget-object v0, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf:Ljava/nio/ByteBuffer;

    .line 137
    iput-object p1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf:Ljava/nio/ByteBuffer;

    .line 138
    invoke-direct {p0, v0}, Lbuffer/CachedBufferAllocator$CachedBuffer;->free(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method protected duplicate0()Lbuffer/IoBuffer;
    .locals 3

    .line 142
    new-instance v0, Lbuffer/CachedBufferAllocator$CachedBuffer;

    iget-object v1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v0, v1, p0, v2}, Lbuffer/CachedBufferAllocator$CachedBuffer;-><init>(Lbuffer/CachedBufferAllocator;Lbuffer/CachedBufferAllocator$CachedBuffer;Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method public free()V
    .locals 1

    .line 166
    iget-object v0, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf:Ljava/nio/ByteBuffer;

    invoke-direct {p0, v0}, Lbuffer/CachedBufferAllocator$CachedBuffer;->free(Ljava/nio/ByteBuffer;)V

    const/4 v0, 0x0

    .line 167
    iput-object v0, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public hasArray()Z
    .locals 1

    .line 162
    invoke-virtual {p0}, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    return v0
.end method

.method protected slice0()Lbuffer/IoBuffer;
    .locals 3

    .line 146
    new-instance v0, Lbuffer/CachedBufferAllocator$CachedBuffer;

    iget-object v1, p0, Lbuffer/CachedBufferAllocator$CachedBuffer;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lbuffer/CachedBufferAllocator$CachedBuffer;->buf()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v0, v1, p0, v2}, Lbuffer/CachedBufferAllocator$CachedBuffer;-><init>(Lbuffer/CachedBufferAllocator;Lbuffer/CachedBufferAllocator$CachedBuffer;Ljava/nio/ByteBuffer;)V

    return-object v0
.end method
