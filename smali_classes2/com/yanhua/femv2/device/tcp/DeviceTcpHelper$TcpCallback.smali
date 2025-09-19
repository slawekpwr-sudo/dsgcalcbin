.class public interface abstract Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;
.super Ljava/lang/Object;
.source "DeviceTcpHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "TcpCallback"
.end annotation


# virtual methods
.method public abstract idle()V
.end method

.method public abstract resendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
.end method

.method public abstract tcpConnected()V
.end method

.method public abstract tcpDisconnected()V
.end method

.method public abstract tcpError(ILjava/lang/String;)V
.end method

.method public abstract tcpReceive([BI)V
.end method

.method public abstract tcpSendOk()V
.end method

.method public abstract tcpTimeout()V
.end method
