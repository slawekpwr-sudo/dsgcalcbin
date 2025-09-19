.class public interface abstract Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;
.super Ljava/lang/Object;
.source "UdpForFtp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/support/UdpForFtp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IUdpForFtpCallback"
.end annotation


# virtual methods
.method public abstract onError(Ljava/lang/String;)V
.end method

.method public abstract onRecvData([BILjava/net/InetAddress;I)V
.end method

.method public abstract onSendData([BLjava/net/InetAddress;I)V
.end method
