.class public Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;
.super Lio/rong/imlib/model/MessageContent;
.source "ShareTextToACDPMessage.java"


# annotations
.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x3
    value = "app:sharetoACDPMsg"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;",
            ">;"
        }
    .end annotation
.end field

.field public static final MSG_TAG_VALUE:Ljava/lang/String; = "app:sharetoACDPMsg"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private content:Ljava/lang/String;

.field private link:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->TAG:Ljava/lang/String;

    .line 109
    new-instance v0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 99
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v0, ""

    .line 24
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->link:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->title:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->content:Ljava/lang/String;

    .line 100
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->setLink(Ljava/lang/String;)V

    .line 101
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->setContent(Ljava/lang/String;)V

    .line 102
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->setTitle(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 68
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v0, ""

    .line 24
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->link:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->title:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->content:Ljava/lang/String;

    .line 69
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->link:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->content:Ljava/lang/String;

    .line 71
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->title:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 6

    const-string v0, "title"

    const-string v1, "content"

    const-string v2, "link"

    .line 75
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const-string v3, ""

    .line 24
    iput-object v3, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->link:Ljava/lang/String;

    .line 25
    iput-object v3, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->title:Ljava/lang/String;

    .line 26
    iput-object v3, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->content:Ljava/lang/String;

    .line 78
    :try_start_0
    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v3, p1, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 80
    sget-object v3, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->TAG:Ljava/lang/String;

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

    .line 83
    :goto_0
    :try_start_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 85
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->setLink(Ljava/lang/String;)V

    .line 87
    :cond_0
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 88
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->setContent(Ljava/lang/String;)V

    .line 90
    :cond_1
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 91
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->setTitle(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 94
    sget-object v0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->TAG:Ljava/lang/String;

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

    :cond_2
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
    .locals 5

    .line 49
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "link"

    .line 52
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->getLink()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "content"

    .line 53
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->getContent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "title"

    .line 54
    invoke-virtual {p0}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 56
    sget-object v2, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "JSONException:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    :goto_0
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

    .line 62
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getContent()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->content:Ljava/lang/String;

    return-object v0
.end method

.method public getLink()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->link:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->content:Ljava/lang/String;

    return-void
.end method

.method public setLink(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->link:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->title:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 129
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->link:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 130
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->content:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 131
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->title:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    return-void
.end method
