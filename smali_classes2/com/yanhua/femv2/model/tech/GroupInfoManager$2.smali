.class Lcom/yanhua/femv2/model/tech/GroupInfoManager$2;
.super Ljava/lang/Object;
.source "GroupInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synGroupList()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$2;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 178
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$2;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    iget v1, v1, Lcom/yanhua/femv2/model/tech/LoginInfo;->userId:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getGroupListSyn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$202(Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$200()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 180
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$200()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$2;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$000(Ljava/lang/Object;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    :cond_0
    const/4 v0, 0x1

    .line 181
    invoke-static {v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$302(Z)Z

    .line 182
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$400()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 183
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$400()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 184
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
