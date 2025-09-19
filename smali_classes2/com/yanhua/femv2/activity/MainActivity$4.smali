.class Lcom/yanhua/femv2/activity/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/MainActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;)V
    .locals 0

    .line 413
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3

    .line 416
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/MainActivity;->access$1002(Lcom/yanhua/femv2/activity/MainActivity;Z)Z

    .line 417
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    check-cast p2, Lcom/yanhua/femv2/support/UdpForFtp$LocalBinder;

    invoke-virtual {p2}, Lcom/yanhua/femv2/support/UdpForFtp$LocalBinder;->getService()Lcom/yanhua/femv2/support/UdpForFtp;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/MainActivity;->access$1102(Lcom/yanhua/femv2/activity/MainActivity;Lcom/yanhua/femv2/support/UdpForFtp;)Lcom/yanhua/femv2/support/UdpForFtp;

    .line 418
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/MainActivity;->access$1100(Lcom/yanhua/femv2/activity/MainActivity;)Lcom/yanhua/femv2/support/UdpForFtp;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/activity/MainActivity$4$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/MainActivity$4$1;-><init>(Lcom/yanhua/femv2/activity/MainActivity$4;)V

    const/16 v0, 0x1773

    const-string v1, ""

    const/16 v2, 0x2f59

    invoke-virtual {p1, v0, v1, v2, p2}, Lcom/yanhua/femv2/support/UdpForFtp;->startListener(ILjava/lang/String;ILcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 482
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/MainActivity;->access$1002(Lcom/yanhua/femv2/activity/MainActivity;Z)Z

    return-void
.end method
