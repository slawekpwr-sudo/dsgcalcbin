.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;)V
    .locals 0

    .line 740
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 743
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$3000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1$1;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
