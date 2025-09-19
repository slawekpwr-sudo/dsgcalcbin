.class Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1;
.super Ljava/lang/Object;
.source "ForgetPassworkActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;

.field final synthetic val$result:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;Ljava/lang/Object;)V
    .locals 0

    .line 280
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1;->this$3:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1;->val$result:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 283
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1;->this$3:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1;->val$result:Ljava/lang/Object;

    .line 284
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 283
    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/DeviceAccessor;->getDevCaptcha(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 285
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1;->this$3:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    new-instance v2, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1$1;

    invoke-direct {v2, p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1$1;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
