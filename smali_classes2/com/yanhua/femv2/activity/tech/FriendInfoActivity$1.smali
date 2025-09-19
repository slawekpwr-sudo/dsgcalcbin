.class Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;
.super Ljava/lang/Object;
.source "FriendInfoActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->loadDataFromServer(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

.field final synthetic val$loginId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Ljava/lang/String;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->val$loginId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 221
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$000(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)V

    .line 222
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    const v0, 0x7f10020c

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 4

    .line 188
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$000(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)V

    .line 189
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$200(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)I

    move-result v1

    check-cast p1, Lorg/json/JSONObject;

    invoke-static {v1, p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->obtain(ILorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$102(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Lcom/yanhua/femv2/model/tech/TechInfo;)Lcom/yanhua/femv2/model/tech/TechInfo;

    .line 190
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 192
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    .line 193
    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getStartTime()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getEndTime()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/TechInfo;->getDescription()Ljava/lang/String;

    move-result-object v3

    .line 192
    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserServiceInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    .line 194
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 197
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    const/4 v2, 0x0

    .line 198
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 199
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getId()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-array v1, v0, [I

    .line 202
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v2

    invoke-virtual {p1, v2, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertAndSynUserAdepts(I[I)J

    .line 203
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 205
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 206
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 207
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getId()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    new-array v1, v0, [I

    .line 210
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v0

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertAndSynUserServices(I[I)J

    .line 211
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->val$loginId:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v0

    if-ne p1, v0, :cond_4

    .line 212
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->setRelation(I)V

    .line 213
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$300(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Lcom/yanhua/femv2/model/tech/TechInfo;)V

    .line 214
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->val$loginId:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    .line 215
    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getRelation()I

    move-result v2

    .line 214
    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserRelation(III)J

    :cond_5
    return-void
.end method
