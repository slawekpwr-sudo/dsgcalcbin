.class public Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;
.super Ljava/lang/Object;
.source "PrivateGroupInfo.java"


# static fields
.field public static final EVENT_TYPE_CREATE:Ljava/lang/String; = "CMD_REFESHGROUPINFO"

.field public static final EVENT_TYPE_DISMISS:Ljava/lang/String; = "CMD_SERVICE_CLOSE_BY_CUSTOM"

.field public static final EVENT_TYPE_QUIT:Ljava/lang/String; = "CMD_SERVICE_CLOSE_BY_SERVER"

.field private static final JSK_CREATOR_ID:Ljava/lang/String; = "creatorId"

.field private static final JSK_CREATOR_NAME:Ljava/lang/String; = "creatorName"

.field private static final JSK_CREATOR_PORTRAIT_URI:Ljava/lang/String; = "creatorPortraitUri"

.field private static final JSK_GROUP_ID:Ljava/lang/String; = "groupId"

.field private static final JSK_GROUP_NAME:Ljava/lang/String; = "groupName"

.field private static final JSK_GROUP_PORTRAIT_URI:Ljava/lang/String; = "groupPortraitUri"


# instance fields
.field private creatorIconUri:Ljava/lang/String;

.field private creatorId:Ljava/lang/String;

.field private creatorName:Ljava/lang/String;

.field private groupIconUri:Ljava/lang/String;

.field private groupId:Ljava/lang/String;

.field private groupName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupId:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupName:Ljava/lang/String;

    .line 39
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupIconUri:Ljava/lang/String;

    .line 40
    iput-object p4, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorId:Ljava/lang/String;

    .line 41
    iput-object p5, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorName:Ljava/lang/String;

    .line 42
    iput-object p6, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorIconUri:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCreatorIconUri()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorIconUri:Ljava/lang/String;

    return-object v0
.end method

.method public getCreatorId()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorId:Ljava/lang/String;

    return-object v0
.end method

.method public getCreatorName()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorName:Ljava/lang/String;

    return-object v0
.end method

.method public getGroupIconUri()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupIconUri:Ljava/lang/String;

    return-object v0
.end method

.method public getGroupId()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupId:Ljava/lang/String;

    return-object v0
.end method

.method public getGroupName()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupName:Ljava/lang/String;

    return-object v0
.end method

.method public setCreatorIconUri(Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorIconUri:Ljava/lang/String;

    return-void
.end method

.method public setCreatorId(Ljava/lang/String;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorId:Ljava/lang/String;

    return-void
.end method

.method public setCreatorName(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorName:Ljava/lang/String;

    return-void
.end method

.method public setGroupIconUri(Ljava/lang/String;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupIconUri:Ljava/lang/String;

    return-void
.end method

.method public setGroupId(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupId:Ljava/lang/String;

    return-void
.end method

.method public setGroupName(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupName:Ljava/lang/String;

    return-void
.end method

.method public toJsonString()Ljava/lang/String;
    .locals 3

    .line 94
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "groupId"

    .line 96
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "groupName"

    .line 97
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "groupPortraitUri"

    .line 98
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->groupIconUri:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "creatorId"

    .line 99
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "creatorName"

    .line 100
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "creatorPortraitUri"

    .line 101
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->creatorIconUri:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 102
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 104
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method
