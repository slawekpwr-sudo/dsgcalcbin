.class Lcom/huawei/android/hms/agent/HMSAgent$3$1;
.super Ljava/lang/Object;
.source "HMSAgent.java"

# interfaces
.implements Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huawei/android/hms/agent/HMSAgent$3;->onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huawei/android/hms/agent/HMSAgent$3;


# direct methods
.method constructor <init>(Lcom/huawei/android/hms/agent/HMSAgent$3;)V
    .locals 0

    .line 254
    iput-object p1, p0, Lcom/huawei/android/hms/agent/HMSAgent$3$1;->this$0:Lcom/huawei/android/hms/agent/HMSAgent$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ILcom/huawei/hms/support/api/push/TokenResult;)V
    .locals 2

    .line 257
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    const-string v0, "io.rong.push.intent.THIRD_PARTY_PUSH_STATE"

    .line 258
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "pushType"

    const-string v1, "HW"

    .line 259
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "action"

    const-string v1, "Get token"

    .line 260
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    int-to-long v0, p1

    const-string p1, "resultCode"

    .line 261
    invoke-virtual {p2, p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 262
    invoke-static {}, Lcom/huawei/android/hms/agent/HMSAgent;->access$000()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 263
    invoke-static {}, Lcom/huawei/android/hms/agent/HMSAgent;->access$000()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
