.class abstract Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;
.super Lio/netty/util/internal/RecyclableMpscLinkedQueueNode;
.source "AbstractChannelHandlerContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/channel/AbstractChannelHandlerContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "AbstractWriteTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/util/internal/RecyclableMpscLinkedQueueNode<",
        "Ljava/lang/Runnable;",
        ">;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# static fields
.field private static final CLASS_SIZES:Lio/netty/util/concurrent/FastThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/concurrent/FastThreadLocal<",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private ctx:Lio/netty/channel/AbstractChannelHandlerContext;

.field private msg:Ljava/lang/Object;

.field private promise:Lio/netty/channel/ChannelPromise;

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 868
    new-instance v0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask$1;

    invoke-direct {v0}, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask$1;-><init>()V

    sput-object v0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->CLASS_SIZES:Lio/netty/util/concurrent/FastThreadLocal;

    return-void
.end method

.method private constructor <init>(Lio/netty/util/Recycler$Handle;)V
    .locals 0

    .line 892
    invoke-direct {p0, p1}, Lio/netty/util/internal/RecyclableMpscLinkedQueueNode;-><init>(Lio/netty/util/Recycler$Handle;)V

    return-void
.end method

.method synthetic constructor <init>(Lio/netty/util/Recycler$Handle;Lio/netty/channel/AbstractChannelHandlerContext$1;)V
    .locals 0

    .line 866
    invoke-direct {p0, p1}, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;-><init>(Lio/netty/util/Recycler$Handle;)V

    return-void
.end method

.method private static align(I)I
    .locals 1

    add-int/lit8 v0, p0, 0x8

    and-int/lit8 p0, p0, 0x7

    sub-int/2addr v0, p0

    return v0
.end method

