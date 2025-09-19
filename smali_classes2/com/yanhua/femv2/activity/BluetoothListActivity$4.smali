.class Lcom/yanhua/femv2/activity/BluetoothListActivity$4;
.super Landroid/os/Handler;
.source "BluetoothListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/BluetoothListActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 148
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$4;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 152
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 153
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 154
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$4;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->access$400(Lcom/yanhua/femv2/activity/BluetoothListActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 155
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$4;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->access$100(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    :cond_0
    return-void
.end method
