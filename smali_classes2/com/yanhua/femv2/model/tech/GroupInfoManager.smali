.class public Lcom/yanhua/femv2/model/tech/GroupInfoManager;
.super Ljava/lang/Object;
.source "GroupInfoManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;
    }
.end annotation


# static fields
.field private static isNotify:Z

.field private static mGroupList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/GroupInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static mGroupSynSign:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static resultObject:Ljava/lang/Object;

.field private static final synLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    .line 49
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupSynSign:Landroid/util/SparseArray;

    .line 50
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 0

    .line 47
    invoke-static {p0, p1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synLocalGroupInfo(Ljava/lang/Object;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    return-void
.end method

.method static synthetic access$100()Ljava/util/List;
    .locals 1

    .line 47
    sget-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1000(Ljava/lang/String;Lorg/json/JSONObject;Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
    .locals 0

    .line 47
    invoke-static {p0, p1, p2}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->processGroupMemberEvent(Ljava/lang/String;Lorg/json/JSONObject;Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    return-void
.end method

.method static synthetic access$200()Ljava/lang/Object;
    .locals 1

    .line 47
    sget-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->resultObject:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$202(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 47
    sput-object p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->resultObject:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$302(Z)Z
    .locals 0

    .line 47
    sput-boolean p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->isNotify:Z

    return p0
.end method

.method static synthetic access$400()Ljava/lang/Object;
    .locals 1

    .line 47
    sget-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$500()Landroid/util/SparseArray;
    .locals 1

    .line 47
    sget-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupSynSign:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic access$600(I)[I
    .locals 0

    .line 47
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupExistIds(I)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lorg/json/JSONArray;I)Ljava/util/List;
    .locals 0

    .line 47
    invoke-static {p0, p1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->saveGroupMembers(Lorg/json/JSONArray;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Ljava/util/List;)[I
    .locals 0

    .line 47
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->intList2array(Ljava/util/List;)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900([ILjava/util/List;)[I
    .locals 0

    .line 47
    invoke-static {p0, p1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getNotExistIds([ILjava/util/List;)[I

    move-result-object p0

    return-object p0
.end method

.method private static deleteReuse(Ljava/util/List;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;)V"
        }
    .end annotation

    .line 517
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/model/tech/UserInfo;

    const/4 v1, 0x0

    .line 518
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 519
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v2

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 520
    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public static getAddedGroupList(IZ)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/GroupInfo;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 139
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getAddedGroupListFromCache(I)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 141
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synGroupList()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 142
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getAddedGroupListFromCache(I)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getAddedGroupListFromCache(I)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/GroupInfo;",
            ">;"
        }
    .end annotation

    .line 211
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getAddedGroupInfoList(I)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 214
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 215
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 217
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 218
    new-instance v3, Lcom/yanhua/femv2/model/tech/GroupInfo;

    const-string v4, "id_a"

    invoke-static {v2, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v5, "nick_name"

    .line 219
    invoke-static {v2, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "avatar"

    .line 220
    invoke-static {v2, v6}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "count"

    .line 221
    invoke-static {v2, v7}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    invoke-direct {v3, v4, v5, v6, v2}, Lcom/yanhua/femv2/model/tech/GroupInfo;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    .line 218
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 223
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    return-object v0
.end method

.method private static getEventInfo(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;
    .locals 17

    const-string v0, "content"

    move-object/from16 v1, p1

    .line 581
    invoke-static {v1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 582
    new-instance v16, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;

    const-string v1, "groupId"

    .line 584
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    const-string v1, "groupName"

    .line 585
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v1, "groupIcon"

    .line 586
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v1, "memberCount"

    .line 587
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    const-string v1, "operatorId"

    .line 589
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v7

    const-string v1, "operatorName"

    .line 590
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v1, "operatorIcon"

    .line 591
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v1, "userId"

    .line 593
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v10

    const-string v1, "userName"

    .line 594
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v1, "userNickName"

    .line 595
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v1, "userIcon"

    .line 596
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v1, "state"

    .line 598
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v14

    const-string v1, "reason"

    .line 599
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v1, v16

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v15}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-object v16
.end method

.method private static getGroupExistIds(I)[I
    .locals 4

    .line 659
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getGroupMembers(I)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 662
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 663
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 665
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "id_b"

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 667
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static getGroupInfo(I)Lcom/yanhua/femv2/model/tech/GroupInfo;
    .locals 3

    .line 150
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    :goto_0
    const v1, 0x5f5e100

    if-ne v1, p0, :cond_1

    .line 152
    new-instance v1, Lcom/yanhua/femv2/model/tech/GroupInfo;

    const v2, 0x7f1000ee

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "salesmenAvatar.png"

    invoke-direct {v1, p0, v0, v2}, Lcom/yanhua/femv2/model/tech/GroupInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_1
    const v1, 0xbebc200

    if-ne v1, p0, :cond_2

    .line 155
    new-instance v1, Lcom/yanhua/femv2/model/tech/GroupInfo;

    const v2, 0x7f1000ef

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "technicianAvatar.png"

    invoke-direct {v1, p0, v0, v2}, Lcom/yanhua/femv2/model/tech/GroupInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 159
    :cond_2
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupInfoFromCache(I)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object v0

    if-eqz v0, :cond_3

    return-object v0

    .line 163
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synGroupList()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 164
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupInfoFromCache(I)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object p0

    return-object p0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getGroupInfoFromCache(I)Lcom/yanhua/femv2/model/tech/GroupInfo;
    .locals 3

    .line 201
    sget-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 202
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/GroupInfo;

    .line 203
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result v2

    if-ne p0, v2, :cond_0

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getGroupList(Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
    .locals 13

    .line 55
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "Get login info failed."

    .line 57
    invoke-interface {p0, v0, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onFailed(Ljava/lang/String;Z)V

    return-void

    .line 61
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v2

    iget v3, v0, Lcom/yanhua/femv2/model/tech/LoginInfo;->userId:I

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getGroupInfoList(ZI)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 63
    sget-object v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    const/4 v3, 0x0

    .line 64
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 66
    :try_start_0
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    .line 67
    new-instance v12, Lcom/yanhua/femv2/model/tech/GroupInfo;

    const-string v5, "id_a"

    .line 68
    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    iget v7, v0, Lcom/yanhua/femv2/model/tech/LoginInfo;->userId:I

    const-string v5, "nick_name"

    .line 70
    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v5, "avatar"

    .line 71
    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v5, "count"

    .line 72
    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v10

    const-string v5, "group_add_state"

    .line 73
    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v11

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lcom/yanhua/femv2/model/tech/GroupInfo;-><init>(IILjava/lang/String;Ljava/lang/String;II)V

    .line 74
    sget-object v4, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 76
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 79
    :cond_1
    sget-object v2, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {p0, v2, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onResult(Ljava/lang/Object;Z)V

    goto :goto_2

    :cond_2
    const-string v2, "Read data from DB failed."

    .line 81
    invoke-interface {p0, v2, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onFailed(Ljava/lang/String;Z)V

    .line 84
    :goto_2
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    iget v2, v0, Lcom/yanhua/femv2/model/tech/LoginInfo;->userId:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager$1;

    invoke-direct {v3, v0, p0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$1;-><init>(Lcom/yanhua/femv2/model/tech/LoginInfo;Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->getGroupList(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public static getGroupMembers(ILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
    .locals 13

    .line 352
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getGroupMembers(IZ)Lorg/json/JSONArray;

    move-result-object v0

    .line 353
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getMemberLimitList(I)Lorg/json/JSONArray;

    move-result-object p0

    .line 357
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 358
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 359
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 360
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 361
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 362
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v8, 0x0

    if-eqz v0, :cond_3

    const/4 v9, 0x0

    .line 366
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_3

    .line 367
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/json/JSONObject;

    .line 368
    invoke-static {v10}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getUserInfo(Lorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/UserInfo;

    move-result-object v11

    const-string v12, "role"

    .line 369
    invoke-static {v10, v12}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v10

    if-eq v10, v1, :cond_2

    const/4 v12, 0x2

    if-eq v10, v12, :cond_1

    const/4 v12, 0x3

    if-eq v10, v12, :cond_0

    goto :goto_1

    .line 378
    :cond_0
    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 375
    :cond_1
    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 372
    :cond_2
    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_3
    if-eqz p0, :cond_6

    const/4 v0, 0x0

    .line 386
    :goto_2
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_6

    .line 387
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 388
    invoke-static {v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getUserInfo(Lorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/UserInfo;

    move-result-object v9

    const-string v10, "banned"

    .line 389
    invoke-static {v1, v10}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v10

    const-string v11, "confinement"

    .line 390
    invoke-static {v1, v11}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_4

    .line 392
    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    if-lez v10, :cond_5

    .line 394
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 399
    :cond_6
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 400
    invoke-interface {p0, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 401
    invoke-interface {p0, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 402
    invoke-static {p0, v2}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->deleteReuse(Ljava/util/List;Ljava/util/List;)V

    .line 403
    invoke-static {p0, v3}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->deleteReuse(Ljava/util/List;Ljava/util/List;)V

    .line 404
    invoke-static {p0, v4}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->deleteReuse(Ljava/util/List;Ljava/util/List;)V

    .line 406
    sget-object p0, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    const v0, 0x7f1003e2

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v7, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    sget-object p0, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    const v0, 0x7f100545

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v7, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    sget-object p0, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    const v0, 0x7f100251

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v7, p0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    sget-object p0, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    const v0, 0x7f1000d0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v7, p0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    sget-object p0, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    const v0, 0x7f10006e

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v7, p0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p1, :cond_7

    .line 413
    invoke-interface {p1, v7, v8}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onResult(Ljava/lang/Object;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p0

    .line 416
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    if-eqz p1, :cond_7

    .line 418
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0, v8}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onResult(Ljava/lang/Object;Z)V

    :cond_7
    :goto_4
    return-void
.end method

.method private static getNotExistIds([ILjava/util/List;)[I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)[I"
        }
    .end annotation

    .line 640
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 642
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_3

    const/4 v3, 0x0

    .line 644
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 645
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget v5, p0, v2

    if-ne v4, v5, :cond_0

    const/4 v3, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_2
    if-nez v3, :cond_2

    .line 651
    aget v3, p0, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 653
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_4

    .line 654
    invoke-static {v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->intList2array(Ljava/util/List;)[I

    move-result-object p0

    return-object p0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getUserInfo(Lorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/UserInfo;
    .locals 4

    .line 603
    new-instance v0, Lcom/yanhua/femv2/model/tech/UserInfo;

    const-string v1, "id"

    invoke-static {p0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    const-string v2, "nick_name"

    .line 604
    invoke-static {p0, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "avatar"

    .line 605
    invoke-static {p0, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/yanhua/femv2/model/tech/UserInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getUserLimitState(II)Lorg/json/JSONObject;
    .locals 1

    .line 505
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getGroupMemberLimitStatus(II)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static groupMemberOperating(Ljava/lang/String;IIILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
    .locals 8

    .line 454
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 455
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 456
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 458
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/4 p2, 0x0

    const/4 p3, 0x5

    const/4 v0, 0x4

    const/4 v1, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, -0x1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p1, "LiftBanGroupMember"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_1

    :sswitch_1
    const-string p1, "BanGroupMember"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_2
    const-string p1, "LiftConfinedGroupMember"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_3
    const-string p1, "ConfinedGroupMember"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_4
    const-string p1, "AddGroupMember"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :sswitch_5
    const-string p1, "RemoveGroupMember"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p1, -0x1

    :goto_1
    if-eqz p1, :cond_7

    if-eq p1, v6, :cond_6

    if-eq p1, v5, :cond_5

    if-eq p1, v1, :cond_4

    if-eq p1, v0, :cond_3

    if-eq p1, p3, :cond_2

    if-eqz p4, :cond_1

    const-string p1, "Unknow operating type"

    .line 479
    invoke-interface {p4, p1, p2}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onFailed(Ljava/lang/String;Z)V

    :cond_1
    const/4 v1, -0x1

    goto :goto_2

    :cond_2
    const/16 p1, 0x1f

    const/16 v1, 0x1f

    goto :goto_2

    :cond_3
    const/16 p1, 0x1e

    const/16 v1, 0x1e

    goto :goto_2

    :cond_4
    const/16 p1, 0x15

    const/16 v1, 0x15

    goto :goto_2

    :cond_5
    const/16 p1, 0x14

    const/16 v1, 0x14

    goto :goto_2

    :cond_6
    const/16 p1, 0xb

    const/16 v1, 0xb

    goto :goto_2

    :cond_7
    const/16 p1, 0xa

    const/16 v1, 0xa

    :goto_2
    if-lez v1, :cond_8

    .line 483
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v5, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;

    invoke-direct {v5, p0, p4}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;-><init>(Ljava/lang/String;Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    invoke-virtual/range {v0 .. v5}, Lcom/yanhua/rong_yun_server/RongYunServer;->groupMemberManager(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    :cond_8
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7a5f794b -> :sswitch_5
        0xb7c4eb8 -> :sswitch_4
        0x20eec711 -> :sswitch_3
        0x4ec8c606 -> :sswitch_2
        0x6ec17a8a -> :sswitch_1
        0x77473675 -> :sswitch_0
    .end sparse-switch
.end method

.method private static intList2array(Ljava/util/List;)[I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)[I"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 676
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 677
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 678
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static isUserBeConfined(II)Z
    .locals 1

    .line 509
    invoke-static {p0, p1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getUserLimitState(II)Lorg/json/JSONObject;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_0

    const-string v0, "confinement"

    .line 511
    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p1, 0x1

    :cond_0
    return p1
.end method

.method private static processGroupListFromServer(Ljava/util/List;Lorg/json/JSONArray;I)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/GroupInfo;",
            ">;",
            "Lorg/json/JSONArray;",
            "I)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 683
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 685
    :try_start_0
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 686
    new-instance v9, Lcom/yanhua/femv2/model/tech/GroupInfo;

    const-string v2, "ownerId"

    .line 687
    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    const-string v2, "groupId"

    .line 688
    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v2, "groupName"

    .line 689
    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v2, "icon"

    .line 690
    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v2, "memberCount"

    .line 691
    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v7

    move-object v2, v9

    move v8, p2

    invoke-direct/range {v2 .. v8}, Lcom/yanhua/femv2/model/tech/GroupInfo;-><init>(IILjava/lang/String;Ljava/lang/String;II)V

    .line 693
    invoke-interface {p0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 695
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static processGroupMemberEvent(Ljava/lang/String;Lorg/json/JSONObject;Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
    .locals 9

    .line 526
    invoke-static {p0, p1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getEventInfo(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;

    move-result-object p1

    .line 527
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getgId()I

    move-result v0

    invoke-static {v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupInfo(I)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object v0

    .line 528
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "LiftBanGroupMember"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_1
    const-string v1, "BanGroupMember"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_2
    const-string v1, "LiftConfinedGroupMember"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_3
    const-string v1, "ConfinedGroupMember"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_4
    const-string v1, "AddGroupMember"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_5
    const-string v1, "RemoveGroupMember"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, -0x1

    :goto_1
    const-string v8, "count"

    if-eqz v1, :cond_7

    if-eq v1, v7, :cond_5

    if-eq v1, v5, :cond_4

    if-eq v1, v4, :cond_3

    if-eq v1, v3, :cond_2

    if-eq v1, v2, :cond_1

    goto/16 :goto_2

    .line 553
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getgId()I

    move-result v1

    new-array v2, v7, [I

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getuId()I

    move-result v3

    aput v3, v2, v6

    invoke-virtual {v0, v1, v2, v6}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->confinementGroupMembers(I[IZ)I

    goto/16 :goto_2

    .line 550
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getgId()I

    move-result v1

    new-array v2, v7, [I

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getuId()I

    move-result v3

    aput v3, v2, v6

    invoke-virtual {v0, v1, v2, v7}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->confinementGroupMembers(I[IZ)I

    goto/16 :goto_2

    .line 547
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getgId()I

    move-result v1

    new-array v2, v7, [I

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getuId()I

    move-result v3

    aput v3, v2, v6

    invoke-virtual {v0, v1, v2, v6}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->bannedGroupMembers(I[IZ)I

    goto :goto_2

    .line 544
    :cond_4
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getgId()I

    move-result v1

    new-array v2, v7, [I

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getuId()I

    move-result v3

    aput v3, v2, v6

    invoke-virtual {v0, v1, v2, v7}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->bannedGroupMembers(I[IZ)I

    goto :goto_2

    :cond_5
    if-eqz v0, :cond_6

    .line 538
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getMemberCount()I

    move-result v1

    sub-int/2addr v1, v7

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->setMemberCount(I)V

    .line 539
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result v2

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getMemberCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v8, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateGroupInfo(ILjava/lang/String;Ljava/lang/Object;)I

    .line 541
    :cond_6
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getgId()I

    move-result v1

    new-array v2, v7, [I

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getuId()I

    move-result v3

    aput v3, v2, v6

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->deleteGroupMembers(I[I)I

    goto :goto_2

    :cond_7
    if-eqz v0, :cond_8

    .line 531
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getMemberCount()I

    move-result v1

    add-int/2addr v1, v7

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->setMemberCount(I)V

    .line 532
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result v2

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getMemberCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v8, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateGroupInfo(ILjava/lang/String;Ljava/lang/Object;)I

    .line 534
    :cond_8
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getgId()I

    move-result v1

    new-array v2, v7, [I

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getuId()I

    move-result v3

    aput v3, v2, v6

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertGroupMembers(I[I)J

    .line 559
    :goto_2
    new-instance v0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;-><init>(Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;)V

    .line 560
    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->getgId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v1, v2, v0}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v1

    .line 561
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager$6;

    invoke-direct {v3, p0, p1, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$6;-><init>(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;)V

    const/4 p0, 0x0

    invoke-virtual {v2, v1, p0, p0, v3}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    .line 577
    invoke-interface {p2, p0, v7}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onResult(Ljava/lang/Object;Z)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x7a5f794b -> :sswitch_5
        0xb7c4eb8 -> :sswitch_4
        0x20eec711 -> :sswitch_3
        0x4ec8c606 -> :sswitch_2
        0x6ec17a8a -> :sswitch_1
        0x77473675 -> :sswitch_0
    .end sparse-switch
.end method

.method public static refreshGroupList()V
    .locals 3

    .line 100
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 103
    :cond_0
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/rong_yun_server/RongYunServer;->getGroupListSyn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 105
    invoke-static {v1, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synLocalGroupInfo(Ljava/lang/Object;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    :cond_1
    return-void
.end method

.method private static saveGroupMembers(Lorg/json/JSONArray;I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 614
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 616
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-ge v1, v2, :cond_3

    .line 618
    :try_start_1
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "userId"

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    .line 619
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    const-string v4, "userName"

    invoke-static {v3, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 620
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    const-string v5, "icon"

    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const-string v5, ""

    if-nez v3, :cond_0

    move-object v3, v5

    :cond_0
    if-nez v4, :cond_1

    move-object v4, v5

    .line 625
    :cond_1
    :try_start_2
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v5

    invoke-virtual {v5, v2, v3, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserInfo(ILjava/lang/String;Ljava/lang/String;)J

    .line 626
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, -0x1

    if-le p1, v3, :cond_2

    .line 628
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v3

    invoke-virtual {v3, v2, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertRole(II)J
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_0
    move-exception v2

    .line 631
    :try_start_3
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_1
    move-exception p0

    .line 635
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    return-object v0
.end method

.method public static setGroupOwner(IIILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
    .locals 4

    .line 424
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 425
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    new-instance v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;

    invoke-direct {v3, p1, p0, p3}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;-><init>(IILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    .line 424
    invoke-virtual {v0, v1, v2, p2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->setGroupOwner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public static synGroupInfo(ILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
    .locals 4

    .line 235
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 238
    :cond_0
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    iget v0, v0, Lcom/yanhua/femv2/model/tech/LoginInfo;->userId:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    invoke-direct {v3, p1, p0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;-><init>(Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;I)V

    invoke-virtual {v1, v0, v2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->getGroupMembers(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private static synGroupList()Z
    .locals 5

    .line 170
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 173
    :cond_0
    sget-object v2, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synLock:Ljava/lang/Object;

    monitor-enter v2

    .line 174
    :try_start_0
    sput-boolean v1, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->isNotify:Z

    .line 175
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    new-instance v4, Lcom/yanhua/femv2/model/tech/GroupInfoManager$2;

    invoke-direct {v4, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$2;-><init>(Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 187
    :goto_0
    sget-boolean v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->isNotify:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 189
    :try_start_1
    sget-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 191
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 194
    :cond_1
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 196
    sget-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->resultObject:Ljava/lang/Object;

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    :catchall_0
    move-exception v0

    .line 194
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method private static synLocalGroupInfo(Ljava/lang/Object;Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 10

    .line 110
    sget-object v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 111
    check-cast p0, Lorg/json/JSONObject;

    const-string v0, "others"

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 113
    sget-object v2, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-static {v2, v0, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->processGroupListFromServer(Ljava/util/List;Lorg/json/JSONArray;I)V

    :cond_0
    const-string v0, "my"

    .line 114
    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    .line 116
    sget-object v2, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-static {v2, p0, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->processGroupListFromServer(Ljava/util/List;Lorg/json/JSONArray;I)V

    .line 119
    :cond_1
    sget-object p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [I

    const/4 v2, 0x0

    .line 120
    :goto_0
    sget-object v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 121
    sget-object v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result v3

    aput v3, p0, v2

    .line 122
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v4

    aget v5, p0, v2

    sget-object v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getOwnerId()I

    move-result v6

    sget-object v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    .line 123
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupName()Ljava/lang/String;

    move-result-object v7

    sget-object v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getAvatar()Ljava/lang/String;

    move-result-object v8

    sget-object v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getMemberCount()I

    move-result v9

    .line 122
    invoke-virtual/range {v4 .. v9}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertGroupInfo(IILjava/lang/String;Ljava/lang/String;I)J

    .line 124
    sget-object v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getAddState()I

    move-result v3

    if-ne v0, v3, :cond_2

    .line 125
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v3

    sget-object v4, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->mGroupList:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/model/tech/GroupInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result v4

    new-array v5, v0, [I

    iget v6, p1, Lcom/yanhua/femv2/model/tech/LoginInfo;->userId:I

    aput v6, v5, v1

    invoke-virtual {v3, v4, v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertGroupMembers(I[I)J

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 129
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->deleteGroupInfo([I)I

    return-void
.end method
