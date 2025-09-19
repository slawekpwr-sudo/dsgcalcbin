.class Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;
.super Ljava/lang/Object;
.source "ForgetPassworkActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

.field final synthetic val$send2serverInfo:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;Ljava/lang/String;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->val$send2serverInfo:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 275
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;->val$send2serverInfo:Ljava/lang/String;

    new-instance v2, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2$1;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;)V

    const/4 v3, 0x2

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v3, v4, v2}, Lcom/yanhua/rong_yun_server/RongYunServer;->getForgetCaptcha(Ljava/lang/String;IILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method
