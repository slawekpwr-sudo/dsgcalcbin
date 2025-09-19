.class public Lcom/yanhua/femv2/xml/xml/ParserMenual;
.super Ljava/lang/Object;
.source "ParserMenual.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getTagAttrs(Lorg/xmlpull/v1/XmlPullParser;)Lorg/json/JSONObject;
    .locals 4

    .line 111
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    if-lez v0, :cond_2

    .line 112
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    .line 113
    :goto_0
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 114
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 115
    invoke-static {v2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 117
    :try_start_0
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 119
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parserMenual(Ljava/lang/String;)Lcom/yanhua/femv2/xml/mode/Menual;
    .locals 17

    .line 30
    new-instance v1, Ljava/util/Stack;

    invoke-direct {v1}, Ljava/util/Stack;-><init>()V

    .line 32
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    new-instance v0, Ljava/io/File;

    move-object/from16 v4, p0

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 33
    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    const-string v4, "utf-8"

    .line 34
    invoke-interface {v0, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 35
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    const/4 v9, 0x1

    if-eq v9, v4, :cond_c

    const-string v10, "node"

    const-string v11, "menu"

    const-string v12, "item"

    const/4 v13, -0x1

    const/4 v14, 0x3

    const/4 v15, 0x2

    if-eq v4, v15, :cond_8

    if-eq v4, v14, :cond_0

    goto/16 :goto_4

    .line 70
    :cond_0
    :try_start_2
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v14

    const v2, 0x317b13

    if-eq v14, v2, :cond_3

    const v2, 0x33155f

    if-eq v14, v2, :cond_2

    const v2, 0x33ae02

    if-eq v14, v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v13, 0x2

    goto :goto_1

    :cond_2
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v13, 0x0

    goto :goto_1

    :cond_3
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v13, 0x1

    :cond_4
    :goto_1
    if-eqz v13, :cond_7

    if-eq v13, v9, :cond_6

    if-eq v13, v15, :cond_5

    goto/16 :goto_4

    .line 83
    :cond_5
    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/xml/mode/Menual;

    .line 84
    invoke-virtual {v2, v8}, Lcom/yanhua/femv2/xml/mode/Menual;->setNodeObj(Lorg/json/JSONObject;)V

    .line 85
    invoke-virtual {v1, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_4

    .line 75
    :cond_6
    invoke-virtual {v1}, Ljava/util/Stack;->size()I

    move-result v2

    if-le v2, v9, :cond_a

    .line 76
    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/xml/mode/Menual;

    .line 77
    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/xml/mode/Menual;

    .line 78
    invoke-virtual {v4}, Lcom/yanhua/femv2/xml/mode/Menual;->getItemArrayObj()Lorg/json/JSONArray;

    move-result-object v9

    invoke-virtual {v9, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 79
    invoke-virtual {v1, v4}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_4

    :cond_7
    const/4 v6, 0x1

    goto/16 :goto_4

    .line 42
    :cond_8
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/4 v2, 0x2

    goto :goto_3

    :sswitch_1
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/4 v2, 0x0

    goto :goto_3

    :sswitch_2
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/4 v2, 0x1

    goto :goto_3

    :sswitch_3
    const-string v4, "pub"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/4 v2, 0x5

    goto :goto_3

    :sswitch_4
    const-string v4, "lic"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/4 v2, 0x7

    goto :goto_3

    :sswitch_5
    const-string v4, "hdp"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/16 v2, 0x9

    goto :goto_3

    :sswitch_6
    const-string v4, "ecu"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/4 v2, 0x4

    goto :goto_3

    :sswitch_7
    const-string v4, "dev"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/16 v2, 0x8

    goto :goto_3

    :sswitch_8
    const-string v4, "functionId"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/4 v2, 0x6

    goto :goto_3

    :sswitch_9
    const-string v4, "address"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/4 v2, 0x3

    goto :goto_3

    :cond_9
    :goto_2
    const/4 v2, -0x1

    :goto_3
    packed-switch v2, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    if-eqz v8, :cond_a

    .line 63
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_4

    .line 53
    :pswitch_1
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    goto :goto_4

    .line 45
    :pswitch_2
    new-instance v2, Lcom/yanhua/femv2/xml/mode/Menual;

    invoke-direct {v2}, Lcom/yanhua/femv2/xml/mode/Menual;-><init>()V

    add-int/lit8 v4, v7, 0x1

    int-to-long v9, v7

    .line 46
    invoke-virtual {v2, v9, v10}, Lcom/yanhua/femv2/xml/mode/Menual;->setId(J)V

    .line 47
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 48
    invoke-virtual {v2, v7}, Lcom/yanhua/femv2/xml/mode/Menual;->setItemArrayObj(Lorg/json/JSONArray;)V

    .line 49
    invoke-static {v0}, Lcom/yanhua/femv2/xml/xml/ParserMenual;->getTagAttrs(Lorg/xmlpull/v1/XmlPullParser;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v2, v7}, Lcom/yanhua/femv2/xml/mode/Menual;->setAttrObj(Lorg/json/JSONObject;)V

    .line 50
    invoke-virtual {v1, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    move v7, v4

    :cond_a
    :goto_4
    if-eqz v6, :cond_b

    goto :goto_5

    .line 94
    :cond_b
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    move-result v4

    goto/16 :goto_0

    .line 96
    :cond_c
    :goto_5
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_7

    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    const/4 v3, 0x0

    .line 98
    :goto_6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    if-eqz v3, :cond_d

    .line 101
    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_7

    :catch_2
    move-exception v0

    move-object v2, v0

    .line 103
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 107
    :cond_d
    :goto_7
    invoke-virtual {v1}, Ljava/util/Stack;->size()I

    move-result v0

    if-lez v0, :cond_e

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/yanhua/femv2/xml/mode/Menual;

    move-object/from16 v16, v2

    goto :goto_8

    :cond_e
    const/16 v16, 0x0

    :goto_8
    return-object v16

    :sswitch_data_0
    .sparse-switch
        -0x4468640c -> :sswitch_9
        -0x3be18ed -> :sswitch_8
        0x18415 -> :sswitch_7
        0x18797 -> :sswitch_6
        0x192f4 -> :sswitch_5
        0x1a286 -> :sswitch_4
        0x1b2fd -> :sswitch_3
        0x317b13 -> :sswitch_2
        0x33155f -> :sswitch_1
        0x33ae02 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
