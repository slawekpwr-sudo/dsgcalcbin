.class public Lio/netty/channel/FixedRecvByteBufAllocator;
.super Ljava/lang/Object;
.source "FixedRecvByteBufAllocator.java"

# interfaces
.implements Lio/netty/channel/RecvByteBufAllocator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/channel/FixedRecvByteBufAllocator$HandleImpl;
    }
.end annotation


# instance fields
.field private final handle:Lio/netty/channel/RecvByteBufAllocator$Handle;


# direct methods
.method public constructor <init>(I)V
    .locals 3

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-lez p1, :cond_0

    .line 62
    new-instance v0, Lio/netty/channel/FixedRecvByteBufAllocator$HandleImpl;

    invoke-direct {v0, p1}, Lio/netty/channel/FixedRecvByteBufAllocator$HandleImpl;-><init>(I)V

    iput-object v0, p0, Lio/netty/channel/FixedRecvByteBufAllocator;->handle:Lio/netty/channel/RecvByteBufAllocator$Handle;

    return-void

    .line 58
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bufferSize must greater than 0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public newHandle()Lio/netty/channel/RecvByteBufAllocator$Handle;
    .locals 1

    .line 67
    iget-object v0, p0, Lio/netty/channel/FixedRecvByteBufAllocator;->handle:Lio/netty/channel/RecvByteBufAllocator$Handle;

    return-object v0
.end method
