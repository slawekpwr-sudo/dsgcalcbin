.class public Lcom/yanhua/femv2/xml/XmlManager;
.super Ljava/lang/Object;
.source "XmlManager.java"


# static fields
.field private static reader:Lcom/yanhua/femv2/xml/xml/XMLReader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Lcom/yanhua/femv2/xml/xml/XMLReader;

    invoke-direct {v0}, Lcom/yanhua/femv2/xml/xml/XMLReader;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/xml/XmlManager;->reader:Lcom/yanhua/femv2/xml/xml/XMLReader;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearRootNode()V
    .locals 1

    .line 39
    sget-object v0, Lcom/yanhua/femv2/xml/XmlManager;->reader:Lcom/yanhua/femv2/xml/xml/XMLReader;

    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLReader;->clearRoot()V

    return-void
.end method

.method private static parse(Lcom/yanhua/femv2/xml/xml/XMLNode;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLModeTemp;",
            ">;)V"
        }
    .end annotation

    .line 150
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getNumber()I

    move-result v0

    .line 151
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getN()Z

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 153
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object p0

    .line 154
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 155
    invoke-static {v0, p1}, Lcom/yanhua/femv2/xml/XmlManager;->parse0(Lcom/yanhua/femv2/xml/xml/XMLNode;Ljava/util/List;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static parse0(Lcom/yanhua/femv2/xml/xml/XMLNode;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLModeTemp;",
            ">;)V"
        }
    .end annotation

    .line 88
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getNumber()I

    move-result v0

    .line 89
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    if-nez v0, :cond_0

    .line 91
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object p0

    .line 92
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 93
    invoke-static {v0, p1}, Lcom/yanhua/femv2/xml/XmlManager;->parse1(Lcom/yanhua/femv2/xml/xml/XMLNode;Ljava/util/List;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static parse1(Lcom/yanhua/femv2/xml/xml/XMLNode;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLModeTemp;",
            ">;)V"
        }
    .end annotation

    .line 99
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 101
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object p0

    .line 102
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 103
    new-instance v1, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;

    invoke-direct {v1}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;-><init>()V

    .line 104
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getParent()Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v2

    .line 105
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 106
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_0

    .line 107
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v3

    .line 108
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setMuen1(Ljava/lang/String;)V

    .line 109
    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setMuen2(Ljava/lang/String;)V

    .line 110
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setMuens(Ljava/util/List;)V

    goto :goto_1

    .line 112
    :cond_0
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setMuen1(Ljava/lang/String;)V

    .line 113
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 114
    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setN(Ljava/lang/String;)V

    .line 116
    :goto_1
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static parse2(Lcom/yanhua/femv2/xml/xml/XMLNode;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLModeTemp;",
            ">;)V"
        }
    .end annotation

    .line 122
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getNumber()I

    move-result v0

    .line 123
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 125
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object p0

    .line 126
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 127
    new-instance v1, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;

    invoke-direct {v1}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;-><init>()V

    .line 128
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getParent()Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getParent()Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setMuen1(Ljava/lang/String;)V

    .line 129
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 130
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 131
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getParent()Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setMuen2(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setMuen3(Ljava/lang/String;)V

    .line 133
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setMuens(Ljava/util/List;)V

    goto :goto_1

    :cond_0
    const-string v0, ""

    .line 135
    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setMuen2(Ljava/lang/String;)V

    .line 137
    :goto_1
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 140
    :cond_1
    new-instance v0, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;

    invoke-direct {v0}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;-><init>()V

    .line 141
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getParent()Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 142
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setMuen1(Ljava/lang/String;)V

    .line 143
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object p0

    .line 144
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/xml/xml/XMLModeTemp;->setN(Ljava/lang/String;)V

    .line 145
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method private static parseCarXml(Lcom/yanhua/femv2/xml/xml/XMLNode;Lcom/yanhua/femv2/xml/xml/XmlCarMode;)V
    .locals 10

    if-nez p0, :cond_0

    return-void

    .line 52
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getAttr()Ljava/lang/String;

    move-result-object v1

    .line 54
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getN()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 56
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object v2

    const/4 v3, 0x0

    .line 57
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 58
    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v2

    .line 59
    invoke-virtual {p1, v2}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->setN(Ljava/lang/String;)V

    const-string v4, ","

    .line 61
    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    new-array v5, v4, [Ljava/lang/String;

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_1

    .line 65
    aget-object v7, v2, v3

    mul-int/lit8 v8, v6, 0x5

    add-int/lit8 v9, v8, 0x4

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 67
    :cond_1
    aget-object v2, v5, v3

    invoke-static {v2}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    const/4 v3, 0x1

    .line 68
    aget-object v3, v5, v3

    invoke-static {v3}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v3

    const/4 v6, 0x2

    .line 69
    aget-object v6, v5, v6

    invoke-static {v6}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v6

    const/4 v7, 0x3

    .line 70
    aget-object v5, v5, v7

    invoke-static {v5}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v5

    .line 71
    invoke-virtual {p1, v6}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->setSerIndex([B)V

    .line 72
    invoke-virtual {p1, v5}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->setChipIndex([B)V

    .line 73
    invoke-static {v4}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v4

    .line 74
    invoke-virtual {v4, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    move-result-object v2

    invoke-virtual {v2, v3}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 75
    invoke-virtual {v4}, Lbuffer/IoBuffer;->array()[B

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->setMemorySize([B)V

    .line 77
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    .line 78
    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->setAttr(Ljava/lang/String;)V

    .line 80
    :cond_3
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 81
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object p0

    .line 82
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 83
    invoke-static {v0, p1}, Lcom/yanhua/femv2/xml/XmlManager;->parseCarXml(Lcom/yanhua/femv2/xml/xml/XMLNode;Lcom/yanhua/femv2/xml/xml/XmlCarMode;)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method public static parserXml(Ljava/io/File;)Lcom/yanhua/femv2/xml/mode/PinConfig;
    .locals 1

    if-eqz p0, :cond_0

    .line 224
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 226
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 227
    invoke-static {v0}, Lcom/yanhua/femv2/xml/XmlManager;->parserXml(Ljava/io/InputStream;)Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 229
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parserXml(Ljava/io/InputStream;)Lcom/yanhua/femv2/xml/mode/PinConfig;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 244
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    const-string v1, "utf-8"

    .line 246
    invoke-interface {v0, p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 248
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    :goto_0
    const/4 v4, 0x1

    if-eq p0, v4, :cond_e

    const/4 v4, 0x2

    const-string v5, "HelpPath"

    const-string v6, "Pin"

    if-eq p0, v4, :cond_2

    const/4 v4, 0x3

    if-eq p0, v4, :cond_0

    goto/16 :goto_1

    .line 297
    :cond_0
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 299
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/xml/mode/PinConfig;->addPins(Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;)V

    .line 301
    :cond_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 303
    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/xml/mode/PinConfig;->setHelpPath(Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;)V

    goto/16 :goto_1

    .line 253
    :cond_2
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v4, "PinConfig"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v4, 0x0

    if-eqz p0, :cond_3

    .line 255
    new-instance p0, Lcom/yanhua/femv2/xml/mode/PinConfig;

    invoke-direct {p0}, Lcom/yanhua/femv2/xml/mode/PinConfig;-><init>()V

    .line 256
    invoke-interface {v0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v1

    .line 257
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->setName(Ljava/lang/String;)V

    move-object v1, p0

    goto/16 :goto_1

    .line 258
    :cond_3
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v7, "Voltage"

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 260
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object p0

    .line 261
    invoke-virtual {v1, p0}, Lcom/yanhua/femv2/xml/mode/PinConfig;->setVoltage(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 262
    :cond_4
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v7, "PinTotal"

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 264
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object p0

    .line 265
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/yanhua/femv2/xml/mode/PinConfig;->setPinTotal(I)V

    goto/16 :goto_1

    .line 266
    :cond_5
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 268
    new-instance p0, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;

    invoke-direct {p0}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;-><init>()V

    .line 269
    invoke-interface {v0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 270
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->setPinNum(Ljava/lang/String;)V

    move-object v2, p0

    goto/16 :goto_1

    .line 271
    :cond_6
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v6, "Name"

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 273
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result p0

    if-lez p0, :cond_7

    .line 275
    invoke-interface {v0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p0

    .line 276
    invoke-virtual {v2, p0}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->setMark(Ljava/lang/String;)V

    .line 278
    :cond_7
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object p0

    .line 279
    invoke-virtual {v2, p0}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->setPinName(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 280
    :cond_8
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v4, "Clase"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 282
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object p0

    .line 283
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v2, p0}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->setPinClase(I)V

    goto :goto_1

    .line 284
    :cond_9
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v4, "StatusOffset"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 285
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object p0

    .line 286
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v2, p0}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->setPinStatusOffset(I)V

    goto :goto_1

    .line 287
    :cond_a
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 288
    new-instance p0, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;

    invoke-direct {p0}, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;-><init>()V

    move-object v3, p0

    goto :goto_1

    .line 289
    :cond_b
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v4, "OBP_Path"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 290
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;->setObpPath(Ljava/lang/String;)V

    goto :goto_1

    .line 291
    :cond_c
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v4, "ICP_Path"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 292
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Lcom/yanhua/femv2/xml/mode/PinConfig$HelpPath;->setIcpPath(Ljava/lang/String;)V

    .line 307
    :cond_d
    :goto_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p0

    goto/16 :goto_0

    :cond_e
    return-object v1
.end method

.method private static printNodes(Lcom/yanhua/femv2/xml/xml/XMLNode;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 164
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 165
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 166
    invoke-virtual {p0}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object p0

    .line 167
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 168
    invoke-static {v0}, Lcom/yanhua/femv2/xml/XmlManager;->printNodes(Lcom/yanhua/femv2/xml/xml/XMLNode;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static readCarXml(Ljava/lang/String;)Lcom/yanhua/femv2/xml/xml/XmlCarMode;
    .locals 1

    .line 42
    sget-object v0, Lcom/yanhua/femv2/xml/XmlManager;->reader:Lcom/yanhua/femv2/xml/xml/XMLReader;

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/xml/xml/XMLReader;->readXML(Ljava/lang/String;)Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object p0

    .line 43
    new-instance v0, Lcom/yanhua/femv2/xml/xml/XmlCarMode;

    invoke-direct {v0}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;-><init>()V

    .line 44
    invoke-static {p0, v0}, Lcom/yanhua/femv2/xml/XmlManager;->parseCarXml(Lcom/yanhua/femv2/xml/xml/XMLNode;Lcom/yanhua/femv2/xml/xml/XmlCarMode;)V

    return-object v0
.end method

.method public static readHelpTxt(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/TipMode;",
            ">;)V"
        }
    .end annotation

    .line 197
    new-instance v0, Lcom/yanhua/femv2/xml/XmlManager$2;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/xml/XmlManager$2;-><init>(Ljava/util/List;)V

    invoke-static {p0, v0}, Lcom/yanhua/femv2/xml/ecu/ECUReader;->ReadTxt(Ljava/lang/String;Lcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;)V

    return-void
.end method

.method public static readTxt(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/TipMode;",
            ">;)V"
        }
    .end annotation

    .line 173
    new-instance v0, Lcom/yanhua/femv2/xml/XmlManager$1;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/xml/XmlManager$1;-><init>(Ljava/util/Map;)V

    invoke-static {p0, v0}, Lcom/yanhua/femv2/xml/ecu/ECUReader;->ReadTxt(Ljava/lang/String;Lcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;)V

    return-void
.end method

.method public static readXML(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLModeTemp;",
            ">;)V"
        }
    .end annotation

    .line 34
    sget-object v0, Lcom/yanhua/femv2/xml/XmlManager;->reader:Lcom/yanhua/femv2/xml/xml/XMLReader;

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/xml/xml/XMLReader;->readXML(Ljava/lang/String;)Lcom/yanhua/femv2/xml/xml/XMLNode;

    move-result-object p0

    .line 35
    invoke-static {p0, p1}, Lcom/yanhua/femv2/xml/XmlManager;->parse(Lcom/yanhua/femv2/xml/xml/XMLNode;Ljava/util/List;)V

    return-void
.end method
