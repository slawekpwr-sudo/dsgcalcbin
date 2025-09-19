.class Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1$2;
.super Ljava/lang/Object;
.source "SerialPortDataCilent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1$2;->this$1:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1$2;->this$1:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;

    iget-object v0, v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$1;->this$0:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->access$000(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;)V

    return-void
.end method
