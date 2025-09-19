.class Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 290
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;->this$0:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->access$800(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1$1;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
