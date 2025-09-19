.class Lcom/yanhua/femv2/net/tcp/MessageDecoder$1;
.super Ljava/lang/Object;
.source "MessageDecoder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/net/tcp/MessageDecoder;->process(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/net/tcp/MessageDecoder;

.field final synthetic val$out:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/net/tcp/MessageDecoder;Ljava/util/List;)V
    .locals 0

    .line 361
    iput-object p1, p0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$1;->this$0:Lcom/yanhua/femv2/net/tcp/MessageDecoder;

    iput-object p2, p0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$1;->val$out:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 365
    :cond_0
    :goto_0
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$000()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v1, 0x0

    if-lez v0, :cond_9

    .line 367
    :try_start_1
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$000()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 369
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v2}, Lbuffer/IoBuffer;->remaining()I

    move-result v2

    .line 370
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v3

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v3}, Lbuffer/IoBuffer;->hasRemaining()Z

    .line 371
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v3

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v3, v2}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 373
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v3

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v3}, Lbuffer/IoBuffer;->capacity()I

    move-result v3

    invoke-virtual {v2, v3}, Lbuffer/IoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 374
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v2}, Lbuffer/IoBuffer;->capacity()I

    move-result v2

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v3

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v3}, Lbuffer/IoBuffer;->position()I

    move-result v3

    sub-int/2addr v2, v3

    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 376
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v3

    iget-object v3, v3, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v3}, Lbuffer/IoBuffer;->capacity()I

    move-result v3

    array-length v4, v0

    add-int/2addr v3, v4

    invoke-virtual {v2, v3}, Lbuffer/IoBuffer;->capacity(I)Lbuffer/IoBuffer;

    .line 379
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v2, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 382
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    :cond_2
    const/4 v0, 0x0

    .line 384
    :goto_1
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v2}, Lbuffer/IoBuffer;->limit()I

    move-result v2

    const/4 v3, 0x1

    if-ge v0, v2, :cond_7

    .line 386
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v2}, Lbuffer/IoBuffer;->mark()Lbuffer/IoBuffer;

    .line 387
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "netty:MessageDecoder(currentPos):"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 388
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "netty:MessageDecoder(mark):"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v5

    iget-object v5, v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v5}, Lbuffer/IoBuffer;->mark()Lbuffer/IoBuffer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 389
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "netty:MessageDecoder(limit):"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v5

    iget-object v5, v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v5}, Lbuffer/IoBuffer;->limit()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 391
    iget-object v2, p0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$1;->this$0:Lcom/yanhua/femv2/net/tcp/MessageDecoder;

    invoke-static {v2, v0}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$200(Lcom/yanhua/femv2/net/tcp/MessageDecoder;I)I

    move-result v2

    .line 392
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "netty:MessageDecoder(startPos):"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-ltz v2, :cond_7

    .line 396
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v4

    iget-object v4, v4, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    add-int/lit8 v5, v2, 0x2

    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->getInt(I)I

    move-result v4

    .line 398
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v5

    iget-object v5, v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v5}, Lbuffer/IoBuffer;->remaining()I

    move-result v5

    add-int/lit8 v6, v4, 0x2

    if-ge v5, v6, :cond_4

    .line 401
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->reset()Lbuffer/IoBuffer;

    if-eqz v2, :cond_3

    .line 404
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 406
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->compact()Lbuffer/IoBuffer;

    .line 407
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "netty:MessageDecoder(throw data):"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 408
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v4

    iget-object v4, v4, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v4}, Lbuffer/IoBuffer;->remaining()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 407
    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_3
    const/4 v0, 0x1

    goto/16 :goto_4

    :cond_4
    add-int/2addr v4, v2

    add-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x4

    .line 414
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$300()[B

    move-result-object v5

    aget-byte v5, v5, v1

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v7

    iget-object v7, v7, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v7, v4}, Lbuffer/IoBuffer;->get(I)B

    move-result v7

    if-ne v5, v7, :cond_6

    .line 415
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$300()[B

    move-result-object v5

    aget-byte v5, v5, v3

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v7

    iget-object v7, v7, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v7, v4}, Lbuffer/IoBuffer;->get(I)B

    move-result v4

    if-eq v5, v4, :cond_5

    goto/16 :goto_2

    :cond_5
    add-int/lit8 v6, v6, 0x2

    add-int/lit8 v6, v6, 0x4

    .line 424
    new-array v0, v6, [B

    .line 425
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "netty:MessageDecoder(process-remaining):"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 426
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v6

    iget-object v6, v6, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v6}, Lbuffer/IoBuffer;->remaining()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 425
    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 427
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v4

    iget-object v4, v4, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v4, v2}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 428
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v2, v0}, Lbuffer/IoBuffer;->get([B)Lbuffer/IoBuffer;

    .line 429
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "netty:MessageDecoder(process):"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 430
    invoke-static {v0}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 429
    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 431
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "netty:MessageDecoder(process-remaining2):"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 432
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v5

    iget-object v5, v5, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v5}, Lbuffer/IoBuffer;->remaining()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 431
    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 433
    invoke-static {v0}, Lcom/yanhua/femv2/net/message/YHMessageParser;->parser([B)Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    .line 434
    iget-object v2, p0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$1;->val$out:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 436
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->remaining()I

    move-result v0

    .line 437
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v2}, Lbuffer/IoBuffer;->compact()Lbuffer/IoBuffer;

    .line 438
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v2, v0}, Lbuffer/IoBuffer;->limit(I)Lbuffer/IoBuffer;

    .line 441
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_2

    .line 442
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "netty:MessageDecoder(process-):"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 443
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v4

    iget-object v4, v4, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v4}, Lbuffer/IoBuffer;->remaining()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 442
    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    :goto_2
    add-int/lit8 v0, v0, 0x2

    .line 420
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v2, v0}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    goto/16 :goto_1

    :cond_7
    :goto_3
    const/4 v0, 0x0

    :goto_4
    if-nez v0, :cond_0

    .line 455
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 456
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$400()[B

    move-result-object v0

    aget-byte v0, v0, v1

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v4

    iget-object v4, v4, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v4}, Lbuffer/IoBuffer;->limit()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v3}, Lbuffer/IoBuffer;->get(I)B

    move-result v2

    if-ne v0, v2, :cond_8

    .line 457
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    .line 458
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 459
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$400()[B

    move-result-object v2

    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    goto/16 :goto_0

    .line 461
    :cond_8
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    .line 462
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 466
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 467
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    .line 468
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 472
    :cond_9
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$500()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_5

    :catch_1
    move-exception v0

    .line 474
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 475
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v1}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    .line 476
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/MessageDecoder;->access$100()Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/net/tcp/MessageDecoder$State;->buffer:Lbuffer/IoBuffer;

    invoke-virtual {v1}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 477
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_5
    return-void
.end method