.method private static estimateSize(Ljava/lang/Class;Ljava/util/Map;Ljava/util/Set;)I
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    .line 921
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 923
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_0
    const/4 v0, 0x0

    if-eqz p2, :cond_1

    .line 927
    invoke-interface {p2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    .line 931
    :cond_1
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    .line 934
    :cond_2
    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x8

    const/16 v3, 0x8

    move-object v2, p0

    :goto_0
    if-eqz v2, :cond_5

    .line 938
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v4

    .line 939
    array-length v5, v4

    move v6, v3

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v5, :cond_4

    aget-object v7, v4, v3

    .line 940
    invoke-virtual {v7}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v8

    and-int/2addr v8, v1

    if-eqz v8, :cond_3

    goto :goto_2

    .line 945
    :cond_3
    invoke-virtual {v7}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v7

    invoke-static {v7, p1, p2}, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->estimateSize(Ljava/lang/Class;Ljava/util/Map;Ljava/util/Set;)I

    move-result v7

    add-int/2addr v6, v7

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 937
    :cond_4
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    move v3, v6

    goto :goto_0

    .line 949
    :cond_5
    invoke-interface {p2, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 952
    invoke-static {v3}, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->align(I)I

    move-result p2

    .line 955
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return p2
.end method

.method private static estimateSize(Ljava/lang/Object;Ljava/util/Map;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 896
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->estimateSize(Ljava/lang/Class;Ljava/util/Map;Ljava/util/Set;)I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    .line 898
    instance-of v1, p0, Lio/netty/buffer/ByteBuf;

    if-eqz v1, :cond_0

    .line 899
    check-cast p0, Lio/netty/buffer/ByteBuf;

    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result p0

    :goto_0
    add-int/2addr v0, p0

    goto :goto_2

    .line 900
    :cond_0
    instance-of v1, p0, Lio/netty/buffer/ByteBufHolder;

    if-eqz v1, :cond_1

    .line 901
    check-cast p0, Lio/netty/buffer/ByteBufHolder;

    invoke-interface {p0}, Lio/netty/buffer/ByteBufHolder;->content()Lio/netty/buffer/ByteBuf;

    move-result-object p0

    invoke-virtual {p0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result p0

    goto :goto_0

    .line 902
    :cond_1
    instance-of v1, p0, Lio/netty/channel/FileRegion;

    if-eqz v1, :cond_2

    goto :goto_2

    .line 904
    :cond_2
    instance-of v1, p0, [B

    if-eqz v1, :cond_3

    .line 905
    check-cast p0, [B

    check-cast p0, [B

    array-length p0, p0

    goto :goto_0

    .line 906
    :cond_3
    instance-of v1, p0, Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_4

    .line 907
    check-cast p0, Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    goto :goto_0

    .line 908
    :cond_4
    instance-of v1, p0, Ljava/lang/CharSequence;

    if-eqz v1, :cond_5

    .line 909
    check-cast p0, Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    shl-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 910
    :cond_5
    instance-of v1, p0, Ljava/lang/Iterable;

    if-eqz v1, :cond_6

    .line 911
    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 912
    invoke-static {v1, p1}, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->estimateSize(Ljava/lang/Object;Ljava/util/Map;)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_1

    .line 916
    :cond_6
    :goto_2
    invoke-static {v0}, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->align(I)I

    move-result p0

    return p0
.end method

.method protected static init(Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;Lio/netty/channel/AbstractChannelHandlerContext;Ljava/lang/Object;Lio/netty/channel/ChannelPromise;)V
    .locals 0

    .line 965
    iput-object p1, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->ctx:Lio/netty/channel/AbstractChannelHandlerContext;

    .line 966
    iput-object p2, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->msg:Ljava/lang/Object;

    .line 967
    iput-object p3, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->promise:Lio/netty/channel/ChannelPromise;

    .line 968
    invoke-static {p1}, Lio/netty/channel/AbstractChannelHandlerContext;->access$1800(Lio/netty/channel/AbstractChannelHandlerContext;)Lio/netty/channel/AbstractChannel;

    move-result-object p3

    invoke-virtual {p3}, Lio/netty/channel/AbstractChannel;->estimatorHandle()Lio/netty/channel/MessageSizeEstimator$Handle;

    move-result-object p3

    invoke-interface {p3, p2}, Lio/netty/channel/MessageSizeEstimator$Handle;->size(Ljava/lang/Object;)I

    move-result p2

    sget-object p3, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->CLASS_SIZES:Lio/netty/util/concurrent/FastThreadLocal;

    invoke-virtual {p3}, Lio/netty/util/concurrent/FastThreadLocal;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map;

    invoke-static {p0, p3}, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->estimateSize(Ljava/lang/Object;Ljava/util/Map;)I

    move-result p3

    add-int/2addr p2, p3

    iput p2, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->size:I

    .line 970
    invoke-static {p1}, Lio/netty/channel/AbstractChannelHandlerContext;->access$1800(Lio/netty/channel/AbstractChannelHandlerContext;)Lio/netty/channel/AbstractChannel;

    move-result-object p1

    invoke-virtual {p1}, Lio/netty/channel/AbstractChannel;->unsafe()Lio/netty/channel/Channel$Unsafe;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/channel/Channel$Unsafe;->outboundBuffer()Lio/netty/channel/ChannelOutboundBuffer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 973
    iget p0, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->size:I

    int-to-long p2, p0

    invoke-virtual {p1, p2, p3}, Lio/netty/channel/ChannelOutboundBuffer;->incrementPendingOutboundBytes(J)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    const/4 v0, 0x0

    .line 980
    :try_start_0
    iget v1, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->size:I

    if-lez v1, :cond_0

    .line 981
    iget-object v1, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->ctx:Lio/netty/channel/AbstractChannelHandlerContext;

    invoke-static {v1}, Lio/netty/channel/AbstractChannelHandlerContext;->access$1800(Lio/netty/channel/AbstractChannelHandlerContext;)Lio/netty/channel/AbstractChannel;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/channel/AbstractChannel;->unsafe()Lio/netty/channel/Channel$Unsafe;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/channel/Channel$Unsafe;->outboundBuffer()Lio/netty/channel/ChannelOutboundBuffer;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 984
    iget v2, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->size:I

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lio/netty/channel/ChannelOutboundBuffer;->decrementPendingOutboundBytes(J)V

    .line 987
    :cond_0
    iget-object v1, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->ctx:Lio/netty/channel/AbstractChannelHandlerContext;

    iget-object v2, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->msg:Ljava/lang/Object;

    iget-object v3, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->promise:Lio/netty/channel/ChannelPromise;

    invoke-virtual {p0, v1, v2, v3}, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->write(Lio/netty/channel/AbstractChannelHandlerContext;Ljava/lang/Object;Lio/netty/channel/ChannelPromise;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 990
    iput-object v0, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->ctx:Lio/netty/channel/AbstractChannelHandlerContext;

    .line 991
    iput-object v0, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->msg:Ljava/lang/Object;

    .line 992
    iput-object v0, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->promise:Lio/netty/channel/ChannelPromise;

    return-void

    :catchall_0
    move-exception v1

    .line 990
    iput-object v0, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->ctx:Lio/netty/channel/AbstractChannelHandlerContext;

    .line 991
    iput-object v0, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->msg:Ljava/lang/Object;

    .line 992
    iput-object v0, p0, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->promise:Lio/netty/channel/ChannelPromise;

    throw v1
.end method

.method public bridge synthetic value()Ljava/lang/Object;
    .locals 1

    .line 866
    invoke-virtual {p0}, Lio/netty/channel/AbstractChannelHandlerContext$AbstractWriteTask;->value()Ljava/lang/Runnable;

    move-result-object v0

    return-object v0
.end method

.method public value()Ljava/lang/Runnable;
    .locals 0

    return-object p0
.end method

.method protected write(Lio/netty/channel/AbstractChannelHandlerContext;Ljava/lang/Object;Lio/netty/channel/ChannelPromise;)V
    .locals 0

    .line 1002
    invoke-static {p1, p2, p3}, Lio/netty/channel/AbstractChannelHandlerContext;->access$1900(Lio/netty/channel/AbstractChannelHandlerContext;Ljava/lang/Object;Lio/netty/channel/ChannelPromise;)V

    return-void
.end method
