.class Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$4;
.super Ljava/lang/Object;
.source "SerialPortDataCilent.java"

# interfaces
.implements Lcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->needPermissionTip(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V
    .locals 0

    .line 267
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$4;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Landroid/app/Dialog;)V
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$4;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->arlerTipShow:Z

    .line 271
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 272
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$4;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->onProfile()V

    .line 273
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$4$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$4$1;-><init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$4;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
