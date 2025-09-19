.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$11;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->delaySend(I)V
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

    .line 797
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$11;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 800
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$11;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2500(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$11;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2600(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 802
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$11;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "delaySend():6s\u540e\u91cd\u65b0\u53d1\u9001\u914d\u7f51\u534f\u8bae"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 803
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$11;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    :cond_1
    :goto_0
    return-void
.end method
