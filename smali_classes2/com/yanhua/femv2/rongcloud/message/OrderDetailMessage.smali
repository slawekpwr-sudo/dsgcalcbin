.class public Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;
.super Lio/rong/imlib/model/MessageContent;
.source "OrderDetailMessage.java"


# annotations
.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x3
    value = "RC:YHRCOrderMessage"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;",
            ">;"
        }
    .end annotation
.end field

.field public static final MSG_TAG_VALUE:Ljava/lang/String; = "RC:YHRCOrderMessage"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field buttonTip:Ljava/lang/String;

.field link:Ljava/lang/String;

.field msgallcontent:Ljava/lang/String;

.field msgsendstatus:Ljava/lang/String;

.field msguserid:Ljava/lang/String;

.field orderGoodsNum:Ljava/lang/String;

.field orderId:Ljava/lang/String;

.field orderSn:Ljava/lang/String;

.field orderStatus:Ljava/lang/String;

.field orderTitle:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->TAG:Ljava/lang/String;

    .line 164
    new-instance v0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 148
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v0, ""

    .line 29
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderTitle:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderSn:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->link:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderStatus:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderGoodsNum:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->buttonTip:Ljava/lang/String;

    .line 35
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderId:Ljava/lang/String;

    .line 36
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msguserid:Ljava/lang/String;

    const-string v1, "0"

    .line 37
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgsendstatus:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgallcontent:Ljava/lang/String;

    .line 149
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setOrderTitle(Ljava/lang/String;)V

    .line 150
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setOrderSn(Ljava/lang/String;)V

    .line 151
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setOrderStatus(Ljava/lang/String;)V

    .line 152
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setOrderGoodsNum(Ljava/lang/String;)V

    .line 153
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setOrderId(Ljava/lang/String;)V

    .line 154
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setButtonTip(Ljava/lang/String;)V

    .line 155
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setLink(Ljava/lang/String;)V

    .line 156
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setMsguserid(Ljava/lang/String;)V

    .line 157
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setMsgsendstatus(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 56
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v0, ""

    .line 29
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderTitle:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderSn:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->link:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderStatus:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderGoodsNum:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->buttonTip:Ljava/lang/String;

    .line 35
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderId:Ljava/lang/String;

    .line 36
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msguserid:Ljava/lang/String;

    const-string v1, "0"

    .line 37
    iput-object v1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgsendstatus:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgallcontent:Ljava/lang/String;

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderTitle:Ljava/lang/String;

    .line 58
    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderSn:Ljava/lang/String;

    .line 59
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderStatus:Ljava/lang/String;

    .line 60
    iput-object p4, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderGoodsNum:Ljava/lang/String;

    .line 61
    iput-object p5, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderId:Ljava/lang/String;

    .line 62
    iput-object p6, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->buttonTip:Ljava/lang/String;

    .line 63
    iput-object p7, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->link:Ljava/lang/String;

    .line 64
    iput-object p8, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msguserid:Ljava/lang/String;

    .line 66
    :try_start_0
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string p4, "orderTitle"

    .line 67
    invoke-virtual {p3, p4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "orderSn"

    .line 68
    invoke-virtual {p3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "orderId"

    .line 69
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderId:Ljava/lang/String;

    invoke-virtual {p3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "buttonTip"

    .line 70
    invoke-virtual {p3, p1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "link"

    .line 71
    invoke-virtual {p3, p1, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 72
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "id"

    .line 73
    sget-object p4, Lcom/yanhua/femv2/activity/ShopActivity;->myUserId:Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "icon "

    .line 74
    sget-object p4, Lcom/yanhua/femv2/activity/ShopActivity;->myPhoto:Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "name "

    .line 75
    sget-object p4, Lcom/yanhua/femv2/activity/ShopActivity;->myNickName:Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 76
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string p4, "content"

    .line 77
    invoke-virtual {p2, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "user"

    .line 78
    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "msgsendstatusall"

    .line 79
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->getMsgsendstatus()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 80
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgallcontent:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 82
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public constructor <init>([B)V
    .locals 17

    move-object/from16 v1, p0

    const-string v2, "msgsendstatus"

    const-string v3, "msguserid"

    const-string v4, "orderId"

    const-string v5, "orderStatus"

    const-string v6, "orderGoodsNum"

    const-string v7, "link"

    const-string v8, "buttonTip"

    const-string v9, "orderSn"

    const-string v10, "orderTitle"

    const-string v11, "user"

    const-string v12, "msgsendstatusall"

    const-string v13, "content"

    .line 86
    invoke-direct/range {p0 .. p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v0, ""

    .line 29
    iput-object v0, v1, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderTitle:Ljava/lang/String;

    .line 30
    iput-object v0, v1, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderSn:Ljava/lang/String;

    .line 31
    iput-object v0, v1, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->link:Ljava/lang/String;

    .line 32
    iput-object v0, v1, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderStatus:Ljava/lang/String;

    .line 33
    iput-object v0, v1, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderGoodsNum:Ljava/lang/String;

    .line 34
    iput-object v0, v1, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->buttonTip:Ljava/lang/String;

    .line 35
    iput-object v0, v1, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderId:Ljava/lang/String;

    .line 36
    iput-object v0, v1, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msguserid:Ljava/lang/String;

    const-string v14, "0"

    .line 37
    iput-object v14, v1, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgsendstatus:Ljava/lang/String;

    .line 38
    iput-object v0, v1, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgallcontent:Ljava/lang/String;

    .line 89
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v14, "UTF-8"

    move-object/from16 v15, p1

    invoke-direct {v0, v15, v14}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v16, v12

    goto :goto_0

    :catch_0
    move-exception v0

    .line 91
    sget-object v14, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v12

    const-string v12, "UnsupportedEncodingException:"

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 96
    :goto_0
    :try_start_1
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 99
    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 101
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "id"

    .line 102
    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setMsguserid(Ljava/lang/String;)V

    .line 104
    :cond_0
    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 105
    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 106
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 107
    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 108
    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setOrderTitle(Ljava/lang/String;)V

    .line 110
    :cond_1
    invoke-virtual {v11, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 111
    invoke-virtual {v11, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setOrderSn(Ljava/lang/String;)V

    .line 113
    :cond_2
    invoke-virtual {v11, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 114
    invoke-virtual {v11, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setButtonTip(Ljava/lang/String;)V

    .line 117
    :cond_3
    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 118
    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setLink(Ljava/lang/String;)V

    .line 120
    :cond_4
    invoke-virtual {v11, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 121
    invoke-virtual {v11, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setOrderGoodsNum(Ljava/lang/String;)V

    .line 123
    :cond_5
    invoke-virtual {v11, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 124
    invoke-virtual {v11, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setOrderStatus(Ljava/lang/String;)V

    .line 126
    :cond_6
    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 127
    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setOrderId(Ljava/lang/String;)V

    .line 129
    :cond_7
    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 130
    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setMsguserid(Ljava/lang/String;)V

    .line 132
    :cond_8
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 133
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setMsgsendstatus(Ljava/lang/String;)V

    :cond_9
    move-object/from16 v2, v16

    .line 136
    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 137
    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 138
    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->setMsgsendstatus(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 143
    sget-object v2, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "JSONException:168 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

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

    .line 42
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "msgallcontent"

    .line 44
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->getMsgallcontent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    :catch_0
    :try_start_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->getMsgallcontent()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 51
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getButtonTip()Ljava/lang/String;
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->buttonTip:Ljava/lang/String;

    return-object v0
.end method

.method public getLink()Ljava/lang/String;
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->link:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgallcontent()Ljava/lang/String;
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgallcontent:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgsendstatus()Ljava/lang/String;
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgsendstatus:Ljava/lang/String;

    return-object v0
.end method

.method public getMsguserid()Ljava/lang/String;
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msguserid:Ljava/lang/String;

    return-object v0
.end method

.method public getOrderGoodsNum()Ljava/lang/String;
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderGoodsNum:Ljava/lang/String;

    return-object v0
.end method

.method public getOrderId()Ljava/lang/String;
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderId:Ljava/lang/String;

    return-object v0
.end method

.method public getOrderSn()Ljava/lang/String;
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderSn:Ljava/lang/String;

    return-object v0
.end method

.method public getOrderStatus()Ljava/lang/String;
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderStatus:Ljava/lang/String;

    return-object v0
.end method

.method public getOrderTitle()Ljava/lang/String;
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderTitle:Ljava/lang/String;

    return-object v0
.end method

.method public setButtonTip(Ljava/lang/String;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->buttonTip:Ljava/lang/String;

    return-void
.end method

.method public setLink(Ljava/lang/String;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->link:Ljava/lang/String;

    return-void
.end method

.method public setMsgallcontent(Ljava/lang/String;)V
    .locals 0

    .line 235
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgallcontent:Ljava/lang/String;

    return-void
.end method

.method public setMsgsendstatus(Ljava/lang/String;)V
    .locals 0

    .line 228
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgsendstatus:Ljava/lang/String;

    return-void
.end method

.method public setMsguserid(Ljava/lang/String;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msguserid:Ljava/lang/String;

    return-void
.end method

.method public setOrderGoodsNum(Ljava/lang/String;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderGoodsNum:Ljava/lang/String;

    return-void
.end method

.method public setOrderId(Ljava/lang/String;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderId:Ljava/lang/String;

    return-void
.end method

.method public setOrderSn(Ljava/lang/String;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderSn:Ljava/lang/String;

    return-void
.end method

.method public setOrderStatus(Ljava/lang/String;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderStatus:Ljava/lang/String;

    return-void
.end method

.method public setOrderTitle(Ljava/lang/String;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderTitle:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 185
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderTitle:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 186
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderSn:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 187
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderStatus:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 188
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderGoodsNum:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 189
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->orderId:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 190
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->buttonTip:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 191
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->link:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 192
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msguserid:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 193
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->msgsendstatus:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    return-void
.end method
