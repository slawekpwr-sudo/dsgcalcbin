.class Lcom/yanhua/femv2/model/tech/UserInfoManager$2;
.super Ljava/lang/Object;
.source "UserInfoManager.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/UserInfoManager;->getFriends(ILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;

.field final synthetic val$userId:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;I)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$2;->val$callback:Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;

    iput p2, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$2;->val$userId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 163
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$2;->val$callback:Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 164
    invoke-interface {v0, p1, v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onError(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 142
    invoke-static {p1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->access$100(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 143
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$2;->val$callback:Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 145
    invoke-interface {v0, p1, v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onSuccess(Ljava/lang/Object;Z)V

    goto :goto_0

    :cond_0
    const-string v2, "Local data error"

    .line 147
    invoke-interface {v0, v2, v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onError(Ljava/lang/String;Z)V

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 152
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/model/tech/UserInfoManager$2$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/model/tech/UserInfoManager$2$1;-><init>(Lcom/yanhua/femv2/model/tech/UserInfoManager$2;Ljava/util/Map;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method
