.class Lio/rong/imlib/RongIMClient$1;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->initSDK(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;)V
    .locals 0

    .line 383
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$1;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 420
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "saveInstance "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lio/rong/imlib/RongIMClient$1;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {p2}, Lio/rong/imlib/RongIMClient;->access$1600(Lio/rong/imlib/RongIMClient;)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RongIMClient"

    invoke-static {p2, p1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 1

    .line 391
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$1;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient;->access$1600(Lio/rong/imlib/RongIMClient;)I

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "RongIMClient"

    const-string v0, "in Foreground"

    .line 392
    invoke-static {p1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$1;->this$0:Lio/rong/imlib/RongIMClient;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lio/rong/imlib/RongIMClient;->access$1700(Lio/rong/imlib/RongIMClient;Z)V

    .line 395
    :cond_0
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$1;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient;->access$1608(Lio/rong/imlib/RongIMClient;)I

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 1

    .line 411
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$1;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient;->access$1600(Lio/rong/imlib/RongIMClient;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const-string p1, "RongIMClient"

    const-string v0, "in Background"

    .line 412
    invoke-static {p1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$1;->this$0:Lio/rong/imlib/RongIMClient;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/rong/imlib/RongIMClient;->access$1700(Lio/rong/imlib/RongIMClient;Z)V

    .line 415
    :cond_0
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$1;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient;->access$1610(Lio/rong/imlib/RongIMClient;)I

    return-void
.end method
