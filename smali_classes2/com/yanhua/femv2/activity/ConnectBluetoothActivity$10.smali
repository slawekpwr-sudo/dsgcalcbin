.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->runProgressBar()V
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

    .line 733
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 737
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1500(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1400(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I

    move-result v0

    const/16 v1, 0x64

    if-ge v0, v1, :cond_1

    .line 738
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1408(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I

    .line 739
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1400(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I

    move-result v0

    if-lt v0, v1, :cond_0

    .line 740
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$3000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 757
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$3000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$2;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-wide/16 v0, 0x258

    .line 764
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 767
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 768
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1402(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;I)I

    .line 769
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->progressBar:Landroid/widget/ProgressBar;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1400(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_1
    return-void
.end method
