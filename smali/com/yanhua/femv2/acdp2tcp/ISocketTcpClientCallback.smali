.class public interface abstract Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;
.super Ljava/lang/Object;
.source "ISocketTcpClientCallback.java"


# virtual methods
.method public abstract error(ILjava/lang/String;)V
.end method

.method public abstract idle()V
.end method

.method public abstract receive([BI)V
.end method

.method public abstract resendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
.end method

.method public abstract sendOk(J)V
.end method

.method public abstract tcpConnected()V
.end method

.method public abstract tcpDisconnected()V
.end method

.method public abstract timeout(J)V
.end method
