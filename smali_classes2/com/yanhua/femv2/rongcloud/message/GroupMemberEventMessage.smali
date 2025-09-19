.class public Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;
.super Lio/rong/imlib/model/MessageContent;
.source "GroupMemberEventMessage.java"


# annotations
.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x3
    value = "RC:YHMsg"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;",
            ">;"
        }
    .end annotation
.end field

.field public static final EVENT_TYPE_ADD:Ljava/lang/String; = "AddGroupMember"

.field public static final EVENT_TYPE_BAN:Ljava/lang/String; = "BanGroupMember"

.field public static final EVENT_TYPE_CONFINED:Ljava/lang/String; = "ConfinedGroupMember"

.field public static final EVENT_TYPE_LIFT_BAN:Ljava/lang/String; = "LiftBanGroupMember"

.field public static final EVENT_TYPE_LIFT_CONFINED:Ljava/lang/String; = "LiftConfinedGroupMember"

.field public static final EVENT_TYPE_REMOVE:Ljava/lang/String; = "RemoveGroupMember"

.field private static final JSK_groupId:Ljava/lang/String; = "groupId"

.field private static final JSK_msgType:Ljava/lang/String; = "msgType"

.field private static final JSK_operatorIcon:Ljava/lang/String; = "operatorIcon"

.field private static final JSK_operatorId:Ljava/lang/String; = "operatorId"

.field private static final JSK_operatorName:Ljava/lang/String; = "operatorName"

.field private static final JSK_reason:Ljava/lang/String; = "reason"

.field private static final JSK_userIcon:Ljava/lang/String; = "userIcon"

.field private static final JSK_userId:Ljava/lang/String; = "userId"

.field private static final JSK_userName:Ljava/lang/String; = "userName"

.field private static final JSK_userNickName:Ljava/lang/String; = "userNickName"

.field public static final MSG_TAG_VALUE:Ljava/lang/String; = "RC:YHMsg"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private adminIcon:Ljava/lang/String;

.field private adminId:I

.field private adminName:Ljava/lang/String;

.field private groupId:I

.field private msgType:Ljava/lang/String;

.field private reason:Ljava/lang/String;

.field private userIcon:Ljava/lang/String;

.field private userId:I

.field private userName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->TAG:Ljava/lang/String;

    .line 215
    new-instance v0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 158
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 200
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    .line 201
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->msgType:Ljava/lang/String;

    .line 202
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->groupId:I

    .line 203
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userId:I

    .line 204
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userName:Ljava/lang/String;

    .line 205
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userIcon:Ljava/lang/String;

    .line 206
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminId:I

    .line 207
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminName:Ljava/lang/String;

    .line 208
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminIcon:Ljava/lang/String;

    .line 209
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->reason:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;)V
    .locals 1

    .line 160
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    if-eqz p1, :cond_0

    .line 162
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getEventType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->msgType:Ljava/lang/String;

    .line 163
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getgId()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->groupId:I

    .line 164
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getuId()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userId:I

    .line 165
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getuNikeName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userName:Ljava/lang/String;

    .line 166
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getuIcon()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userIcon:Ljava/lang/String;

    .line 167
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getaId()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminId:I

    .line 168
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getaName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminName:Ljava/lang/String;

    .line 169
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getaIcon()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminIcon:Ljava/lang/String;

    .line 170
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getReason()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->reason:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public constructor <init>([B)V
    .locals 3

    .line 174
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    .line 177
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 179
    sget-object v0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UnsupportedEncodingException:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 182
    :goto_0
    :try_start_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "content"

    .line 184
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    const-string v0, "msgType"

    .line 185
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getJsString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->msgType:Ljava/lang/String;

    const-string v0, "groupId"

    .line 186
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getJsInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->groupId:I

    const-string v0, "userId"

    .line 187
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getJsInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userId:I

    const-string v0, "userNickName"

    .line 188
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getJsString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userName:Ljava/lang/String;

    const-string v0, "userIcon"

    .line 189
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getJsString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userIcon:Ljava/lang/String;

    const-string v0, "operatorId"

    .line 190
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getJsInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminId:I

    const-string v0, "operatorName"

    .line 191
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getJsString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminName:Ljava/lang/String;

    const-string v0, "operatorIcon"

    .line 192
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getJsString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminIcon:Ljava/lang/String;

    const-string v0, "reason"

    .line 193
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getJsString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->reason:Ljava/lang/String;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 195
    sget-object v0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->TAG:Ljava/lang/String;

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

    :goto_1
    return-void
.end method

.method private getJsInt(Lorg/json/JSONObject;Ljava/lang/String;)I
    .locals 1

    .line 253
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 254
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method private getJsString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 248
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public encode()[B
    .locals 5

    .line 129
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 130
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "msgType"

    .line 133
    iget-object v4, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->msgType:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "groupId"

    .line 134
    iget v4, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->groupId:I

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "userId"

    .line 135
    iget v4, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userId:I

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "userNickName"

    .line 136
    iget-object v4, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userName:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "userIcon"

    .line 137
    iget-object v4, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userIcon:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "operatorId"

    .line 138
    iget v4, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminId:I

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "operatorName"

    .line 139
    iget-object v4, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminName:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "operatorIcon"

    .line 140
    iget-object v4, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminIcon:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "reason"

    .line 141
    iget-object v4, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->reason:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "content"

    .line 142
    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    .line 150
    :try_start_1
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 152
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    return-object v2

    :catch_1
    move-exception v0

    .line 144
    sget-object v1, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "JSONException:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method public getAdminIcon()Ljava/lang/String;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminIcon:Ljava/lang/String;

    return-object v0
.end method

.method public getAdminId()I
    .locals 1

    .line 72
    iget v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminId:I

    return v0
.end method

.method public getAdminName()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminName:Ljava/lang/String;

    return-object v0
.end method

.method public getGroupId()I
    .locals 1

    .line 64
    iget v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->groupId:I

    return v0
.end method

.method public getMsgType()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->msgType:Ljava/lang/String;

    return-object v0
.end method

.method public getReason()Ljava/lang/String;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->reason:Ljava/lang/String;

    return-object v0
.end method

.method public getUserIcon()Ljava/lang/String;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userIcon:Ljava/lang/String;

    return-object v0
.end method

.method public getUserId()I
    .locals 1

    .line 96
    iget v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userId:I

    return v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userName:Ljava/lang/String;

    return-object v0
.end method

.method public setAdminIcon(Ljava/lang/String;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminIcon:Ljava/lang/String;

    return-void
.end method

.method public setAdminId(I)V
    .locals 0

    .line 76
    iput p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminId:I

    return-void
.end method

.method public setAdminName(Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminName:Ljava/lang/String;

    return-void
.end method

.method public setGroupId(I)V
    .locals 0

    .line 68
    iput p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->groupId:I

    return-void
.end method

.method public setReason(Ljava/lang/String;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->reason:Ljava/lang/String;

    return-void
.end method

.method public setUserIcon(Ljava/lang/String;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userIcon:Ljava/lang/String;

    return-void
.end method

.method public setUserId(I)V
    .locals 0

    .line 100
    iput p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userId:I

    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userName:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 236
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->msgType:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 237
    iget p2, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->groupId:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 238
    iget p2, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userId:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 239
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userName:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 240
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->userIcon:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 241
    iget p2, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminId:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 242
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminName:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 243
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->adminIcon:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 244
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->reason:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    return-void
.end method
