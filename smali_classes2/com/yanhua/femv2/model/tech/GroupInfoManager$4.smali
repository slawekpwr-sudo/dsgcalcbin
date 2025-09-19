.class Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;
.super Ljava/lang/Object;
.source "GroupInfoManager.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/GroupInfoManager;->setGroupOwner(IIILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

.field final synthetic val$groupId:I

.field final synthetic val$newOwnerId:I


# direct methods
.method constructor <init>(IILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
    .locals 0

    .line 425
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;->val$groupId:I

    iput p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;->val$newOwnerId:I

    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 446
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 447
    invoke-interface {v0, p1, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onFailed(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 429
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$100()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 430
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$100()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/model/tech/GroupInfo;

    .line 431
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result v1

    iget v2, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;->val$groupId:I

    if-ne v1, v2, :cond_0

    .line 432
    iget v1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;->val$newOwnerId:I

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->setOwnerId(I)V

    goto :goto_0

    .line 436
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;->val$groupId:I

    iget v1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;->val$newOwnerId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "id_b"

    invoke-virtual {p1, v0, v2, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateGroupInfo(ILjava/lang/String;Ljava/lang/Object;)I

    move-result p1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_2

    const-string p1, "Update-DB"

    const-string v1, "update group owner failed."

    .line 438
    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$4;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    if-eqz p1, :cond_3

    const/4 v1, 0x0

    .line 441
    invoke-interface {p1, v1, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onResult(Ljava/lang/Object;Z)V

    :cond_3
    return-void
.end method
