.class public Lcom/yanhua/femv2/xml/xml/XMLReader;
.super Ljava/lang/Object;
.source "XMLReader.java"


# instance fields
.field private LinePattern:Ljava/util/regex/Pattern;

.field private root:Lcom/yanhua/femv2/xml/xml/XMLNode;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "<([\\d+Nn])[bB]?(.*)>(.*)</\\1[bB]?>"

    .line 12
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLReader;->LinePattern:Ljava/util/regex/Pattern;

    .line 14
    new-instance v0, Lcom/yanhua/femv2/xml/xml/XMLNode;

    invoke-direct {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLReader;->root:Lcom/yanhua/femv2/xml/xml/XMLNode;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/xml/xml/XMLReader;Ljava/lang/String;Lcom/yanhua/femv2/xml/xml/XMLNode;)Lcom/yanhua/femv2/xml/xml/XMLNode;
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/xml/xml/XMLReader;->procXmlLine(Ljava/lang/String;Lcom/yanhua/femv2/xml/xml/XMLNode;)Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object p0

    return-object p0
.end method

.method private group(Ljava/util/regex/Matcher;I)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    .line 103
    :try_start_0
    invoke-virtual {p1, p2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 104
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\r"

    .line 105
    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    const-string p2, "\n"

    .line 106
    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    const-string p2, "\t"

    .line 107
    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method private number(Ljava/lang/String;)I
    .locals 0

    .line 117
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, -0x1

    return p1
.end method

.method private procXmlLine(Ljava/lang/String;Lcom/yanhua/femv2/xml/xml/XMLNode;)Lcom/yanhua/femv2/xml/xml/XMLNode;
    .locals 9

    if-eqz p1, :cond_7

    const-string v0, ""

    .line 43
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 50
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/xml/xml/XMLReader;->LinePattern:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 51
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v1, 0x1

    .line 53
    invoke-direct {p0, p1, v1}, Lcom/yanhua/femv2/xml/xml/XMLReader;->group(Ljava/util/regex/Matcher;I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    .line 54
    invoke-direct {p0, p1, v3}, Lcom/yanhua/femv2/xml/xml/XMLReader;->group(Ljava/util/regex/Matcher;I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    .line 55
    invoke-direct {p0, p1, v4}, Lcom/yanhua/femv2/xml/xml/XMLReader;->group(Ljava/util/regex/Matcher;I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "N"

    .line 56
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "."

    if-eqz v5, :cond_2

    .line 57
    new-instance v3, Lcom/yanhua/femv2/xml/xml/XMLNode;

    invoke-direct {v3}, Lcom/yanhua/femv2/xml/xml/XMLNode;-><init>()V

    .line 58
    invoke-virtual {v3, p2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setParent(Lcom/yanhua/femv2/xml/xml/XMLNode;)V

    const v5, 0x7fffffff

    .line 59
    invoke-virtual {v3, v5}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setNumber(I)V

    .line 60
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getMark()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setMark(Ljava/lang/String;)V

    .line 61
    invoke-virtual {v3, v4}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setValue(Ljava/lang/String;)V

    .line 63
    invoke-virtual {p2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    invoke-virtual {p2, v1}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setN(Z)V

    goto :goto_0

    .line 66
    :cond_2
    invoke-direct {p0, v2}, Lcom/yanhua/femv2/xml/xml/XMLReader;->number(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_1

    add-int/lit8 v5, v2, -0x1

    .line 68
    invoke-direct {p0, p2, v5}, Lcom/yanhua/femv2/xml/xml/XMLReader;->up(Lcom/yanhua/femv2/xml/xml/XMLNode;I)Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object p2

    if-nez v2, :cond_5

    const/4 v5, 0x0

    .line 72
    invoke-virtual {p2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lez v7, :cond_4

    .line 73
    invoke-virtual {p2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 74
    invoke-virtual {v8}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    const/4 v5, 0x1

    :cond_4
    if-eqz v5, :cond_5

    .line 82
    iget-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLReader;->root:Lcom/yanhua/femv2/xml/xml/XMLNode;

    return-object p1

    .line 85
    :cond_5
    new-instance v5, Lcom/yanhua/femv2/xml/xml/XMLNode;

    invoke-direct {v5}, Lcom/yanhua/femv2/xml/xml/XMLNode;-><init>()V

    .line 86
    invoke-virtual {v5, p2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setParent(Lcom/yanhua/femv2/xml/xml/XMLNode;)V

    .line 87
    invoke-virtual {v5, v2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setNumber(I)V

    .line 88
    invoke-virtual {v5, v4}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setValue(Ljava/lang/String;)V

    .line 89
    invoke-virtual {p2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getMark()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_6

    move-object v1, v0

    goto :goto_1

    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getMark()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v5, v1}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setMark(Ljava/lang/String;)V

    .line 90
    invoke-virtual {v5, v3}, Lcom/yanhua/femv2/xml/xml/XMLNode;->setAttr(Ljava/lang/String;)V

    .line 91
    invoke-virtual {p2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object p2, v5

    goto/16 :goto_0

    :cond_7
    :goto_2
    return-object p2
.end method

.method private up(Lcom/yanhua/femv2/xml/xml/XMLNode;I)Lcom/yanhua/femv2/xml/xml/XMLNode;
    .locals 1

    const/4 v0, -0x1

    if-eq p2, v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 34
    :cond_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getNumber()I

    move-result v0

    if-ne v0, p2, :cond_1

    return-object p1

    .line 37
    :cond_1
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getParent()Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object p1

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/xml/xml/XMLReader;->up(Lcom/yanhua/femv2/xml/xml/XMLNode;I)Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object p1

    return-object p1

    .line 32
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLReader;->root:Lcom/yanhua/femv2/xml/xml/XMLNode;

    return-object p1
.end method


# virtual methods
.method public clearRoot()V
    .locals 1

    .line 17
    new-instance v0, Lcom/yanhua/femv2/xml/xml/XMLNode;

    invoke-direct {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLReader;->root:Lcom/yanhua/femv2/xml/xml/XMLNode;

    return-void
.end method

.method public final readXML(Ljava/lang/String;)Lcom/yanhua/femv2/xml/xml/XMLNode;
    .locals 2

    .line 20
    iget-object v0, p0, Lcom/yanhua/femv2/xml/xml/XMLReader;->root:Lcom/yanhua/femv2/xml/xml/XMLNode;

    new-instance v1, Lcom/yanhua/femv2/xml/xml/XMLReader$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/xml/xml/XMLReader$1;-><init>(Lcom/yanhua/femv2/xml/xml/XMLReader;)V

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/xml/reader/LineReader;->ReadLine(Ljava/lang/String;Lcom/yanhua/femv2/xml/xml/XMLNode;Lcom/yanhua/femv2/xml/reader/LineReader$ILineReaderProcXml;)Z

    .line 27
    iget-object p1, p0, Lcom/yanhua/femv2/xml/xml/XMLReader;->root:Lcom/yanhua/femv2/xml/xml/XMLNode;

    return-object p1
.end method
