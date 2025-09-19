.class Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;
.super Ljava/lang/Object;
.source "GroupInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

.field final synthetic val$result:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;Ljava/lang/Object;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->val$result:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 262
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iget v0, v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-static {v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$600(I)[I

    move-result-object v0

    .line 264
    iget-object v1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->val$result:Ljava/lang/Object;

    check-cast v1, Lorg/json/JSONObject;

    const-string v2, "sales"

    .line 265
    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const-string v3, "techs"

    .line 266
    invoke-static {v1, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    const-string v4, "members"

    .line 267
    invoke-static {v1, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const-string v5, "jinyan"

    .line 268
    invoke-static {v1, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const-string v6, "jinbi"

    .line 269
    invoke-static {v1, v6}, Lcom/yanhua/femv2/utils/JsonUtil;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 270
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    if-eqz v2, :cond_0

    const/4 v8, 0x2

    .line 274
    invoke-static {v2, v8}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$700(Lorg/json/JSONArray;I)Ljava/util/List;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v7

    :goto_0
    if-eqz v2, :cond_1

    .line 276
    invoke-interface {v6, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1
    if-eqz v3, :cond_2

    const/4 v2, 0x3

    .line 279
    invoke-static {v3, v2}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$700(Lorg/json/JSONArray;I)Ljava/util/List;

    move-result-object v2

    goto :goto_1

    :cond_2
    move-object v2, v7

    :goto_1
    if-eqz v2, :cond_3

    .line 281
    invoke-interface {v6, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_3
    const/4 v2, 0x1

    if-eqz v4, :cond_4

    .line 284
    invoke-static {v4, v2}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$700(Lorg/json/JSONArray;I)Ljava/util/List;

    move-result-object v3

    goto :goto_2

    :cond_4
    move-object v3, v7

    :goto_2
    if-eqz v3, :cond_5

    .line 286
    invoke-interface {v6, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_5
    const/4 v3, -0x1

    if-eqz v5, :cond_6

    .line 290
    invoke-static {v5, v3}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$700(Lorg/json/JSONArray;I)Ljava/util/List;

    move-result-object v4

    goto :goto_3

    :cond_6
    move-object v4, v7

    :goto_3
    const/4 v5, 0x0

    if-eqz v4, :cond_8

    if-eqz v0, :cond_7

    .line 293
    array-length v8, v0

    if-lez v8, :cond_7

    .line 294
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v8

    iget-object v9, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iget v9, v9, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-virtual {v8, v9, v0, v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->bannedGroupMembers(I[IZ)I

    .line 296
    :cond_7
    invoke-static {v4}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$800(Ljava/util/List;)[I

    move-result-object v8

    .line 297
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v9

    iget-object v10, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iget v10, v10, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-virtual {v9, v10, v8, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->bannedGroupMembers(I[IZ)I

    .line 299
    invoke-interface {v6, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_8
    if-eqz v1, :cond_9

    .line 303
    invoke-static {v1, v3}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$700(Lorg/json/JSONArray;I)Ljava/util/List;

    move-result-object v1

    goto :goto_4

    :cond_9
    move-object v1, v7

    :goto_4
    if-eqz v1, :cond_b

    if-eqz v0, :cond_a

    .line 306
    array-length v3, v0

    if-lez v3, :cond_a

    .line 307
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iget v4, v4, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-virtual {v3, v4, v0, v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->confinementGroupMembers(I[IZ)I

    .line 309
    :cond_a
    invoke-static {v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$800(Ljava/util/List;)[I

    move-result-object v3

    .line 310
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v4

    iget-object v5, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iget v5, v5, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-virtual {v4, v5, v3, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->confinementGroupMembers(I[IZ)I

    .line 311
    invoke-interface {v6, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 313
    :cond_b
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    iget-object v3, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iget v3, v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-static {v6}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$800(Ljava/util/List;)[I

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertGroupMembers(I[I)J

    if-eqz v0, :cond_c

    .line 316
    array-length v1, v0

    if-lez v1, :cond_c

    .line 317
    invoke-static {v0, v6}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$900([ILjava/util/List;)[I

    move-result-object v0

    if-eqz v0, :cond_c

    .line 319
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    iget-object v3, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iget v3, v3, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-virtual {v1, v3, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->deleteGroupMembers(I[I)I

    .line 322
    :cond_c
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iget v1, v1, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-static {v6}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$800(Ljava/util/List;)[I

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->limitGroupMembersSyn(I[I)I

    .line 326
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iget-object v0, v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    if-eqz v0, :cond_d

    .line 327
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;

    iget-object v0, v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    invoke-interface {v0, v7, v2}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onResult(Ljava/lang/Object;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    .line 329
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_d
    :goto_5
    return-void
.end method
