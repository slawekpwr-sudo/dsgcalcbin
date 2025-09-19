.class Lcom/yanhua/femv2/acdp2tcp/Controller$3;
.super Ljava/lang/Object;
.source "Controller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2tcp/Controller;->connect_ACDP2_SerialPort(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/acdp2tcp/Controller;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2tcp/Controller;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/Controller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 228
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->connect_ACDP2_SerialPort()V

    const-wide/16 v0, 0x1f4

    .line 229
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 230
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$3;->this$0:Lcom/yanhua/femv2/acdp2tcp/Controller;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->resend_ACDP2_SerialPort_data()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 232
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method
