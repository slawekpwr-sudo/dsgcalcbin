.class final Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;
.super Ljava/io/Reader;
.source "Concat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Concat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MultiReader"
.end annotation


# instance fields
.field private factory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

.field private lastChars:[C

.field private lastPos:I

.field private needAddSeparator:Z

.field private reader:Ljava/io/Reader;

.field private readerSources:Ljava/util/Iterator;

.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Concat;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;)V
    .locals 1

    .line 229
    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    const/4 p1, 0x0

    .line 222
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    const/4 p1, 0x0

    .line 223
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    .line 224
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    new-array v0, v0, [C

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastChars:[C

    .line 225
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->needAddSeparator:Z

    .line 230
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->readerSources:Ljava/util/Iterator;

    .line 231
    iput-object p3, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->factory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;Lorg/apache/tools/ant/taskdefs/Concat$1;)V
    .locals 0

    .line 221
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;)V

    return-void
.end method

.method private addLastChar(C)V
    .locals 3

    .line 353
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastChars:[C

    array-length v0, v0

    add-int/lit8 v0, v0, -0x2

    :goto_0
    if-ltz v0, :cond_0

    .line 354
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastChars:[C

    add-int/lit8 v2, v0, 0x1

    aget-char v2, v1, v2

    aput-char v2, v1, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 356
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastChars:[C

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aput-char p1, v0, v1

    return-void
.end method

.method private getReader()Ljava/io/Reader;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->readerSources:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 236
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->factory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->readerSources:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;->getReader(Ljava/lang/Object;)Ljava/io/Reader;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    .line 237
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastChars:[C

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([CC)V

    .line 239
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    return-object v0
.end method

.method private isFixLastLine()Z
    .locals 1

    .line 373
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$100(Lorg/apache/tools/ant/taskdefs/Concat;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$200(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/StringBuffer;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isMissingEndOfLine()Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 364
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastChars:[C

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 365
    aget-char v2, v2, v1

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private nextReader()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 243
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->close()V

    const/4 v0, 0x0

    .line 244
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 343
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    if-eqz v0, :cond_0

    .line 344
    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    :cond_0
    return-void
.end method

.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->needAddSeparator:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 256
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 257
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_0

    .line 258
    iput v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    .line 259
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->needAddSeparator:Z

    :cond_0
    return v0

    .line 263
    :cond_1
    :goto_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->getReader()Ljava/io/Reader;

    move-result-object v0

    const/4 v2, -0x1

    if-eqz v0, :cond_3

    .line 264
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->getReader()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 266
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->nextReader()V

    .line 267
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->isFixLastLine()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->isMissingEndOfLine()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 268
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->needAddSeparator:Z

    .line 269
    iput v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    goto :goto_0

    :cond_2
    int-to-char v1, v0

    .line 272
    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->addLastChar(C)V

    return v0

    :cond_3
    return v2
.end method

.method public read([CII)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, p3

    move p3, p2

    const/4 p2, 0x0

    .line 291
    :cond_0
    :goto_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->getReader()Ljava/io/Reader;

    move-result-object v2

    const/4 v3, -0x1

    if-nez v2, :cond_3

    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->needAddSeparator:Z

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    if-nez p2, :cond_2

    return v3

    :cond_2
    return p2

    .line 292
    :cond_3
    :goto_1
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->needAddSeparator:Z

    if-eqz v2, :cond_5

    .line 293
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    aput-char v2, p1, p3

    .line 294
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_4

    .line 295
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    .line 296
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->needAddSeparator:Z

    :cond_4
    add-int/lit8 v1, v1, -0x1

    add-int/lit8 p3, p3, 0x1

    add-int/lit8 p2, p2, 0x1

    if-nez v1, :cond_0

    return p2

    .line 306
    :cond_5
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->getReader()Ljava/io/Reader;

    move-result-object v2

    invoke-virtual {v2, p1, p3, v1}, Ljava/io/Reader;->read([CII)I

    move-result v2

    const/4 v4, 0x1

    if-eq v2, v3, :cond_9

    if-nez v2, :cond_6

    goto :goto_4

    .line 314
    :cond_6
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->isFixLastLine()Z

    move-result v3

    if-eqz v3, :cond_8

    move v3, v2

    .line 316
    :goto_2
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastChars:[C

    array-length v5, v5

    sub-int v5, v2, v5

    if-le v3, v5, :cond_8

    if-gtz v3, :cond_7

    goto :goto_3

    :cond_7
    add-int v5, p3, v3

    sub-int/2addr v5, v4

    .line 321
    aget-char v5, p1, v5

    invoke-direct {p0, v5}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->addLastChar(C)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    :cond_8
    :goto_3
    sub-int/2addr v1, v2

    add-int/2addr p3, v2

    add-int/2addr p2, v2

    if-nez v1, :cond_0

    return p2

    .line 308
    :cond_9
    :goto_4
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->nextReader()V

    .line 309
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->isFixLastLine()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->isMissingEndOfLine()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 310
    iput-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->needAddSeparator:Z

    .line 311
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->lastPos:I

    goto/16 :goto_0
.end method
