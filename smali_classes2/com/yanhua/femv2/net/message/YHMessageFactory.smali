.class public Lcom/yanhua/femv2/net/message/YHMessageFactory;
.super Ljava/lang/Object;
.source "YHMessageFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static TranslateFilePath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 733
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4002b

    .line 734
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 735
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 736
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 737
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static acceptAssist(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 277
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40012

    .line 278
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 279
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static acceptAssist(ILjava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 292
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40012

    .line 293
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 294
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 295
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static acceptFriend(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 526
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4001f

    .line 527
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 528
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static activeInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40005

    .line 111
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 112
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 113
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 115
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 116
    invoke-virtual {v0, p4}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 117
    invoke-virtual {v0, p5}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static addFriend(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 514
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4001e

    .line 515
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 516
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static addMember2group(II)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 612
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40053

    .line 613
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 614
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "groupId"

    .line 616
    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "userId"

    .line 617
    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 618
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 620
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static addReportGroup(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 681
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40026

    .line 682
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 683
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 684
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 685
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 686
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static assistRecordForMe(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 380
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40017

    .line 381
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 382
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static assistRecordFromMe(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 366
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40016

    .line 367
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 368
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static bindDevWithUser(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 938
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40050

    .line 939
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 941
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 943
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static brandList()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 140
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40008

    .line 141
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static contactRelation(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 499
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4001d

    .line 500
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 501
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 502
    invoke-static {v0}, Lcom/yanhua/femv2/net/message/YHMessageParser;->parser(Lcom/yanhua/femv2/net/message/YHMessage;)Lbuffer/IoBuffer;

    move-result-object p0

    invoke-virtual {p0}, Lbuffer/IoBuffer;->array()[B

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    return-object v0
.end method

.method public static contactRelation(Ljava/util/ArrayList;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/yanhua/femv2/net/message/YHMessage;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 484
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 485
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 486
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 489
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHMessageFactory;->contactRelation(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object p0

    return-object p0
.end method

.method public static deleteAssistRecordForMe()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 703
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40028

    .line 704
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static deleteAssistRecordFromMe()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 712
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40029

    .line 713
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static deleteFriend(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 540
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40020

    .line 541
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 542
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static evaluate(II)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 419
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40019

    .line 420
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 421
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 424
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static feedbackTranslationMessage(IISILjava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 1

    .line 857
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    .line 858
    iput p0, v0, Lcom/yanhua/femv2/net/message/YHMessage;->srcId:I

    .line 859
    iput p1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->dstId:I

    .line 860
    iput-short p2, v0, Lcom/yanhua/femv2/net/message/YHMessage;->flag:S

    const p0, 0xa4004a

    .line 861
    iput p0, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 863
    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string p1, "cmd"

    .line 864
    invoke-virtual {p0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "message"

    .line 865
    invoke-virtual {p0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 p1, 0x0

    .line 866
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put(B)V

    .line 867
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 869
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static filterList(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 445
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4001b

    .line 446
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 447
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static finishAssist(II)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 307
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40013

    .line 308
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 309
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 310
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static friendList()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 458
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4001c

    .line 459
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static friendList(II)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 465
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4001c

    .line 466
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 468
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 469
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 471
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static getBindDeviceList(ILjava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 949
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40051

    .line 950
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 952
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 953
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 955
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static getGroupLimitInfoList(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 0

    .line 990
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHMessageFactory;->getGroupLimitInfoList(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object p0

    return-object p0
.end method

.method public static getGroupLimitInfoList(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 5

    .line 1007
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40058

    .line 1008
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 1010
    :try_start_0
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v2, "{\"groupId\":\"%s\"}"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1012
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static getGroupLimitInfoListConfined(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 0

    .line 998
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHMessageFactory;->getGroupLimitInfoListConfined(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object p0

    return-object p0
.end method

.method public static getGroupLimitInfoListConfined(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 5

    .line 1022
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4005b

    .line 1023
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 1025
    :try_start_0
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v2, "{\"groupId\":\"%s\"}"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1027
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static getGroupMemberList(IILjava/util/List;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/yanhua/femv2/net/message/YHMessage;"
        }
    .end annotation

    .line 1056
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4005e

    .line 1057
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 1058
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "groupId"

    .line 1060
    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "pageNum"

    .line 1061
    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1062
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    if-eqz p2, :cond_0

    .line 1064
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 1065
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p0, p2}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    const-string p1, "users"

    .line 1068
    invoke-virtual {v1, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1069
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 1071
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-object v0
.end method

.method public static getHistoryDiagnosis(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 773
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4003c

    .line 774
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 775
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getHistoryDiagnosisCount(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 800
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4003e

    .line 801
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 802
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getHistoryDiagnosisDetail(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 786
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4003d

    .line 787
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 788
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static getManagerList(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 3

    .line 627
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    .line 628
    iput p0, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 629
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "includeAdmin"

    const/4 v2, 0x1

    .line 631
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 632
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 634
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static getRegisterCode(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 902
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4004e

    .line 903
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 905
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 907
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static getUserNickNameInfo(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 972
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/message/YHMessageFactory;->getUserNickNameInfo(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object p0

    return-object p0
.end method

.method public static getUserNickNameInfo(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 5

    .line 975
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40054

    .line 976
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 978
    :try_start_0
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v2, "{\"userId\":\"%s\"}"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 980
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static groupInfo(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 574
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40023

    .line 575
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 576
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static groupList()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 550
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40021

    .line 551
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static groupUserEvent(IIIILjava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 1033
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    .line 1034
    iput p0, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 1035
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "groupId"

    .line 1037
    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "userId"

    .line 1038
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "minute"

    .line 1039
    invoke-virtual {p0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "reason"

    .line 1040
    invoke-virtual {p0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1041
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1043
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static heartbeat()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40004

    .line 22
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static inviteContact(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 828
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4004b

    .line 829
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 830
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static judgeActiveInfo(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40006

    .line 129
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 130
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static login(Ljava/lang/String;Ljava/lang/String;I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40001

    .line 36
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 37
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 38
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 39
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static loginWithToken(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "netty:loginWithToken"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 51
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40001

    .line 52
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    const/4 v1, 0x2

    .line 53
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 54
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static logout()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 64
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40003

    .line 65
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static modifyUserInfo(ILjava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 190
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4000c

    .line 191
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 192
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 193
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 195
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public static modifyUserInfo(I[BLjava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 178
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4000c

    .line 179
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 180
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 181
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put([B)V

    .line 182
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 183
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public static newGroup(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 561
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40022

    .line 562
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 563
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static pushDeviceId(II)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 322
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40014

    .line 323
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 324
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 325
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static pushHistoryDiagnosis(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 759
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4003b

    .line 760
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 761
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static pushSRCVersionCompareResult(II)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 749
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4002c

    .line 750
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 751
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 752
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static querReason()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 432
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4001a

    .line 433
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static queryReportReason()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 694
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40027

    .line 695
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static quitOrDeleteGroup(II)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 588
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40024

    .line 589
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 590
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 591
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static register(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 914
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const/high16 v1, 0xa40000

    .line 915
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 917
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 919
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static remoteControl(IIILjava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 337
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40015

    .line 338
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 339
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 340
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 341
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 342
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 343
    invoke-virtual {v0, p4}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static remoteControl(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 348
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40015

    .line 349
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 350
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 351
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 352
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 353
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 354
    invoke-virtual {v0, p4}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 355
    invoke-virtual {v0, p5}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static reqAssistLog(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 814
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4003f

    .line 815
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 816
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static requestAssist(ILjava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 263
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40011

    .line 264
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 265
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 266
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static resetPassword(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 926
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4004f

    .line 927
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 929
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 931
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static rongCloudToken()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 90
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40010

    .line 91
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static selectFriendRelation()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 719
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4002a

    .line 720
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static serveList()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 149
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40009

    .line 150
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static setAssistor(II)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 882
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4004c

    .line 883
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 885
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 886
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 888
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static setMainBind(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 962
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40052

    .line 963
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 965
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 967
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static translationMessage(IISILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 1

    .line 835
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    .line 836
    iput p0, v0, Lcom/yanhua/femv2/net/message/YHMessage;->srcId:I

    .line 837
    iput p1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->dstId:I

    .line 838
    iput-short p2, v0, Lcom/yanhua/femv2/net/message/YHMessage;->flag:S

    const p0, 0xa4004a

    .line 839
    iput p0, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    const/4 p0, 0x0

    .line 841
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(B)V

    .line 842
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string p1, "cmd"

    .line 843
    invoke-virtual {p0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "ip"

    .line 844
    invoke-virtual {p0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "resourceVersion"

    .line 845
    invoke-virtual {p0, p1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "icon"

    .line 846
    invoke-virtual {p0, p1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "nickName"

    .line 847
    invoke-virtual {p0, p1, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "token"

    .line 848
    invoke-virtual {p0, p1, p8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 849
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 851
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static updateAssistReport(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 399
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40018

    .line 400
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 401
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 404
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 405
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 406
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 407
    invoke-virtual {v0, p4}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static updateGroup(IILjava/lang/String;I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 603
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40025

    .line 604
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 605
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 606
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 607
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 608
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static updateGroup(II[BLjava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 662
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40025

    .line 663
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 664
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 665
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 666
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->put([B)V

    .line 667
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static userAuthentication(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 245
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4000f

    .line 246
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 247
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 248
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 249
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 251
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method

.method public static userDetail(I)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 161
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4000a

    .line 162
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 163
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static userInfo()Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2

    .line 208
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4000d

    .line 209
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    return-object v0
.end method

.method public static userList(IILjava/lang/String;S)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 223
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa4000e

    .line 224
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 225
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 226
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    .line 227
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    .line 228
    invoke-virtual {v0, p3}, Lcom/yanhua/femv2/net/message/YHMessage;->putInt(I)V

    return-object v0
.end method

.method public static verificationCode(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    invoke-static {}, Lcom/yanhua/femv2/net/message/YHMessage;->rawMessage()Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object v0

    const v1, 0xa40002

    .line 78
    iput v1, v0, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    .line 79
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/net/message/YHMessage;->put(Ljava/lang/String;)V

    return-object v0
.end method
