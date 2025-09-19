.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$14;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bleStatusChange(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 890
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$14;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 893
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$14;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1002(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 894
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$14;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->dismissProcessState()V

    .line 895
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$14;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$702(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 896
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$14;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "bleStatusChange():\u6570\u636e\u53d1\u9001\u5931\u8d25\uff0c\u91cd\u65b0\u8fde\u63a5\u63d0\u793a"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 897
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$14;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v1, 0x7f10007d

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Ljava/lang/String;I)V

    return-void
.end method
