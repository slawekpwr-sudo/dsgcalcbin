.class Lcom/yanhua/femv2/model/tech/UserInfoManager$4;
.super Ljava/lang/Object;
.source "UserInfoManager.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerList(IZZILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;

.field final synthetic val$isIncludeAdmin:Z

.field final synthetic val$isStrIds:Z

.field final synthetic val$role:I


# direct methods
.method constructor <init>(IZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V
    .locals 0

    .line 214
    iput p1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;->val$role:I

    iput-boolean p2, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;->val$isIncludeAdmin:Z

    iput-boolean p3, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;->val$isStrIds:Z

    iput-object p4, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;->val$callback:Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 222
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;->val$callback:Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "Load data failed"

    :goto_0
    const/4 v1, 0x1

    .line 223
    invoke-interface {v0, p1, v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;->onError(Ljava/lang/String;Z)V

    :cond_1
    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 4

    .line 217
    iget v0, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;->val$role:I

    iget-boolean v1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;->val$isIncludeAdmin:Z

    iget-boolean v2, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;->val$isStrIds:Z

    iget-object v3, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$4;->val$callback:Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;

    invoke-static {v0, p1, v1, v2, v3}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->access$300(ILjava/lang/Object;ZZLcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    return-void
.end method
