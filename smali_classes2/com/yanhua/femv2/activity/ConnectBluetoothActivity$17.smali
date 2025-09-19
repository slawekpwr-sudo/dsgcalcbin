.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$17;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bleRecvData([B)V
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

    .line 1007
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$17;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1010
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$17;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->dismissProcessState()V

    return-void
.end method
