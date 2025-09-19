.class Lcom/yanhua/femv2/activity/tech/LoginActivity$8;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity;->onClickLogin(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V
    .locals 0

    .line 524
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 567
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$700(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    .line 568
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const p1, 0x7f100221

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 1

    .line 527
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    check-cast p1, Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->afterLoginProcess(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 528
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity$8;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
