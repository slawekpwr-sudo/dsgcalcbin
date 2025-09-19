.class public final Lorg/apache/tools/ant/filters/HeadFilter;
.super Lorg/apache/tools/ant/filters/BaseParamFilterReader;
.source "HeadFilter.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# static fields
.field private static final DEFAULT_NUM_LINES:I = 0xa

.field private static final LINES_KEY:Ljava/lang/String; = "lines"

.field private static final SKIP_KEY:Ljava/lang/String; = "skip"


# instance fields
.field private line:Ljava/lang/String;

.field private linePos:I

.field private lineTokenizer:Lorg/apache/tools/ant/util/LineTokenizer;

.field private lines:J

.field private linesRead:J

.field private skip:J


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 71
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>()V

    const-wide/16 v0, 0x0

    .line 46
    iput-wide v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linesRead:J

    const-wide/16 v2, 0xa

    .line 52
    iput-wide v2, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lines:J

    .line 55
    iput-wide v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->skip:J

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lineTokenizer:Lorg/apache/tools/ant/util/LineTokenizer;

    .line 61
    iput-object v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->line:Ljava/lang/String;

    const/4 v0, 0x0

    .line 63
    iput v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linePos:I

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 4

    .line 81
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>(Ljava/io/Reader;)V

    const-wide/16 v0, 0x0

    .line 46
    iput-wide v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linesRead:J

    const-wide/16 v2, 0xa

    .line 52
    iput-wide v2, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lines:J

    .line 55
    iput-wide v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->skip:J

    const/4 p1, 0x0

    .line 58
    iput-object p1, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lineTokenizer:Lorg/apache/tools/ant/util/LineTokenizer;

    .line 61
    iput-object p1, p0, Lorg/apache/tools/ant/filters/HeadFilter;->line:Ljava/lang/String;

    const/4 p1, 0x0

    .line 63
    iput p1, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linePos:I

    .line 82
    new-instance p1, Lorg/apache/tools/ant/util/LineTokenizer;

    invoke-direct {p1}, Lorg/apache/tools/ant/util/LineTokenizer;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lineTokenizer:Lorg/apache/tools/ant/util/LineTokenizer;

    .line 83
    iget-object p1, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lineTokenizer:Lorg/apache/tools/ant/util/LineTokenizer;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/util/LineTokenizer;->setIncludeDelims(Z)V

    return-void
.end method

.method private getLines()J
    .locals 2

    .line 136
    iget-wide v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lines:J

    return-wide v0
.end method

.method private getSkip()J
    .locals 2

    .line 154
    iget-wide v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->skip:J

    return-wide v0
.end method

.method private headFilter(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 200
    iget-wide v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linesRead:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linesRead:J

    .line 201
    iget-wide v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->skip:J

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    cmp-long v7, v0, v5

    if-lez v7, :cond_0

    .line 202
    iget-wide v7, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linesRead:J

    sub-long/2addr v7, v2

    cmp-long v2, v7, v0

    if-gez v2, :cond_0

    return-object v4

    .line 207
    :cond_0
    iget-wide v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lines:J

    cmp-long v2, v0, v5

    if-lez v2, :cond_1

    .line 208
    iget-wide v2, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linesRead:J

    iget-wide v5, p0, Lorg/apache/tools/ant/filters/HeadFilter;->skip:J

    add-long/2addr v0, v5

    cmp-long v5, v2, v0

    if-lez v5, :cond_1

    return-object v4

    :cond_1
    return-object p1
.end method

.method private initialize()V
    .locals 4

    .line 181
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/HeadFilter;->getParameters()[Lorg/apache/tools/ant/types/Parameter;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 183
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    .line 184
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "lines"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 185
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lines:J

    goto :goto_1

    .line 188
    :cond_0
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "skip"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 189
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/apache/tools/ant/filters/HeadFilter;->skip:J

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .locals 3

    .line 168
    new-instance v0, Lorg/apache/tools/ant/filters/HeadFilter;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/HeadFilter;-><init>(Ljava/io/Reader;)V

    .line 169
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/HeadFilter;->getLines()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/filters/HeadFilter;->setLines(J)V

    .line 170
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/HeadFilter;->getSkip()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/filters/HeadFilter;->setSkip(J)V

    const/4 p1, 0x1

    .line 171
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/HeadFilter;->setInitialized(Z)V

    return-object v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/HeadFilter;->getInitialized()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 100
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/HeadFilter;->initialize()V

    .line 101
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/HeadFilter;->setInitialized(Z)V

    .line 104
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->line:Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 113
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->line:Ljava/lang/String;

    iget v2, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linePos:I

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 114
    iget v2, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linePos:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linePos:I

    .line 115
    iget v1, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linePos:I

    iget-object v2, p0, Lorg/apache/tools/ant/filters/HeadFilter;->line:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v1, v2, :cond_2

    const/4 v1, 0x0

    .line 116
    iput-object v1, p0, Lorg/apache/tools/ant/filters/HeadFilter;->line:Ljava/lang/String;

    :cond_2
    return v0

    .line 105
    :cond_3
    :goto_1
    iget-object v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lineTokenizer:Lorg/apache/tools/ant/util/LineTokenizer;

    iget-object v2, p0, Lorg/apache/tools/ant/filters/HeadFilter;->in:Ljava/io/Reader;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/util/LineTokenizer;->getToken(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->line:Ljava/lang/String;

    .line 106
    iget-object v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->line:Ljava/lang/String;

    if-nez v0, :cond_4

    const/4 v0, -0x1

    return v0

    .line 109
    :cond_4
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/filters/HeadFilter;->headFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->line:Ljava/lang/String;

    const/4 v0, 0x0

    .line 110
    iput v0, p0, Lorg/apache/tools/ant/filters/HeadFilter;->linePos:I

    goto :goto_0
.end method

.method public setLines(J)V
    .locals 0

    .line 127
    iput-wide p1, p0, Lorg/apache/tools/ant/filters/HeadFilter;->lines:J

    return-void
.end method

.method public setSkip(J)V
    .locals 0

    .line 145
    iput-wide p1, p0, Lorg/apache/tools/ant/filters/HeadFilter;->skip:J

    return-void
.end method
