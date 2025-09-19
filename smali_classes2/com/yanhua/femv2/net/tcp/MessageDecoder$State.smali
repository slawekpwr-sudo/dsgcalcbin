.class public Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;
.super Ljava/lang/Object;
.source "MessageDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/net/tcp/MessageDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "State"
.end annotation


# instance fields
.field public buffer:Lbuffer/IoBuffer;

.field public head:B

.field public length:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x400

    .line 43
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->setAutoExpand(Z)Lbuffer/IoBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->setAutoShrink(Z)Lbuffer/IoBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    .line 44
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->length:I

    .line 46
    iput-byte v0, p0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->head:B

    return-void
.end method
