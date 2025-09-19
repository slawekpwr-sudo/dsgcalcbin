.class Lcom/yanhua/femv2/device/business/Flow$DeviceUDP;
.super Ljava/lang/Object;
.source "Flow.java"

# interfaces
.implements Lcom/yanhua/femv2/device/notice/IDeviceUDP;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/business/Flow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DeviceUDP"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/Flow;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/Flow;)V
    .locals 0

    .line 253
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/Flow$DeviceUDP;->this$0:Lcom/yanhua/femv2/device/business/Flow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public closed()V
    .locals 0

    return-void
.end method

.method public message(Ljava/net/DatagramPacket;Z)V
    .locals 0

    return-void
.end method

.method public opened()V
    .locals 0

    return-void
.end method
