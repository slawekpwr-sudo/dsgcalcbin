.class Lcom/yanhua/femv2/model/tech/UserInfoManager$1;
.super Ljava/lang/Object;
.source "UserInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/UserInfoManager;->getUserBaseInfo(I)Lcom/yanhua/femv2/model/tech/UserInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$userId:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 49
    iput p1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$1;->val$userId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 52
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$1;->val$userId:I

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfo(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "id"

    .line 54
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/model/tech/UserInfoManager$1$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/model/tech/UserInfoManager$1$1;-><init>(Lcom/yanhua/femv2/model/tech/UserInfoManager$1;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 55
    :cond_1
    :goto_0
    iget v1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$1;->val$userId:I

    invoke-static {v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->access$000(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 57
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$1;->val$userId:I

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfo(I)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 60
    sput-object v1, Lcom/yanhua/femv2/model/tech/UserInfoManager;->userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    :goto_1
    if-eqz v0, :cond_3

    .line 72
    new-instance v1, Lcom/yanhua/femv2/model/tech/UserInfo;

    const-string v2, "id"

    invoke-static {v0, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    const-string v3, "nick_name"

    .line 73
    invoke-static {v0, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "avatar"

    .line 74
    invoke-static {v0, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v3, v0}, Lcom/yanhua/femv2/model/tech/UserInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/yanhua/femv2/model/tech/UserInfoManager;->userInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    :cond_3
    const/4 v0, 0x1

    .line 76
    sput-boolean v0, Lcom/yanhua/femv2/model/tech/UserInfoManager;->isNotify:Z

    .line 77
    sget-object v0, Lcom/yanhua/femv2/model/tech/UserInfoManager;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 78
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/model/tech/UserInfoManager;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 79
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
