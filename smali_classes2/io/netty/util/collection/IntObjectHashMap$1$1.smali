.class Lio/netty/util/collection/IntObjectHashMap$1$1;
.super Ljava/lang/Object;
.source "IntObjectHashMap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/netty/util/collection/IntObjectHashMap$1;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TV;>;"
    }
.end annotation


# instance fields
.field final iter:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Lio/netty/util/collection/IntObjectMap$Entry<",
            "TV;>;>;"
        }
    .end annotation
.end field

.field final synthetic this$1:Lio/netty/util/collection/IntObjectHashMap$1;


# direct methods
.method constructor <init>(Lio/netty/util/collection/IntObjectHashMap$1;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lio/netty/util/collection/IntObjectHashMap$1$1;->this$1:Lio/netty/util/collection/IntObjectHashMap$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 247
    iget-object p1, p0, Lio/netty/util/collection/IntObjectHashMap$1$1;->this$1:Lio/netty/util/collection/IntObjectHashMap$1;

    iget-object p1, p1, Lio/netty/util/collection/IntObjectHashMap$1;->this$0:Lio/netty/util/collection/IntObjectHashMap;

    invoke-virtual {p1}, Lio/netty/util/collection/IntObjectHashMap;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lio/netty/util/collection/IntObjectHashMap$1$1;->iter:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 250
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap$1$1;->iter:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 255
    iget-object v0, p0, Lio/netty/util/collection/IntObjectHashMap$1$1;->iter:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/netty/util/collection/IntObjectMap$Entry;

    invoke-interface {v0}, Lio/netty/util/collection/IntObjectMap$Entry;->value()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 1

    .line 260
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
