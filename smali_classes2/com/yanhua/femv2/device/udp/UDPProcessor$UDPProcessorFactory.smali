.class public Lcom/yanhua/femv2/device/udp/UDPProcessor$UDPProcessorFactory;
.super Ljava/lang/Object;
.source "UDPProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/udp/UDPProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UDPProcessorFactory"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 461
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create()Lcom/yanhua/femv2/device/udp/UDPProcessor;
    .locals 2

    .line 463
    new-instance v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;-><init>(Lcom/yanhua/femv2/device/udp/UDPProcessor$1;)V

    return-object v0
.end method
