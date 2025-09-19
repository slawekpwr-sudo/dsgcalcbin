.class public Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;
.super Ljava/lang/Object;
.source "RongDirectCtrl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;
    }
.end annotation


# static fields
.field private static final APP_KEY_DBG:Ljava/lang/String; = "lmxuhwagxy2ed"

.field private static final APP_KEY_REL:Ljava/lang/String; = "z3v5yqkbvhj70"

.field private static final BASE_URL:Ljava/lang/String; = "http://api.cn.ronghub.com"

.field private static final GROUP_CREATE_URL:Ljava/lang/String; = "/group/create.json"

.field private static final GROUP_DISMISS_URL:Ljava/lang/String; = "/group/dismiss.json"

.field private static final GROUP_GET_MEMBERS_URL:Ljava/lang/String; = "/group/user/query.json"

.field private static final GROUP_JOIN_URL:Ljava/lang/String; = "/group/join.json"

.field private static final GROUP_QUIT_URL:Ljava/lang/String; = "/group/quit.json"

.field private static final SECRET_DBG:Ljava/lang/String; = "ZJ11vnYQCah8"

.field private static final SECRET_REL:Ljava/lang/String; = "Wb20t3y7YUw"

.field private static final USREINFORMATION_GET_URL:Ljava/lang/String; = "/user/info.json"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createGroup(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;",
            ")V"
        }
    .end annotation

    .line 84
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    if-eqz p2, :cond_0

    .line 85
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 86
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "userId"

    .line 87
    invoke-virtual {v0, v2, v1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p2, "groupId"

    .line 88
    invoke-virtual {v0, p2, p0}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "groupName"

    .line 89
    invoke-virtual {v0, p0, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getCGUrl()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getHttpConfig()Lcom/yanhua/http/HttpConfig;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$1;

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$1;-><init>(Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    invoke-static {p0, v0, p1, p2}, Lcom/yanhua/femv2/net/HttpHelper;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/http/HttpConfig;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method public static dismissGroup(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    .locals 2

    .line 125
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    if-nez p1, :cond_0

    const-string p0, "No user id"

    .line 127
    invoke-interface {p2, p0}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V

    return-void

    :cond_0
    const-string v1, "userId"

    .line 130
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "groupId"

    .line 131
    invoke-virtual {v0, p1, p0}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getDGUrl()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getHttpConfig()Lcom/yanhua/http/HttpConfig;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$3;

    invoke-direct {v1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$3;-><init>(Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    invoke-static {p0, v0, p1, v1}, Lcom/yanhua/femv2/net/HttpHelper;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/http/HttpConfig;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method public static getAppKey()Ljava/lang/String;
    .locals 1

    const-string v0, "z3v5yqkbvhj70"

    return-object v0
.end method

.method private static getCGUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "http://api.cn.ronghub.com/group/create.json"

    return-object v0
.end method

.method private static getDGUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "http://api.cn.ronghub.com/group/dismiss.json"

    return-object v0
.end method

.method public static getGroupMembers(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    .locals 3

    .line 168
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    if-nez p0, :cond_0

    const-string p0, "Group id can not be null"

    .line 170
    invoke-interface {p1, p0}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V

    return-void

    :cond_0
    const-string v1, "groupId"

    .line 173
    invoke-virtual {v0, v1, p0}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getSMUrl()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getHttpConfig()Lcom/yanhua/http/HttpConfig;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$5;

    invoke-direct {v2, p1}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$5;-><init>(Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    invoke-static {p0, v0, v1, v2}, Lcom/yanhua/femv2/net/HttpHelper;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/http/HttpConfig;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method public static getHttpConfig()Lcom/yanhua/http/HttpConfig;
    .locals 6

    .line 68
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getNonceStr()Ljava/lang/String;

    move-result-object v0

    .line 69
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getTimestamp()Ljava/lang/String;

    move-result-object v1

    .line 70
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getSecret()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0, v1}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->makeSign(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 71
    new-instance v3, Lcom/yanhua/http/HttpConfig;

    invoke-direct {v3}, Lcom/yanhua/http/HttpConfig;-><init>()V

    .line 72
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getAppKey()Ljava/lang/String;

    move-result-object v4

    const-string v5, "App-Key"

    invoke-virtual {v3, v5, v4}, Lcom/yanhua/http/HttpConfig;->addHeaderParam(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Nonce"

    .line 73
    invoke-virtual {v3, v4, v0}, Lcom/yanhua/http/HttpConfig;->addHeaderParam(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Timestamp"

    .line 74
    invoke-virtual {v3, v0, v1}, Lcom/yanhua/http/HttpConfig;->addHeaderParam(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Signature"

    .line 75
    invoke-virtual {v3, v0, v2}, Lcom/yanhua/http/HttpConfig;->addHeaderParam(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method

.method private static getJGUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "http://api.cn.ronghub.com/group/join.json"

    return-object v0
.end method

.method public static getNonceStr()Ljava/lang/String;
    .locals 1

    .line 61
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getQGUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "http://api.cn.ronghub.com/group/quit.json"

    return-object v0
.end method

.method private static getSMUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "http://api.cn.ronghub.com/group/user/query.json"

    return-object v0
.end method

.method public static getSecret()Ljava/lang/String;
    .locals 1

    const-string v0, "Wb20t3y7YUw"

    return-object v0
.end method

.method public static getTimestamp()Ljava/lang/String;
    .locals 2

    .line 64
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUserInfo(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    .locals 3

    .line 206
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    if-nez p0, :cond_0

    const-string p0, "userId id can not be null"

    .line 208
    invoke-interface {p1, p0}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V

    return-void

    :cond_0
    const-string v1, "userId"

    .line 211
    invoke-virtual {v0, v1, p0}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getUserInformationUrl()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getHttpConfig()Lcom/yanhua/http/HttpConfig;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$6;

    invoke-direct {v2, p1}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$6;-><init>(Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    invoke-static {p0, v0, v1, v2}, Lcom/yanhua/femv2/net/HttpHelper;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/http/HttpConfig;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method private static getUserInformationUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "http://api.cn.ronghub.com/user/info.json"

    return-object v0
.end method

.method public static joinGroup(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;",
            ")V"
        }
    .end annotation

    .line 145
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    if-eqz p2, :cond_2

    .line 146
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 151
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "userId"

    .line 152
    invoke-virtual {v0, v2, v1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p2, "groupId"

    .line 153
    invoke-virtual {v0, p2, p0}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "groupName"

    .line 154
    invoke-virtual {v0, p0, p1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getJGUrl()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getHttpConfig()Lcom/yanhua/http/HttpConfig;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$4;

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$4;-><init>(Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    invoke-static {p0, v0, p1, p2}, Lcom/yanhua/femv2/net/HttpHelper;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/http/HttpConfig;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void

    :cond_2
    :goto_1
    const-string p0, "No user id"

    .line 147
    invoke-interface {p3, p0}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V

    return-void
.end method

.method public static makeSign(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 80
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/utils/Hash;->sha1(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static quitGroup(Ljava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;",
            ")V"
        }
    .end annotation

    .line 104
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    if-eqz p1, :cond_2

    .line 105
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 109
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "userId"

    .line 110
    invoke-virtual {v0, v2, v1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p1, "groupId"

    .line 111
    invoke-virtual {v0, p1, p0}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getQGUrl()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getHttpConfig()Lcom/yanhua/http/HttpConfig;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$2;

    invoke-direct {v1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$2;-><init>(Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    invoke-static {p0, v0, p1, v1}, Lcom/yanhua/femv2/net/HttpHelper;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/http/HttpConfig;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void

    :cond_2
    :goto_1
    const-string p0, "No user id"

    .line 106
    invoke-interface {p2, p0}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V

    return-void
.end method
