.class public Lcom/yanhua/rong_yun_server/RongYunServerHttp;
.super Lcom/yanhua/rong_yun_server/RongYunServer;
.source "RongYunServerHttp.java"


# direct methods
.method private constructor <init>(Lcom/yanhua/rong_yun_server/RSHttpConnectParam;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Lcom/yanhua/rong_yun_server/RongYunServer;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->connectParams:Lcom/yanhua/rong_yun_server/RSConnectParams;

    .line 40
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->connectParams:Lcom/yanhua/rong_yun_server/RSConnectParams;

    invoke-virtual {p1}, Lcom/yanhua/rong_yun_server/RSConnectParams;->checkArgs()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/rong_yun_server/RongYunServerHttp;Lorg/json/JSONObject;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->isStatusOK(Lorg/json/JSONObject;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/yanhua/rong_yun_server/RongYunServerHttp;Lorg/json/JSONObject;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getContent(Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private friendProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 603
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userId"

    .line 604
    invoke-virtual {v0, v1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "technicianId"

    .line 605
    invoke-virtual {v0, p2, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p4}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private getAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 500
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->connectParams:Lcom/yanhua/rong_yun_server/RSConnectParams;

    invoke-virtual {v0}, Lcom/yanhua/rong_yun_server/RSConnectParams;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "lang"

    invoke-virtual {p2, v1, v0}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    new-instance v1, Lcom/yanhua/rong_yun_server/RongYunServerHttp$1;

    invoke-direct {v1, p0, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp$1;-><init>(Lcom/yanhua/rong_yun_server/RongYunServerHttp;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    invoke-virtual {v0, p1, p2, v1}, Lcom/yanhua/http/HttpServerReq;->getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method private getCaptcha(Ljava/lang/String;Ljava/lang/String;IILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 620
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userName"

    .line 621
    invoke-virtual {v0, v1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "encrypt"

    .line 622
    invoke-virtual {v0, p2, p4}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;I)V

    const-string p2, "type"

    .line 623
    invoke-virtual {v0, p2, p3}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;I)V

    .line 624
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private getContent(Lorg/json/JSONObject;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "content"

    .line 646
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 647
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string v0, "message"

    .line 648
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 649
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private getGroupInfoOrMembers(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 428
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "groupId"

    .line 429
    invoke-virtual {v0, v1, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "userId"

    .line 430
    invoke-virtual {v0, p3, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p4}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private getManagerList(Ljava/lang/String;ZLcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 411
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    .line 412
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-string v1, "includeAdmin"

    invoke-virtual {v0, v1, p2}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 413
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private groupMemberOperate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 435
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "operId"

    .line 436
    invoke-virtual {v0, v1, p4}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p4, "groupId"

    .line 437
    invoke-virtual {v0, p4, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "userId"

    .line 438
    invoke-virtual {v0, p3, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public static init(Lcom/yanhua/rong_yun_server/RSConnectParams;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    new-instance v0, Lcom/yanhua/rong_yun_server/RongYunServerHttp;

    check-cast p0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;

    invoke-direct {v0, p0}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;-><init>(Lcom/yanhua/rong_yun_server/RSHttpConnectParam;)V

    sput-object v0, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->instance:Lcom/yanhua/rong_yun_server/RongYunServer;

    return-void
.end method

.method private isStatusOK(Lorg/json/JSONObject;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "status"

    .line 634
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ok"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 635
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "success"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private makeReqUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 659
    iget-object v1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->connectParams:Lcom/yanhua/rong_yun_server/RSConnectParams;

    check-cast v1, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;

    invoke-virtual {v1}, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->getRootPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "%s%s"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private makeReqUrltmp(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const-string p1, "http://www.iccdp.com:20080/technician/ajax/user/authAccess"

    return-object p1
.end method

.method private postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 523
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->connectParams:Lcom/yanhua/rong_yun_server/RSConnectParams;

    invoke-virtual {v0}, Lcom/yanhua/rong_yun_server/RSConnectParams;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "lang"

    invoke-virtual {p2, v1, v0}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    new-instance v1, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;

    invoke-direct {v1, p0, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;-><init>(Lcom/yanhua/rong_yun_server/RongYunServerHttp;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    invoke-virtual {v0, p1, p2, v1}, Lcom/yanhua/http/HttpServerReq;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method private postSynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;)Ljava/lang/Object;
    .locals 2

    .line 575
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->connectParams:Lcom/yanhua/rong_yun_server/RSConnectParams;

    invoke-virtual {v0}, Lcom/yanhua/rong_yun_server/RSConnectParams;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "lang"

    invoke-virtual {p2, v1, v0}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 577
    :try_start_0
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 578
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v1

    .line 579
    invoke-virtual {p2, v0}, Lcom/loopj/android/http/RequestParams;->getEntity(Lcom/loopj/android/http/ResponseHandlerInterface;)Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object p2

    check-cast p2, Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;

    .line 578
    invoke-virtual {v1, p1, p2}, Lcom/yanhua/http/HttpServerReq;->postReqSynStr(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz p1, :cond_0

    .line 582
    :try_start_1
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 583
    invoke-direct {p0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->isStatusOK(Lorg/json/JSONObject;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 584
    invoke-direct {p0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getContent(Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_0
    move-exception p1

    .line 586
    :try_start_2
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 590
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v0
.end method

.method private reqOnlyWithUserId(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 481
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userId"

    .line 482
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    invoke-direct {p0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private reqOnlyWithUserIdSyn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 487
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userId"

    .line 488
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    invoke-direct {p0, p2, v0}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postSynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private reqUpdateS_B(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;",
            ")V"
        }
    .end annotation

    .line 448
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    .line 449
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 450
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, ";"

    if-eqz v2, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 451
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 452
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 454
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x0

    .line 455
    invoke-virtual {p3, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p3, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    const-string v1, "userId"

    .line 456
    invoke-virtual {v0, v1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "/ajax/user/save-serves.get"

    .line 457
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "serves"

    .line 458
    invoke-virtual {v0, p2, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const-string p2, "brands"

    .line 460
    invoke-virtual {v0, p2, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    :goto_1
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p4}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private reqWithNoneArgs(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    .line 470
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    .line 471
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private strArr2string([Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    if-eqz p1, :cond_2

    .line 417
    array-length v0, p1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 419
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 420
    array-length v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const-string v5, ";"

    if-ge v4, v2, :cond_1

    aget-object v6, p1, v4

    .line 421
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 422
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 424
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public acceptFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/friend/accep-friend.get"

    .line 218
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->friendProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public addFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/friend/add-friend.get"

    .line 208
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->friendProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public addGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 6

    const-string v1, "/ajax/group/join-member.get"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 252
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->groupMemberOperate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public banGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 6

    const-string v1, "/ajax/group/ban-member.get"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 262
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->groupMemberOperate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public confineGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 6

    const-string v1, "/ajax/group/confine-member.get"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 272
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->groupMemberOperate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public createGroup(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 233
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userId"

    .line 234
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "groupName"

    .line 235
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "groupIcon"

    .line 236
    invoke-virtual {v0, p1, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    invoke-direct {p0, p4}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->strArr2string([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "memberIds"

    invoke-virtual {v0, p2, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/group/create.get"

    .line 238
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public delFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/friend/delete-friend.get"

    .line 213
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->friendProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public deleteGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 6

    const-string v1, "/ajax/group/remove-member.get"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 257
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->groupMemberOperate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public downloadFile(ILjava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 370
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "type"

    .line 371
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;I)V

    const-string p1, "fn"

    .line 372
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/file/ccdp/file.get"

    .line 373
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "1"

    .line 53
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getAvatarUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getAvatarUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 57
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->connectParams:Lcom/yanhua/rong_yun_server/RSConnectParams;

    check-cast v0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;

    invoke-virtual {v0}, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->getRootPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p1, v1, v0

    const/4 p1, 0x2

    aput-object p2, v1, p1

    const-string p1, "%s/file/ccdp/file.get?fn=%s&type=%s"

    .line 58
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getBrandList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/res/query-brands.get"

    .line 392
    invoke-direct {p0, v0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqWithNoneArgs(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getForgetCaptcha(Ljava/lang/String;IILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 6

    const-string v1, "/ajax/user/get-captcha-forget.get"

    move-object v0, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    .line 156
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getCaptcha(Ljava/lang/String;Ljava/lang/String;IILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getFriendCheckList(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/friend/new-friend.get"

    .line 228
    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqOnlyWithUserId(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getFriendList(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/friend/list-friend.get"

    .line 191
    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqOnlyWithUserId(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getFriendListSyn(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    const-string v0, "/ajax/friend/list-friend.get"

    .line 196
    invoke-direct {p0, p1, v0}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqOnlyWithUserIdSyn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupInfo(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/group/view-group.get"

    .line 323
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getGroupInfoOrMembers(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getGroupInfoSyn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 328
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "groupId"

    .line 329
    invoke-virtual {v0, v1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "userId"

    .line 330
    invoke-virtual {v0, p2, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/group/view-group.get"

    .line 331
    invoke-direct {p0, p1, v0}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postSynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupList(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/group/list-group.get"

    .line 311
    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqOnlyWithUserId(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getGroupListSyn(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 316
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userId"

    .line 317
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/group/list-group.get"

    .line 318
    invoke-direct {p0, p1, v0}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postSynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupMembers(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/group/list-group-member.get"

    .line 336
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getGroupInfoOrMembers(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getLoginCaptcha(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 98
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userName"

    .line 99
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/user/get-captcha.get"

    .line 100
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getRegCaptcha(Ljava/lang/String;IILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 6

    const-string v1, "/ajax/user/get-captcha-register.get"

    move-object v0, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    .line 130
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getCaptcha(Ljava/lang/String;Ljava/lang/String;IILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getRegNetCaptchaIcon(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 378
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userName"

    .line 379
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/file/ccdp/dynamic-icon.post"

    .line 380
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getRongYunToken(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/user/get-rong-token.get"

    .line 78
    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqOnlyWithUserId(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getRongYunTokenSyn(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    const-string v0, "/ajax/user/get-rong-token.get"

    .line 83
    invoke-direct {p0, p1, v0}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqOnlyWithUserIdSyn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getRootUrl()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->connectParams:Lcom/yanhua/rong_yun_server/RSConnectParams;

    check-cast v0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;

    invoke-virtual {v0}, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->getRootPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSalesmenList(ZLcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/chat/list-sales.get"

    .line 341
    invoke-direct {p0, v0, p1, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getManagerList(Ljava/lang/String;ZLcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getServiceList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/res/query-services.get"

    .line 387
    invoke-direct {p0, v0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqWithNoneArgs(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getTechniciansList(ZLcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/chat/list-tech.get"

    .line 346
    invoke-direct {p0, v0, p1, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getManagerList(Ljava/lang/String;ZLcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getUserOpenid(ILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 402
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    .line 403
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "userId"

    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/user/authAccess"

    .line 404
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrltmp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getUserPersonalInfo(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/user/personal.get"

    .line 88
    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqOnlyWithUserId(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getUserPersonalInfoSyn(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    const-string v0, "/ajax/user/personal.get"

    .line 93
    invoke-direct {p0, p1, v0}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqOnlyWithUserIdSyn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getUserTechInfo(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/user/personal-setup.get"

    .line 115
    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqOnlyWithUserId(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public getZoneList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/res/zone.get"

    .line 397
    invoke-direct {p0, v0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqWithNoneArgs(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public groupMemberManager(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const/16 v0, 0xa

    if-eq p1, v0, :cond_5

    const/16 v0, 0xb

    if-eq p1, v0, :cond_4

    const/16 v0, 0x14

    if-eq p1, v0, :cond_3

    const/16 v0, 0x15

    if-eq p1, v0, :cond_2

    const/16 v0, 0x1e

    if-eq p1, v0, :cond_1

    const/16 v0, 0x1f

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 299
    :cond_0
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->liftBanGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 296
    :cond_1
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->confineGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 293
    :cond_2
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->liftBanGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 290
    :cond_3
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->banGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 287
    :cond_4
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->deleteGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 284
    :cond_5
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->addGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    :goto_0
    return-void
.end method

.method public liftBanGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 6

    const-string v1, "/ajax/group/liftban-member.get"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 267
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->groupMemberOperate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public liftConfineGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 6

    const-string v1, "/ajax/group/liftconfine-member.get"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 277
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->groupMemberOperate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public modifyBrands(Ljava/lang/String;Ljava/util/List;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;",
            ")V"
        }
    .end annotation

    const-string v0, "/ajax/user/save-brands.get"

    .line 120
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqUpdateS_B(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public modifyGetCaptchaDev(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 162
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userId"

    .line 163
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "password"

    .line 164
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "deviceName"

    .line 165
    invoke-virtual {v0, p1, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "deviceId"

    .line 166
    invoke-virtual {v0, p1, p4}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/user/save-verify-device.get"

    .line 167
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public modifyServices(Ljava/lang/String;Ljava/util/List;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;",
            ")V"
        }
    .end annotation

    const-string v0, "/ajax/user/save-serves.get"

    .line 125
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->reqUpdateS_B(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public rejectFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 1

    const-string v0, "/ajax/friend/reject-friend.get"

    .line 223
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->friendProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public resetLoginPassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 172
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userName"

    .line 173
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "password"

    .line 174
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "captcha"

    .line 175
    invoke-virtual {v0, p1, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/user/reset-password.get"

    .line 176
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p4}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public searchGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 243
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "fuzzy"

    .line 244
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "groupId"

    .line 245
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "userId"

    .line 246
    invoke-virtual {v0, p1, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/group/search-groupmember.get"

    .line 247
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p4}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public searchUser(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 201
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "fuzzy"

    .line 202
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/user/search-technician.get"

    .line 203
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public searchUserDetailInfo(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 181
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userId"

    .line 182
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "technicianId"

    .line 183
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/user/technician.get"

    .line 184
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public setGroupOwner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 6

    const-string v1, "/ajax/group/set-owner.get"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 306
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->groupMemberOperate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public updateUserInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 105
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "userId"

    .line 106
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "key"

    .line 107
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "val"

    .line 108
    invoke-virtual {v0, p1, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "ext"

    .line 109
    invoke-virtual {v0, p1, p4}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/user/modify.get"

    .line 110
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p5}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public uploadAvatar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 3

    .line 353
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    .line 354
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p3, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "imgName"

    invoke-virtual {v0, v2, v1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "id"

    .line 355
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "type"

    .line 356
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    const-string p1, "file"

    .line 358
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "/file/ccdp/upload-icon.post"

    .line 365
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p4}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void

    :catch_0
    move-exception p1

    .line 360
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    if-eqz p4, :cond_0

    .line 362
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p4, p1}, Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;->onError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public userLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 69
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "loginType"

    .line 70
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "userName"

    .line 71
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "password"

    .line 72
    invoke-virtual {v0, p1, p3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/user/login.get"

    .line 73
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p4}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public userRegister(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 2

    .line 138
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "zone"

    .line 139
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "userName"

    .line 140
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "password"

    .line 141
    invoke-virtual {v0, p1, p3}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "captcha"

    .line 142
    invoke-virtual {v0, p1, p4}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "nickName"

    .line 143
    invoke-virtual {v0, p1, p5}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "email"

    .line 144
    invoke-virtual {v0, p1, p6}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "company"

    .line 145
    invoke-virtual {v0, p1, p7}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "address"

    .line 146
    invoke-virtual {v0, p1, p8}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "authType"

    .line 147
    invoke-virtual {v0, p1, p9}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;I)V

    const-string p1, "deviceId"

    .line 148
    invoke-virtual {v0, p1, p10}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "deviceName"

    .line 149
    invoke-virtual {v0, p1, p11}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "deviceIMEI"

    .line 150
    invoke-virtual {v0, p1, p12}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "/ajax/user/register.get"

    .line 151
    invoke-direct {p0, p1}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->makeReqUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, p13}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method
