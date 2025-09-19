.class public Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;
.super Lio/rong/imlib/model/MessageContent;
.source "BargainingOrderMessage.java"


# annotations
.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x3
    value = "RC:YHRCBarginMessage"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;",
            ">;"
        }
    .end annotation
.end field

.field public static final MSG_TAG_VALUE:Ljava/lang/String; = "RC:YHRCBarginMessage"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field buttonTip:Ljava/lang/String;

.field expressPrice:Ljava/lang/String;

.field link:Ljava/lang/String;

.field msgallcontent:Ljava/lang/String;

.field msgsendstatus:Ljava/lang/String;

.field msguserid:Ljava/lang/String;

.field orderSn:Ljava/lang/String;

.field orderTitle:Ljava/lang/String;

.field productPrice:Ljava/lang/String;

.field totalPrice:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->TAG:Ljava/lang/String;

    .line 190
    new-instance v0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 173
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v0, ""

    .line 38
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderTitle:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderSn:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->productPrice:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->expressPrice:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->totalPrice:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->buttonTip:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->link:Ljava/lang/String;

    .line 45
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msguserid:Ljava/lang/String;

    const-string v1, "0"

    .line 46
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgsendstatus:Ljava/lang/String;

    .line 47
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgallcontent:Ljava/lang/String;

    .line 174
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setOrderTitle(Ljava/lang/String;)V

    .line 175
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setOrderSn(Ljava/lang/String;)V

    .line 176
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setProductPrice(Ljava/lang/String;)V

    .line 177
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setTotalPrice(Ljava/lang/String;)V

    .line 178
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setExpressPrice(Ljava/lang/String;)V

    .line 179
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setButtonTip(Ljava/lang/String;)V

    .line 180
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setLink(Ljava/lang/String;)V

    .line 181
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setMsguserid(Ljava/lang/String;)V

    .line 182
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setMsgsendstatus(Ljava/lang/String;)V

    .line 183
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setMsgallcontent(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "expressPrice"

    .line 81
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v1, ""

    .line 38
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderTitle:Ljava/lang/String;

    .line 39
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderSn:Ljava/lang/String;

    .line 40
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->productPrice:Ljava/lang/String;

    .line 41
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->expressPrice:Ljava/lang/String;

    .line 42
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->totalPrice:Ljava/lang/String;

    .line 43
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->buttonTip:Ljava/lang/String;

    .line 44
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->link:Ljava/lang/String;

    .line 45
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msguserid:Ljava/lang/String;

    const-string v2, "0"

    .line 46
    iput-object v2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgsendstatus:Ljava/lang/String;

    .line 47
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgallcontent:Ljava/lang/String;

    .line 82
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderTitle:Ljava/lang/String;

    .line 83
    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderSn:Ljava/lang/String;

    .line 84
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->productPrice:Ljava/lang/String;

    .line 85
    iput-object p4, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->totalPrice:Ljava/lang/String;

    .line 86
    iput-object p5, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->expressPrice:Ljava/lang/String;

    .line 87
    iput-object p6, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->buttonTip:Ljava/lang/String;

    .line 88
    iput-object p7, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->link:Ljava/lang/String;

    .line 89
    iput-object p8, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msguserid:Ljava/lang/String;

    .line 90
    iput-object p9, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgsendstatus:Ljava/lang/String;

    .line 92
    :try_start_0
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string p8, "orderTitle"

    .line 93
    invoke-virtual {p3, p8, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "orderSn"

    .line 94
    invoke-virtual {p3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "productPrice"

    .line 95
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->productPrice:Ljava/lang/String;

    invoke-virtual {p3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "totalPrice"

    .line 96
    invoke-virtual {p3, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 97
    invoke-virtual {p3, v0, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "buttonTip"

    .line 99
    invoke-virtual {p3, p1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "link"

    .line 100
    invoke-virtual {p3, p1, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 101
    invoke-virtual {p3, v0, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "msgsendstatus"

    .line 102
    invoke-virtual {p3, p1, p9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 104
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "id"

    .line 105
    sget-object p4, Lcom/yanhua/femv2/activity/ShopActivity;->myUserId:Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "icon "

    .line 106
    sget-object p4, Lcom/yanhua/femv2/activity/ShopActivity;->myPhoto:Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "name "

    .line 107
    sget-object p4, Lcom/yanhua/femv2/activity/ShopActivity;->myNickName:Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 109
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string p4, "content"

    .line 110
    invoke-virtual {p2, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "user"

    .line 111
    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "msgsendstatusall"

    .line 112
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getMsgsendstatus()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgallcontent:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 115
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public constructor <init>([B)V
    .locals 14

    const-string v0, "msgsendstatus"

    const-string v1, "msguserid"

    const-string v2, "link"

    const-string v3, "buttonTip"

    const-string v4, "expressPrice"

    const-string v5, "totalPrice"

    const-string v6, "productPrice"

    const-string v7, "orderSn"

    const-string v8, "orderTitle"

    const-string v9, "content"

    const-string v10, "user"

    .line 119
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v11, ""

    .line 38
    iput-object v11, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderTitle:Ljava/lang/String;

    .line 39
    iput-object v11, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderSn:Ljava/lang/String;

    .line 40
    iput-object v11, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->productPrice:Ljava/lang/String;

    .line 41
    iput-object v11, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->expressPrice:Ljava/lang/String;

    .line 42
    iput-object v11, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->totalPrice:Ljava/lang/String;

    .line 43
    iput-object v11, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->buttonTip:Ljava/lang/String;

    .line 44
    iput-object v11, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->link:Ljava/lang/String;

    .line 45
    iput-object v11, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msguserid:Ljava/lang/String;

    const-string v12, "0"

    .line 46
    iput-object v12, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgsendstatus:Ljava/lang/String;

    .line 47
    iput-object v11, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgallcontent:Ljava/lang/String;

    .line 122
    :try_start_0
    new-instance v11, Ljava/lang/String;

    const-string v12, "UTF-8"

    invoke-direct {v11, p1, v12}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 124
    sget-object v11, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "UnsupportedEncodingException:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v12, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v11, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v11, 0x0

    .line 127
    :goto_0
    :try_start_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 128
    invoke-virtual {p1, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 129
    invoke-virtual {p1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 130
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v10, "id"

    .line 131
    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p0, v10}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setMsguserid(Ljava/lang/String;)V

    .line 134
    :cond_0
    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a

    .line 135
    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 136
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 137
    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 138
    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setOrderTitle(Ljava/lang/String;)V

    .line 140
    :cond_1
    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 141
    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setOrderSn(Ljava/lang/String;)V

    .line 143
    :cond_2
    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 144
    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setProductPrice(Ljava/lang/String;)V

    .line 146
    :cond_3
    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 147
    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setTotalPrice(Ljava/lang/String;)V

    .line 149
    :cond_4
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 150
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setExpressPrice(Ljava/lang/String;)V

    .line 152
    :cond_5
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 153
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setButtonTip(Ljava/lang/String;)V

    .line 155
    :cond_6
    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 156
    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setLink(Ljava/lang/String;)V

    .line 158
    :cond_7
    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 159
    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setMsguserid(Ljava/lang/String;)V

    .line 161
    :cond_8
    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 162
    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setMsgsendstatus(Ljava/lang/String;)V

    goto :goto_1

    :cond_9
    const-string p1, "1"

    .line 164
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->setMsgsendstatus(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 168
    sget-object v0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JSONException:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    :goto_1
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

    .line 69
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "msgallcontent"

    .line 71
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getMsgallcontent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    :catch_0
    :try_start_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getMsgallcontent()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 77
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getButtonTip()Ljava/lang/String;
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->buttonTip:Ljava/lang/String;

    return-object v0
.end method

.method public getExpressPrice()Ljava/lang/String;
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->expressPrice:Ljava/lang/String;

    return-object v0
.end method

.method public getLink()Ljava/lang/String;
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->link:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgallcontent()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgallcontent:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgsendstatus()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgsendstatus:Ljava/lang/String;

    return-object v0
.end method

.method public getMsguserid()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msguserid:Ljava/lang/String;

    return-object v0
.end method

.method public getOrderSn()Ljava/lang/String;
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderSn:Ljava/lang/String;

    return-object v0
.end method

.method public getOrderTitle()Ljava/lang/String;
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getProductPrice()Ljava/lang/String;
    .locals 1

    .line 254
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->productPrice:Ljava/lang/String;

    return-object v0
.end method

.method public getTotalPrice()Ljava/lang/String;
    .locals 1

    .line 238
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->totalPrice:Ljava/lang/String;

    return-object v0
.end method

.method public setButtonTip(Ljava/lang/String;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->buttonTip:Ljava/lang/String;

    return-void
.end method

.method public setExpressPrice(Ljava/lang/String;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->expressPrice:Ljava/lang/String;

    return-void
.end method

.method public setLink(Ljava/lang/String;)V
    .locals 0

    .line 278
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->link:Ljava/lang/String;

    return-void
.end method

.method public setMsgallcontent(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgallcontent:Ljava/lang/String;

    return-void
.end method

.method public setMsgsendstatus(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgsendstatus:Ljava/lang/String;

    return-void
.end method

.method public setMsguserid(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msguserid:Ljava/lang/String;

    return-void
.end method

.method public setOrderSn(Ljava/lang/String;)V
    .locals 0

    .line 267
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderSn:Ljava/lang/String;

    return-void
.end method

.method public setOrderTitle(Ljava/lang/String;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderTitle:Ljava/lang/String;

    return-void
.end method

.method public setProductPrice(Ljava/lang/String;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->productPrice:Ljava/lang/String;

    return-void
.end method

.method public setTotalPrice(Ljava/lang/String;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->totalPrice:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 211
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderTitle:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 212
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->orderSn:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 213
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->productPrice:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 214
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->totalPrice:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 215
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->expressPrice:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 216
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->buttonTip:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 217
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->link:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 218
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msguserid:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 219
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getMsgsendstatus()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 220
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->msgallcontent:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    return-void
.end method
