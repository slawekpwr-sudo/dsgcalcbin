.class Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;
.super Ljava/lang/Object;
.source "ForgetPassworkActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 303
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->access$000(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V

    .line 304
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    const v1, 0x7f1001a6

    .line 305
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 304
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 279
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    const v2, 0x7f1001a4

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->access$100(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Ljava/lang/String;)V

    .line 280
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
