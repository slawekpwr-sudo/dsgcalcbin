.class Lbuffer/SimpleBufferAllocator$SimpleBuffer;
.super Lbuffer/AbstractIoBuffer;
.source "SimpleBufferAllocator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbuffer/SimpleBufferAllocator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SimpleBuffer"
.end annotation


# instance fields
.field private buf:Ljava/nio/ByteBuffer;

.field final synthetic this$0:Lbuffer/SimpleBufferAllocator;


# direct methods
.method protected constructor <init>(Lbuffer/SimpleBufferAllocator;Lbuffer/SimpleBufferAllocator$SimpleBuffer;Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->this$0:Lbuffer/SimpleBufferAllocator;

    .line 46
    invoke-direct {p0, p2}, Lbuffer/AbstractIoBuffer;-><init>(Lbuffer/AbstractIoBuffer;)V

    .line 47
    iput-object p3, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->buf:Ljava/nio/ByteBuffer;

    return-void
.end method

.method protected constructor <init>(Lbuffer/SimpleBufferAllocator;Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 39
    iput-object p1, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->this$0:Lbuffer/SimpleBufferAllocator;

    .line 40
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lbuffer/AbstractIoBuffer;-><init>(Lbuffer/IoBufferAllocator;I)V

    .line 41
    iput-object p2, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->buf:Ljava/nio/ByteBuffer;

    .line 42
    sget-object p1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method public array()[B
    .locals 1

    .line 71
    iget-object v0, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->buf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method public arrayOffset()I
    .locals 1

    .line 75
    iget-object v0, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->buf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    return v0
.end method

.method protected asReadOnlyBuffer0()Lbuffer/IoBuffer;
    .locals 3

    .line 67
    new-instance v0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;

    iget-object v1, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->this$0:Lbuffer/SimpleBufferAllocator;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->buf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v0, v1, p0, v2}, Lbuffer/SimpleBufferAllocator$SimpleBuffer;-><init>(Lbuffer/SimpleBufferAllocator;Lbuffer/SimpleBufferAllocator$SimpleBuffer;Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method public buf()Ljava/nio/ByteBuffer;
    .locals 1

    .line 51
    iget-object v0, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->buf:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method protected buf(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->buf:Ljava/nio/ByteBuffer;

    return-void
.end method

.method protected duplicate0()Lbuffer/IoBuffer;
    .locals 3

    .line 59
    new-instance v0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;

    iget-object v1, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->this$0:Lbuffer/SimpleBufferAllocator;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->buf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v0, v1, p0, v2}, Lbuffer/SimpleBufferAllocator$SimpleBuffer;-><init>(Lbuffer/SimpleBufferAllocator;Lbuffer/SimpleBufferAllocator$SimpleBuffer;Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method public free()V
    .locals 0

    return-void
.end method

.method public hasArray()Z
    .locals 1

    .line 79
    iget-object v0, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->buf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    return v0
.end method

.method protected slice0()Lbuffer/IoBuffer;
    .locals 3

    .line 63
    new-instance v0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;

    iget-object v1, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->this$0:Lbuffer/SimpleBufferAllocator;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;->buf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v0, v1, p0, v2}, Lbuffer/SimpleBufferAllocator$SimpleBuffer;-><init>(Lbuffer/SimpleBufferAllocator;Lbuffer/SimpleBufferAllocator$SimpleBuffer;Ljava/nio/ByteBuffer;)V

    return-object v0
.end method
