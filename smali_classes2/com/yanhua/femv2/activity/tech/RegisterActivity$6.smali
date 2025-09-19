.class Lcom/yanhua/femv2/activity/tech/RegisterActivity$6;
.super Ljava/lang/Object;
.source "RegisterActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getCaptcha(Ljava/lang/String;IILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

.field final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Ljava/lang/Runnable;)V
    .locals 0

    .line 609
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$6;->val$runnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 4

    .line 617
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    const v3, 0x7f1001a3

    .line 618
    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 617
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 0

    .line 612
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$6;->val$runnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
