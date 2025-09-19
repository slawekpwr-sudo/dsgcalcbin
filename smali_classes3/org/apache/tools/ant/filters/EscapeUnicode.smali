.class public Lorg/apache/tools/ant/filters/EscapeUnicode;
.super Lorg/apache/tools/ant/filters/BaseParamFilterReader;
.source "EscapeUnicode.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# instance fields
.field private unicodeBuf:Ljava/lang/StringBuffer;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>()V

    .line 52
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/EscapeUnicode;->unicodeBuf:Ljava/lang/StringBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>(Ljava/io/Reader;)V

    .line 63
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/EscapeUnicode;->unicodeBuf:Ljava/lang/StringBuffer;

    return-void
.end method

.method private initialize()V
    .locals 0

    return-void
.end method


# virtual methods
.method public final chain(Ljava/io/Reader;)Ljava/io/Reader;
    .locals 1

    .line 117
    new-instance v0, Lorg/apache/tools/ant/filters/EscapeUnicode;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/EscapeUnicode;-><init>(Ljava/io/Reader;)V

    const/4 p1, 0x1

    .line 118
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/EscapeUnicode;->setInitialized(Z)V

    return-object v0
.end method

.method public final read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/EscapeUnicode;->getInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    .line 78
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/EscapeUnicode;->initialize()V

    const/4 v0, 0x1

    .line 79
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/EscapeUnicode;->setInitialized(Z)V

    .line 83
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/filters/EscapeUnicode;->unicodeBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 84
    iget-object v0, p0, Lorg/apache/tools/ant/filters/EscapeUnicode;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_3

    int-to-char v2, v0

    const/16 v3, 0x80

    if-lt v2, v3, :cond_3

    .line 88
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "u0000"

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lorg/apache/tools/ant/filters/EscapeUnicode;->unicodeBuf:Ljava/lang/StringBuffer;

    .line 89
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 91
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 92
    iget-object v2, p0, Lorg/apache/tools/ant/filters/EscapeUnicode;->unicodeBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v3, v4

    add-int/2addr v3, v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuffer;->setCharAt(IC)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/16 v0, 0x5c

    goto :goto_1

    .line 100
    :cond_2
    iget-object v0, p0, Lorg/apache/tools/ant/filters/EscapeUnicode;->unicodeBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v0

    .line 101
    iget-object v2, p0, Lorg/apache/tools/ant/filters/EscapeUnicode;->unicodeBuf:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    :cond_3
    :goto_1
    return v0
.end method
