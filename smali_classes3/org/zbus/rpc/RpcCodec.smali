.class public interface abstract Lorg/zbus/rpc/RpcCodec;
.super Ljava/lang/Object;
.source "RpcCodec.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/rpc/RpcCodec$Response;,
        Lorg/zbus/rpc/RpcCodec$Request;
    }
.end annotation


# virtual methods
.method public abstract convert(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation
.end method

.method public abstract decodeRequest(Lorg/zbus/net/http/Message;)Lorg/zbus/rpc/RpcCodec$Request;
.end method

.method public abstract decodeResponse(Lorg/zbus/net/http/Message;)Lorg/zbus/rpc/RpcCodec$Response;
.end method

.method public abstract encodeRequest(Lorg/zbus/rpc/RpcCodec$Request;)Lorg/zbus/net/http/Message;
.end method

.method public abstract encodeResponse(Lorg/zbus/rpc/RpcCodec$Response;)Lorg/zbus/net/http/Message;
.end method
