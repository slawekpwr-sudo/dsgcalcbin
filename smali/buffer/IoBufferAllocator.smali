.class public interface abstract Lbuffer/IoBufferAllocator;
.super Ljava/lang/Object;
.source "IoBufferAllocator.java"


# virtual methods
.method public abstract allocate(IZ)Lbuffer/IoBuffer;
.end method

.method public abstract allocateNioBuffer(IZ)Ljava/nio/ByteBuffer;
.end method

.method public abstract dispose()V
.end method

.method public abstract wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;
.end method
