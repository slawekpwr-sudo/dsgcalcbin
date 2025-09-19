.class public Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;
.super Lio/rong/imlib/model/MessageContent;
.source "OrderInformationMessage.java"


# annotations
.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x3
    value = "RC:YHRCGoodsMessage"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;",
            ">;"
        }
    .end annotation
.end field

.field public static final MSG_TAG_VALUE:Ljava/lang/String; = "RC:YHRCGoodsMessage"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field goodsDesc:Ljava/lang/String;

.field goodsLink:Ljava/lang/String;

.field goodsPic:Ljava/lang/String;

.field goodsTitle:Ljava/lang/String;

.field msgallcontent:Ljava/lang/String;

.field msgconteng:Ljava/lang/String;

.field msgsendstatus:Ljava/lang/String;

.field msguser:Ljava/lang/String;

.field msguserid:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->TAG:Ljava/lang/String;

    .line 218
    new-instance v0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 238
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v0, ""

    .line 31
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsPic:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsDesc:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsLink:Ljava/lang/String;

    .line 35
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguserid:Ljava/lang/String;

    const-string v1, "0"

    .line 36
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgsendstatus:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgconteng:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguser:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgallcontent:Ljava/lang/String;

    .line 239
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsTitle(Ljava/lang/String;)V

    .line 240
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsPic(Ljava/lang/String;)V

    .line 241
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsLink(Ljava/lang/String;)V

    .line 242
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsDesc(Ljava/lang/String;)V

    .line 243
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsgid(Ljava/lang/String;)V

    .line 244
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsgsendstatus(Ljava/lang/String;)V

    .line 245
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsgallcontent(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 117
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string p3, ""

    .line 31
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsPic:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsDesc:Ljava/lang/String;

    .line 33
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsLink:Ljava/lang/String;

    .line 35
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguserid:Ljava/lang/String;

    const-string v0, "0"

    .line 36
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgsendstatus:Ljava/lang/String;

    .line 38
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgconteng:Ljava/lang/String;

    .line 39
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguser:Ljava/lang/String;

    .line 40
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgallcontent:Ljava/lang/String;

    .line 118
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsTitle:Ljava/lang/String;

    .line 119
    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsPic:Ljava/lang/String;

    .line 120
    iput-object p4, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsLink:Ljava/lang/String;

    .line 121
    iput-object p5, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsDesc:Ljava/lang/String;

    .line 122
    iput-object p6, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguserid:Ljava/lang/String;

    .line 123
    iput-object p7, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgsendstatus:Ljava/lang/String;

    .line 125
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "goodsTitle"

    .line 126
    iget-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsTitle:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "goodsPic"

    .line 127
    iget-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsPic:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "goodsLink"

    .line 128
    iget-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsLink:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "goodsDesc"

    .line 129
    iget-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsDesc:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "msgsendstatus"

    .line 130
    invoke-virtual {p1, p2, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 131
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgconteng:Ljava/lang/String;

    .line 132
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string p3, "id"

    .line 133
    sget-object p4, Lcom/yanhua/femv2/activity/ShopActivity;->myUserId:Ljava/lang/String;

    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "icon "

    .line 134
    sget-object p4, Lcom/yanhua/femv2/activity/ShopActivity;->myPhoto:Ljava/lang/String;

    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "name "

    .line 135
    sget-object p4, Lcom/yanhua/femv2/activity/ShopActivity;->myNickName:Ljava/lang/String;

    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 136
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguser:Ljava/lang/String;

    .line 137
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string p4, "content"

    .line 138
    invoke-virtual {p3, p4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "user"

    .line 139
    invoke-virtual {p3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "msgsendstatusall"

    .line 140
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->getMsgsendstatus()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 141
    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgallcontent:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 144
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public constructor <init>([B)V
    .locals 9

    const-string v0, "user"

    const-string v1, "msgsendstatusall"

    const-string v2, "content"

    .line 148
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v3, ""

    .line 31
    iput-object v3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsPic:Ljava/lang/String;

    .line 32
    iput-object v3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsDesc:Ljava/lang/String;

    .line 33
    iput-object v3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsLink:Ljava/lang/String;

    .line 35
    iput-object v3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguserid:Ljava/lang/String;

    const-string v4, "0"

    .line 36
    iput-object v4, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgsendstatus:Ljava/lang/String;

    .line 38
    iput-object v3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgconteng:Ljava/lang/String;

    .line 39
    iput-object v3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguser:Ljava/lang/String;

    .line 40
    iput-object v3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgallcontent:Ljava/lang/String;

    .line 155
    :try_start_0
    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v3, p1, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 158
    sget-object v3, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UnsupportedEncodingException:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    .line 161
    :goto_0
    :try_start_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 162
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    const-string v4, "goodsPic"

    const-string v5, "goodsTitle"

    const-string v6, "goodsLink"

    const-string v7, "goodsDesc"

    const-string v8, "msgsendstatus"

    if-eqz v3, :cond_3

    .line 164
    :try_start_2
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 165
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 166
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "id"

    .line 167
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsgid(Ljava/lang/String;)V

    .line 170
    :cond_0
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 171
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 172
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 173
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsTitle(Ljava/lang/String;)V

    .line 174
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsPic(Ljava/lang/String;)V

    .line 175
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsLink(Ljava/lang/String;)V

    .line 176
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsDesc(Ljava/lang/String;)V

    .line 177
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "1"

    .line 179
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsgsendstatus(Ljava/lang/String;)V

    goto :goto_1

    .line 181
    :cond_1
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsgsendstatus(Ljava/lang/String;)V

    .line 185
    :cond_2
    :goto_1
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 186
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 187
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsgsendstatus(Ljava/lang/String;)V

    goto :goto_2

    .line 192
    :cond_3
    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 193
    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsDesc(Ljava/lang/String;)V

    .line 195
    :cond_4
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 196
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsLink(Ljava/lang/String;)V

    .line 198
    :cond_5
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 199
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsTitle(Ljava/lang/String;)V

    .line 201
    :cond_6
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 202
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsggoodsPic(Ljava/lang/String;)V

    .line 204
    :cond_7
    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 205
    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsgsendstatus(Ljava/lang/String;)V

    .line 207
    :cond_8
    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 208
    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->setMsgsendstatus(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 212
    sget-object v0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONException:168 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_2
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public encode()[B
    .locals 3

    .line 103
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "msgallcontent"

    .line 105
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->getMsgallcontent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    :catch_0
    :try_start_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->getMsgallcontent()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 112
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getMsgContent()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgconteng:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgallcontent()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgallcontent:Ljava/lang/String;

    return-object v0
.end method

.method public getMsggoodsDesc()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsDesc:Ljava/lang/String;

    return-object v0
.end method

.method public getMsggoodsLink()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsLink:Ljava/lang/String;

    return-object v0
.end method

.method public getMsggoodsPic()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsPic:Ljava/lang/String;

    return-object v0
.end method

.method public getMsggoodsTitle()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgid()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguserid:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgsendstatus()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgsendstatus:Ljava/lang/String;

    return-object v0
.end method

.method public getMsguser()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguser:Ljava/lang/String;

    return-object v0
.end method

.method public setMsgContent(Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgconteng:Ljava/lang/String;

    return-void
.end method

.method public setMsgUser(Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguser:Ljava/lang/String;

    return-void
.end method

.method public setMsgallcontent(Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgallcontent:Ljava/lang/String;

    return-void
.end method

.method public setMsggoodsDesc(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsDesc:Ljava/lang/String;

    return-void
.end method

.method public setMsggoodsLink(Ljava/lang/String;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsLink:Ljava/lang/String;

    return-void
.end method

.method public setMsggoodsPic(Ljava/lang/String;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsPic:Ljava/lang/String;

    return-void
.end method

.method public setMsggoodsTitle(Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsTitle:Ljava/lang/String;

    return-void
.end method

.method public setMsgid(Ljava/lang/String;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguserid:Ljava/lang/String;

    return-void
.end method

.method public setMsgsendstatus(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgsendstatus:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 252
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsTitle:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 253
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsPic:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 254
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsLink:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 255
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->goodsDesc:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 256
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msguserid:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 257
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgsendstatus:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 258
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->msgallcontent:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    return-void
.end method
