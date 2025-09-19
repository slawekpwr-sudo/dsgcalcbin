.class public Lorg/zbus/rpc/JsonRpcCodec;
.super Ljava/lang/Object;
.source "JsonRpcCodec.java"

# interfaces
.implements Lorg/zbus/rpc/RpcCodec;


# static fields
.field private static final DEFAULT_ENCODING:Ljava/lang/String; = "UTF-8"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final varargs toJSONBytes(Ljava/lang/Object;Ljava/lang/String;[Lcom/alibaba/fastjson/serializer/SerializerFeature;)[B
    .locals 6

    .line 129
    new-instance v0, Lcom/alibaba/fastjson/serializer/SerializeWriter;

    invoke-direct {v0}, Lcom/alibaba/fastjson/serializer/SerializeWriter;-><init>()V

    .line 132
    :try_start_0
    new-instance v1, Lcom/alibaba/fastjson/serializer/JSONSerializer;

    invoke-direct {v1, v0}, Lcom/alibaba/fastjson/serializer/JSONSerializer;-><init>(Lcom/alibaba/fastjson/serializer/SerializeWriter;)V

    .line 133
    array-length v2, p2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p2, v3

    const/4 v5, 0x1

    .line 134
    invoke-virtual {v1, v4, v5}, Lcom/alibaba/fastjson/serializer/JSONSerializer;->config(Lcom/alibaba/fastjson/serializer/SerializerFeature;Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 137
    :cond_0
    invoke-virtual {v1, p0}, Lcom/alibaba/fastjson/serializer/JSONSerializer;->write(Ljava/lang/Object;)V

    .line 139
    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/serializer/SerializeWriter;->toBytes(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    invoke-virtual {v0}, Lcom/alibaba/fastjson/serializer/SerializeWriter;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lcom/alibaba/fastjson/serializer/SerializeWriter;->close()V

    throw p0
.end method


# virtual methods
.method public convert(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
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

    .line 60
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "java.lang.Class"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    .line 62
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    return-object p1

    .line 64
    :cond_0
    invoke-static {p1, p2}, Lcom/alibaba/fastjson/util/TypeUtils;->castToJavaBean(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public decodeRequest(Lorg/zbus/net/http/Message;)Lorg/zbus/rpc/RpcCodec$Request;
    .locals 1

    .line 49
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getEncoding()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "UTF-8"

    .line 53
    :cond_0
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->getBodyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 54
    const-class v0, Lorg/zbus/rpc/RpcCodec$Request;

    invoke-static {p1, v0}, Lcom/alibaba/fastjson/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/rpc/RpcCodec$Request;

    .line 55
    invoke-static {p1}, Lorg/zbus/rpc/RpcCodec$Request;->normalize(Lorg/zbus/rpc/RpcCodec$Request;)V

    return-object p1
.end method

.method public decodeResponse(Lorg/zbus/net/http/Message;)Lorg/zbus/rpc/RpcCodec$Response;
    .locals 4

    .line 88
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getEncoding()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "UTF-8"

    .line 92
    :cond_0
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->getBodyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 95
    :try_start_0
    const-class v1, Lorg/zbus/rpc/RpcCodec$Response;

    invoke-static {v0, v1}, Lcom/alibaba/fastjson/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/rpc/RpcCodec$Response;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 97
    :catch_0
    new-instance v1, Lorg/zbus/rpc/RpcCodec$Response;

    invoke-direct {v1}, Lorg/zbus/rpc/RpcCodec$Response;-><init>()V

    :try_start_1
    const-string v2, "@type"

    const-string v3, "unknown-class"

    .line 100
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-static {v0}, Lcom/alibaba/fastjson/JSON;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz p1, :cond_5

    const-string v0, "stackTrace"

    .line 112
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 113
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 114
    :cond_1
    new-instance v1, Lorg/zbus/rpc/RpcException;

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_0
    const-string v0, "error"

    .line 116
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 117
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_3

    goto :goto_1

    .line 118
    :cond_3
    new-instance v1, Lorg/zbus/rpc/RpcException;

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_1
    const-string v0, "result"

    .line 120
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/zbus/rpc/RpcCodec$Response;->setResult(Ljava/lang/Object;)V

    :cond_5
    :goto_2
    return-object v1

    :catch_1
    nop

    .line 104
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->isStatus200()Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "JSON format invalid: "

    goto :goto_3

    :cond_6
    const-string p1, ""

    .line 107
    :goto_3
    new-instance v1, Lorg/zbus/rpc/RpcException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public encodeRequest(Lorg/zbus/rpc/RpcCodec$Request;)Lorg/zbus/net/http/Message;
    .locals 5

    .line 39
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 40
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Request;->getEncoding()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, "UTF-8"

    :cond_0
    const/4 v2, 0x2

    new-array v2, v2, [Lcom/alibaba/fastjson/serializer/SerializerFeature;

    const/4 v3, 0x0

    .line 42
    sget-object v4, Lcom/alibaba/fastjson/serializer/SerializerFeature;->WriteMapNullValue:Lcom/alibaba/fastjson/serializer/SerializerFeature;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Lcom/alibaba/fastjson/serializer/SerializerFeature;->WriteClassName:Lcom/alibaba/fastjson/serializer/SerializerFeature;

    aput-object v4, v2, v3

    invoke-static {p1, v1, v2}, Lorg/zbus/rpc/JsonRpcCodec;->toJSONBytes(Ljava/lang/Object;Ljava/lang/String;[Lcom/alibaba/fastjson/serializer/SerializerFeature;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    return-object v0
.end method

.method public encodeResponse(Lorg/zbus/rpc/RpcCodec$Response;)Lorg/zbus/net/http/Message;
    .locals 5

    .line 68
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "200"

    .line 69
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 70
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Response;->getError()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 71
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Response;->getError()Ljava/lang/Throwable;

    move-result-object v1

    .line 72
    instance-of v1, v1, Ljava/lang/IllegalArgumentException;

    if-eqz v1, :cond_0

    const-string v1, "400"

    .line 73
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    goto :goto_0

    :cond_0
    const-string v1, "500"

    .line 75
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 78
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Response;->getEncoding()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, "UTF-8"

    :cond_2
    const/4 v2, 0x2

    new-array v2, v2, [Lcom/alibaba/fastjson/serializer/SerializerFeature;

    const/4 v3, 0x0

    .line 80
    sget-object v4, Lcom/alibaba/fastjson/serializer/SerializerFeature;->WriteMapNullValue:Lcom/alibaba/fastjson/serializer/SerializerFeature;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Lcom/alibaba/fastjson/serializer/SerializerFeature;->WriteClassName:Lcom/alibaba/fastjson/serializer/SerializerFeature;

    aput-object v4, v2, v3

    invoke-static {p1, v1, v2}, Lorg/zbus/rpc/JsonRpcCodec;->toJSONBytes(Ljava/lang/Object;Ljava/lang/String;[Lcom/alibaba/fastjson/serializer/SerializerFeature;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    return-object v0
.end method
