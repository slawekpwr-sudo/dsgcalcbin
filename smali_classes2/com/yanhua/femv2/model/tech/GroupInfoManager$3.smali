.class Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;
.super Ljava/lang/Object;
.source "GroupInfoManager.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synGroupInfo(ILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

.field final synthetic val$groupId:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;I)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    iput p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 339
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 340
    invoke-interface {v0, p1, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onFailed(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 4

    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 243
    iget-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    if-eqz p1, :cond_0

    const-string v1, "Server return null"

    .line 244
    invoke-interface {p1, v1, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onFailed(Ljava/lang/String;Z)V

    :cond_0
    return-void

    .line 247
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 248
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5([B)[B

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    .line 249
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$500()Landroid/util/SparseArray;

    move-result-object v1

    iget v3, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 250
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 251
    iget-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    if-eqz p1, :cond_2

    const/4 v1, 0x0

    .line 252
    invoke-interface {p1, v1, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onResult(Ljava/lang/Object;Z)V

    :cond_2
    return-void

    .line 255
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$500()Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;->val$groupId:I

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 257
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$3$1;-><init>(Lcom/yanhua/femv2/model/tech/GroupInfoManager$3;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
