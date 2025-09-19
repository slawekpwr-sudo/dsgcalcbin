.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1$1;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;)V
    .locals 0

    .line 743
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1$1;->this$2:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 746
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1$1;->this$2:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->dismissProcessState()V

    .line 747
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1$1;->this$2:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1$1;->this$2:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v2, 0x7f1005c0

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2900(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Ljava/lang/String;I)V

    .line 748
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1$1;->this$2:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2602(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 749
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1$1;->this$2:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "runProgressBar(): \u8fde\u63a5\u8d85\u65f6\uff0c\u63d0\u793a\u5931\u8d25"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 750
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1$1;->this$2:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->readBtProfile()V

    return-void
.end method
