.class Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$8;
.super Ljava/lang/Object;
.source "ConnectModeChoiceActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V
    .locals 0

    .line 330
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    .line 333
    sget-object p1, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->TAG:Ljava/lang/String;

    const-string v0, "onServiceConnected"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$502(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;Z)Z

    .line 335
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    check-cast p2, Lcom/yanhua/ble/Ble$LocalBinder;

    invoke-virtual {p2}, Lcom/yanhua/ble/Ble$LocalBinder;->getService()Lcom/yanhua/ble/Ble;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$602(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;Lcom/yanhua/ble/Ble;)Lcom/yanhua/ble/Ble;

    .line 336
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$600(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Lcom/yanhua/ble/Ble;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-virtual {p1, p2}, Lcom/yanhua/ble/Ble;->setCallback(Lcom/yanhua/ble/BleCallback;)V

    .line 337
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$400(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 342
    sget-object p1, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->TAG:Ljava/lang/String;

    const-string v0, "onServiceDisconnected"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$502(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;Z)Z

    return-void
.end method
