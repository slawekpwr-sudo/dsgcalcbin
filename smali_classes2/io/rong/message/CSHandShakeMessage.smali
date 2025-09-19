.class public Lio/rong/message/CSHandShakeMessage;
.super Lio/rong/imlib/model/MessageContent;
.source "CSHandShakeMessage.java"


# annotations
.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x0
    value = "RC:CsHs"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/message/CSHandShakeMessage;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 147
    new-instance v0, Lio/rong/message/CSHandShakeMessage$1;

    invoke-direct {v0}, Lio/rong/message/CSHandShakeMessage$1;-><init>()V

    sput-object v0, Lio/rong/message/CSHandShakeMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    .line 53
    const-class v0, Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-static {p1, v0}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/CSCustomServiceInfo;

    iput-object p1, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    return-void
.end method

.method public static obtain()Lio/rong/message/CSHandShakeMessage;
    .locals 1

    .line 49
    new-instance v0, Lio/rong/message/CSHandShakeMessage;

    invoke-direct {v0}, Lio/rong/message/CSHandShakeMessage;-><init>()V

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public encode()[B
    .locals 7

    .line 85
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 86
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 87
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 88
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const/4 v4, 0x0

    :try_start_0
    const-string v5, "userId"

    .line 91
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getUserId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "nickName"

    .line 92
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getNickName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "loginName"

    .line 93
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getLoginName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "name"

    .line 94
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "grade"

    .line 95
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getGrade()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "gender"

    .line 96
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getGender()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "birthday"

    .line 97
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getBirthday()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "age"

    .line 98
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getAge()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "profession"

    .line 99
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getProfession()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "portraitUrl"

    .line 100
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getPortraitUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "province"

    .line 101
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getProvince()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "city"

    .line 102
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getCity()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "memo"

    .line 103
    iget-object v6, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v6}, Lio/rong/imlib/model/CSCustomServiceInfo;->getMemo()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "userInfo"

    .line 105
    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "mobileNo"

    .line 108
    iget-object v5, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v5}, Lio/rong/imlib/model/CSCustomServiceInfo;->getMobileNo()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "email"

    .line 109
    iget-object v5, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v5}, Lio/rong/imlib/model/CSCustomServiceInfo;->getEmail()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "address"

    .line 110
    iget-object v5, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v5}, Lio/rong/imlib/model/CSCustomServiceInfo;->getAddress()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "QQ"

    .line 111
    iget-object v5, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v5}, Lio/rong/imlib/model/CSCustomServiceInfo;->getQQ()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "weibo"

    .line 112
    iget-object v5, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v5}, Lio/rong/imlib/model/CSCustomServiceInfo;->getWeibo()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "weixin"

    .line 113
    iget-object v5, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v5}, Lio/rong/imlib/model/CSCustomServiceInfo;->getWeixin()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "contactInfo"

    .line 115
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "page"

    .line 118
    iget-object v2, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSCustomServiceInfo;->getPage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "referrer"

    .line 119
    iget-object v2, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSCustomServiceInfo;->getReferrer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "enterUrl"

    .line 120
    iget-object v2, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSCustomServiceInfo;->getEnterUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "skillId"

    .line 121
    iget-object v2, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSCustomServiceInfo;->getSkillId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 122
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 123
    iget-object v2, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSCustomServiceInfo;->getListUrl()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 124
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_0

    .line 126
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 127
    invoke-virtual {v1, v5, v6}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    const-string v2, "listUrl"

    .line 131
    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "define"

    .line 132
    iget-object v2, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSCustomServiceInfo;->getDefine()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "productId"

    .line 133
    iget-object v2, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSCustomServiceInfo;->getProductId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "requestInfo"

    .line 134
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 136
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 140
    :goto_1
    :try_start_1
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 142
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    new-array v0, v4, [B

    return-object v0
.end method

.method public setCustomInfo(Lio/rong/imlib/model/CSCustomServiceInfo;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 74
    iget-object p2, p0, Lio/rong/message/CSHandShakeMessage;->customServiceInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    return-void
.end method
