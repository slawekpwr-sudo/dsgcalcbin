.class Lbuffer/CachedBufferAllocator$2;
.super Ljava/lang/ThreadLocal;
.source "CachedBufferAllocator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbuffer/CachedBufferAllocator;-><init>(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbuffer/CachedBufferAllocator;


# direct methods
.method constructor <init>(Lbuffer/CachedBufferAllocator;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lbuffer/CachedBufferAllocator$2;->this$0:Lbuffer/CachedBufferAllocator;

    .line 40
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic initialValue()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lbuffer/CachedBufferAllocator$2;->initialValue()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method protected initialValue()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Queue<",
            "Lbuffer/CachedBufferAllocator$CachedBuffer;",
            ">;>;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lbuffer/CachedBufferAllocator$2;->this$0:Lbuffer/CachedBufferAllocator;

    invoke-virtual {v0}, Lbuffer/CachedBufferAllocator;->newPoolMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method
