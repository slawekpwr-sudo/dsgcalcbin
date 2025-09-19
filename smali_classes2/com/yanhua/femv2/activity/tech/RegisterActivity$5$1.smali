.class Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;
.super Ljava/lang/Object;
.source "RegisterActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;)V
    .locals 0

    .line 581
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 591
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->access$200(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V

    .line 592
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    const v1, 0x7f100221

    .line 593
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 592
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 594
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->access$300(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 1

    .line 584
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->access$200(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V

    .line 585
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    check-cast p1, Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->afterLoginProcess(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 586
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->access$300(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V

    return-void
.end method
