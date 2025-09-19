.class Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;
.super Ljava/lang/Object;
.source "SearchUserActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->searchFromServer(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->dismissProcessState()V

    .line 168
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const p1, 0x7f1003f5

    .line 169
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 168
    :goto_0
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 8

    .line 133
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->dismissProcessState()V

    .line 134
    check-cast p1, Lorg/json/JSONArray;

    .line 135
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    .line 136
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    const v0, 0x7f1003f5

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 138
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 139
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 141
    :try_start_0
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 142
    new-instance v3, Lcom/yanhua/femv2/model/tech/BasicInfo;

    const-string v4, "userId"

    .line 143
    invoke-static {v2, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v5, "userName"

    .line 144
    invoke-static {v2, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "icon"

    .line 145
    invoke-static {v2, v6}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v4, v5, v2}, Lcom/yanhua/femv2/model/tech/BasicInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 146
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 148
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v2

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getUserId()I

    move-result v4

    const-string v5, "nick_name"

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getNickName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v4, v5, v6}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateUserInfo(ILjava/lang/String;Ljava/lang/Object;)I

    move-result v2

    int-to-long v4, v2

    const-wide/16 v6, 0x1

    cmp-long v2, v4, v6

    if-gez v2, :cond_1

    .line 150
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v2

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getUserId()I

    move-result v4

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getNickName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getAvatar()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v5, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserInfo(ILjava/lang/String;Ljava/lang/String;)J

    goto :goto_1

    .line 152
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v2

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getUserId()I

    move-result v4

    const-string v5, "avatar"

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getAvatar()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v5, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateUserInfo(ILjava/lang/String;Ljava/lang/Object;)I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 154
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 157
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$500(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 158
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$100(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 159
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$100(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 160
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$200(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Lcom/yanhua/femv2/adapter/SearchUserAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/SearchUserActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/SearchUserActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/SearchUserActivity;->access$100(Lcom/yanhua/femv2/activity/tech/SearchUserActivity;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->setUserList(Ljava/util/List;)V

    :cond_3
    :goto_2
    return-void
.end method
