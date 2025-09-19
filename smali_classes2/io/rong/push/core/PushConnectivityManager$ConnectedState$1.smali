.class Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;
.super Ljava/lang/Object;
.source "PushConnectivityManager.java"

# interfaces
.implements Lio/rong/push/core/PushClient$QueryCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/push/core/PushConnectivityManager$ConnectedState;->processMessage(Landroid/os/Message;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

.field final synthetic val$finalPushType:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/push/core/PushConnectivityManager$ConnectedState;Ljava/lang/String;)V
    .locals 0

    .line 449
    iput-object p1, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->this$1:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    iput-object p2, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->val$finalPushType:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .locals 2

    const-string v0, "PushConnectivityManager"

    const-string v1, "setToken.onFailure."

    .line 477
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 3

    const-string p1, "PushConnectivityManager"

    const-string v0, "setToken.onSuccess."

    .line 452
    invoke-static {p1, v0}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->this$1:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    iget-object p1, p1, Lio/rong/push/core/PushConnectivityManager$ConnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$700(Lio/rong/push/core/PushConnectivityManager;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "RongPush"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 454
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->val$finalPushType:Ljava/lang/String;

    const-string v1, "pushTypeUsing"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 455
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->this$1:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    iget-object p1, p1, Lio/rong/push/core/PushConnectivityManager$ConnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-virtual {p1}, Lio/rong/push/core/PushConnectivityManager;->cancelHeartbeat()V

    .line 456
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->this$1:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    iget-object p1, p1, Lio/rong/push/core/PushConnectivityManager$ConnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-virtual {p1}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object p1

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 460
    :try_start_0
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->this$1:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    iget-object p1, p1, Lio/rong/push/core/PushConnectivityManager$ConnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$700(Lio/rong/push/core/PushConnectivityManager;)Landroid/content/Context;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->this$1:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    iget-object v1, v1, Lio/rong/push/core/PushConnectivityManager$ConnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {v1}, Lio/rong/push/core/PushConnectivityManager;->access$700(Lio/rong/push/core/PushConnectivityManager;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lio/rong/push/PushService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 462
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 465
    :goto_0
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->val$finalPushType:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->val$finalPushType:Ljava/lang/String;

    const-string v0, "RONG"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 467
    :try_start_1
    new-instance p1, Landroid/content/ComponentName;

    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->this$1:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    iget-object v0, v0, Lio/rong/push/core/PushConnectivityManager$ConnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {v0}, Lio/rong/push/core/PushConnectivityManager;->access$700(Lio/rong/push/core/PushConnectivityManager;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lio/rong/push/PushReceiver;

    invoke-direct {p1, v0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 468
    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager$ConnectedState$1;->this$1:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    iget-object v0, v0, Lio/rong/push/core/PushConnectivityManager$ConnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {v0}, Lio/rong/push/core/PushConnectivityManager;->access$700(Lio/rong/push/core/PushConnectivityManager;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_0
    return-void
.end method
