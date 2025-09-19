.class Lcom/yanhua/femv2/activity/BluetoothListActivity$2;
.super Ljava/lang/Object;
.source "BluetoothListActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/BluetoothListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$2;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "BluetoothListActivity"

    const-string v1, "startScanRunnable"

    .line 119
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$2;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->access$100(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    return-void
.end method
