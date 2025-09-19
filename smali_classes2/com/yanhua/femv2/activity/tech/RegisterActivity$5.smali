.class Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;
.super Ljava/lang/Object;
.source "RegisterActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/RegisterActivity;->onClickRegister(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

.field final synthetic val$regInfo:Lcom/yanhua/femv2/model/tech/RegisterInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Lcom/yanhua/femv2/model/tech/RegisterInfo;)V
    .locals 0

    .line 575
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->val$regInfo:Lcom/yanhua/femv2/model/tech/RegisterInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 601
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->access$200(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V

    .line 602
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    const v1, 0x7f1003c6

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 4

    .line 578
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    const v0, 0x7f100227

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->access$100(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Ljava/lang/String;)V

    .line 579
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getLoginType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->val$regInfo:Lcom/yanhua/femv2/model/tech/RegisterInfo;

    .line 580
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getZone()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->val$regInfo:Lcom/yanhua/femv2/model/tech/RegisterInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getUserName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;->val$regInfo:Lcom/yanhua/femv2/model/tech/RegisterInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/RegisterInfo;->getPassword()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$5$1;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity$5;)V

    .line 579
    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->userLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method
