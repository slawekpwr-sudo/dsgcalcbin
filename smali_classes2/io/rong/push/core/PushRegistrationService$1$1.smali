.class Lio/rong/push/core/PushRegistrationService$1$1;
.super Ljava/lang/Object;
.source "PushRegistrationService.java"

# interfaces
.implements Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/push/core/PushRegistrationService$1;->onConnect(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/push/core/PushRegistrationService$1;


# direct methods
.method constructor <init>(Lio/rong/push/core/PushRegistrationService$1;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lio/rong/push/core/PushRegistrationService$1$1;->this$1:Lio/rong/push/core/PushRegistrationService$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ILcom/huawei/hms/support/api/push/TokenResult;)V
    .locals 2

    .line 125
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "get token end, rtnCode: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "PushRegistrationService"

    invoke-static {v0, p2}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    const-string v0, "io.rong.push.intent.THIRD_PARTY_PUSH_STATE"

    .line 128
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "pushType"

    const-string v1, "HW"

    .line 129
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "action"

    const-string v1, "Get token"

    .line 130
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    int-to-long v0, p1

    const-string p1, "resultCode"

    .line 131
    invoke-virtual {p2, p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 132
    iget-object p1, p0, Lio/rong/push/core/PushRegistrationService$1$1;->this$1:Lio/rong/push/core/PushRegistrationService$1;

    iget-object p1, p1, Lio/rong/push/core/PushRegistrationService$1;->this$0:Lio/rong/push/core/PushRegistrationService;

    invoke-virtual {p1}, Lio/rong/push/core/PushRegistrationService;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 133
    iget-object p1, p0, Lio/rong/push/core/PushRegistrationService$1$1;->this$1:Lio/rong/push/core/PushRegistrationService$1;

    iget-object p1, p1, Lio/rong/push/core/PushRegistrationService$1;->this$0:Lio/rong/push/core/PushRegistrationService;

    invoke-virtual {p1, p2}, Lio/rong/push/core/PushRegistrationService;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
