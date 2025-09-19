.class Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;
.super Ljava/lang/Object;
.source "GroupInfoManager.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/GroupInfoManager;->groupMemberOperating(Ljava/lang/String;IIILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

.field final synthetic val$operateType:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
    .locals 0

    .line 483
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;->val$operateType:Ljava/lang/String;

    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 497
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 498
    invoke-interface {v0, p1, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onFailed(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 2

    .line 487
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5$1;-><init>(Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
