.class public Lbuffer/SimpleBufferAllocator;
.super Ljava/lang/Object;
.source "SimpleBufferAllocator.java"

# interfaces
.implements Lbuffer/IoBufferAllocator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbuffer/SimpleBufferAllocator$SimpleBuffer;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public allocate(IZ)Lbuffer/IoBuffer;
    .locals 0

    .line 15
    invoke-virtual {p0, p1, p2}, Lbuffer/SimpleBufferAllocator;->allocateNioBuffer(IZ)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lbuffer/SimpleBufferAllocator;->wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;

    move-result-object p1

    return-object p1
.end method

.method public allocateNioBuffer(IZ)Ljava/nio/ByteBuffer;
    .locals 0

    if-eqz p2, :cond_0

    .line 21
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    goto :goto_0

    .line 23
    :cond_0
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public dispose()V
    .locals 0

    return-void
.end method

.method public wrap(Ljava/nio/ByteBuffer;)Lbuffer/IoBuffer;
    .locals 1

    .line 30
    new-instance v0, Lbuffer/SimpleBufferAllocator$SimpleBuffer;

    invoke-direct {v0, p0, p1}, Lbuffer/SimpleBufferAllocator$SimpleBuffer;-><init>(Lbuffer/SimpleBufferAllocator;Ljava/nio/ByteBuffer;)V

    return-object v0
.end method
