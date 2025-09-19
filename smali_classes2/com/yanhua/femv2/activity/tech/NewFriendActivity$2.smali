.class Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;
.super Ljava/lang/Object;
.source "NewFriendActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loadData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 6

    .line 175
    check-cast p1, Lorg/json/JSONArray;

    .line 176
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 177
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 178
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/SparseIntArray;-><init>(I)V

    const/4 v1, 0x0

    .line 179
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    const/4 v2, -0x1

    .line 181
    :try_start_0
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    invoke-static {v2, v3}, Lcom/yanhua/femv2/model/tech/TechInfo;->obtain(ILorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v2

    .line 182
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v3

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getRelation()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 184
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object v4, v4, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v4

    .line 185
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v5

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getRelation()I

    move-result v2

    .line 184
    invoke-virtual {v3, v4, v5, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserRelation(III)J
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 187
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 190
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mAdapter:Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->setData(Ljava/util/List;)V

    .line 191
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mAdapter:Lcom/yanhua/femv2/adapter/FriendRelationAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->notifyDataSetChanged()V

    .line 192
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->resetRelation(ILandroid/util/SparseIntArray;)J

    :cond_1
    return-void
.end method
