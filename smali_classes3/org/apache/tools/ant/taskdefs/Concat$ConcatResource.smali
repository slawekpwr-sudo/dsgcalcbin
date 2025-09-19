.class final Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;
.super Lorg/apache/tools/ant/types/Resource;
.source "Concat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Concat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ConcatResource"
.end annotation


# instance fields
.field private c:Lorg/apache/tools/ant/types/ResourceCollection;

.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Concat;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;Lorg/apache/tools/ant/types/ResourceCollection;)V
    .locals 0

    .line 380
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    .line 381
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->c:Lorg/apache/tools/ant/types/ResourceCollection;

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/taskdefs/Concat$1;)V
    .locals 0

    .line 377
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method


# virtual methods
.method public getInputStream()Ljava/io/InputStream;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 384
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$300(Lorg/apache/tools/ant/taskdefs/Concat;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 385
    new-instance v0, Lorg/apache/tools/ant/util/ConcatResourceInputStream;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->c:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/util/ConcatResourceInputStream;-><init>(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 386
    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/util/ConcatResourceInputStream;->setManagingComponent(Lorg/apache/tools/ant/ProjectComponent;)V

    return-object v0

    .line 389
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->c:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-interface {v2}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat;->access$400(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v1, v0, v2, v3, v4}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;Lorg/apache/tools/ant/taskdefs/Concat$1;)V

    invoke-static {v0, v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$600(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object v0

    .line 392
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$700(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$800(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v1

    if-nez v1, :cond_1

    goto/16 :goto_2

    .line 396
    :cond_1
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$700(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    .line 399
    :goto_0
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat;->access$800(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v3

    if-eqz v3, :cond_3

    add-int/lit8 v1, v1, 0x1

    .line 402
    :cond_3
    new-array v1, v1, [Ljava/io/Reader;

    const/4 v3, 0x0

    .line 404
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v5}, Lorg/apache/tools/ant/taskdefs/Concat;->access$700(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 405
    new-instance v5, Ljava/io/StringReader;

    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v6}, Lorg/apache/tools/ant/taskdefs/Concat;->access$700(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v6

    invoke-virtual {v6}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->getValue()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    aput-object v5, v1, v3

    .line 406
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v5}, Lorg/apache/tools/ant/taskdefs/Concat;->access$700(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v5

    invoke-static {v5}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->access$900(Lorg/apache/tools/ant/taskdefs/Concat$TextElement;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 407
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    aget-object v6, v1, v3

    invoke-static {v5, v6}, Lorg/apache/tools/ant/taskdefs/Concat;->access$600(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object v5

    aput-object v5, v1, v3

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :cond_5
    :goto_1
    add-int/lit8 v3, v2, 0x1

    .line 411
    aput-object v0, v1, v2

    .line 412
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$800(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 413
    new-instance v0, Ljava/io/StringReader;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Concat;->access$800(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    aput-object v0, v1, v3

    .line 414
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$800(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->access$900(Lorg/apache/tools/ant/taskdefs/Concat$TextElement;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 415
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    aget-object v2, v1, v3

    invoke-static {v0, v2}, Lorg/apache/tools/ant/taskdefs/Concat;->access$600(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object v0

    aput-object v0, v1, v3

    .line 418
    :cond_6
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1000(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    move-result-object v3

    invoke-direct {v0, v2, v1, v3, v4}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;Lorg/apache/tools/ant/taskdefs/Concat$1;)V

    .line 421
    :goto_2
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1100(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7

    new-instance v1, Lorg/apache/tools/ant/util/ReaderInputStream;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/util/ReaderInputStream;-><init>(Ljava/io/Reader;)V

    goto :goto_3

    :cond_7
    new-instance v1, Lorg/apache/tools/ant/util/ReaderInputStream;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1100(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/util/ReaderInputStream;-><init>(Ljava/io/Reader;Ljava/lang/String;)V

    :goto_3
    return-object v1
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 425
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "concat ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->c:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
