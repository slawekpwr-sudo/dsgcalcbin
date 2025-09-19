.class Lcom/yanhua/femv2/model/tech/GroupInfoManager$1;
.super Ljava/lang/Object;
.source "GroupInfoManager.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupList(Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

.field final synthetic val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/model/tech/LoginInfo;Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$1;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$1;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$1;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onFailed(Ljava/lang/String;Z)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$1;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$000(Ljava/lang/Object;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    .line 89
    iget-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$1;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    invoke-static {}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$100()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;->onResult(Ljava/lang/Object;Z)V

    return-void
.end method
