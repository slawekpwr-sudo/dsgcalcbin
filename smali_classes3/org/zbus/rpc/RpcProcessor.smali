.class public Lorg/zbus/rpc/RpcProcessor;
.super Ljava/lang/Object;
.source "RpcProcessor.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageProcessor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/rpc/RpcProcessor$MethodInstance;
    }
.end annotation


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private codec:Lorg/zbus/rpc/RpcCodec;

.field private methods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/rpc/RpcProcessor$MethodInstance;",
            ">;"
        }
    .end annotation
.end field

.field private object2Methods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/zbus/rpc/RpcMethod;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lorg/zbus/rpc/RpcProcessor;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/rpc/RpcProcessor;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lorg/zbus/rpc/JsonRpcCodec;

    invoke-direct {v0}, Lorg/zbus/rpc/JsonRpcCodec;-><init>()V

    iput-object v0, p0, Lorg/zbus/rpc/RpcProcessor;->codec:Lorg/zbus/rpc/RpcCodec;

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/rpc/RpcProcessor;->object2Methods:Ljava/util/Map;

    return-void
.end method

.method public varargs constructor <init>([Ljava/lang/Object;)V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lorg/zbus/rpc/JsonRpcCodec;

    invoke-direct {v0}, Lorg/zbus/rpc/JsonRpcCodec;-><init>()V

    iput-object v0, p0, Lorg/zbus/rpc/RpcProcessor;->codec:Lorg/zbus/rpc/RpcCodec;

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/rpc/RpcProcessor;->object2Methods:Ljava/util/Map;

    .line 54
    invoke-virtual {p0, p1}, Lorg/zbus/rpc/RpcProcessor;->addModule([Ljava/lang/Object;)V

    return-void
.end method

.method private addMoudleInfo(Ljava/lang/Object;)V
    .locals 12

    .line 89
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    .line 90
    iget-object v1, p0, Lorg/zbus/rpc/RpcProcessor;->object2Methods:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 93
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, ""

    .line 94
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3}, Lorg/zbus/rpc/RpcProcessor;->getAllInterfaces(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Class;

    .line 96
    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    invoke-virtual {v4}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 99
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p1

    .line 103
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 104
    iget-object v4, p0, Lorg/zbus/rpc/RpcProcessor;->object2Methods:Ljava/util/Map;

    invoke-interface {v4, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    array-length v0, p1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v0, :cond_5

    aget-object v6, p1, v5

    .line 106
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    .line 107
    const-class v8, Lorg/zbus/rpc/Remote;

    invoke-virtual {v6, v8}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    check-cast v8, Lorg/zbus/rpc/Remote;

    if-eqz v8, :cond_3

    .line 109
    invoke-interface {v8}, Lorg/zbus/rpc/Remote;->id()Ljava/lang/String;

    move-result-object v7

    .line 110
    invoke-interface {v8}, Lorg/zbus/rpc/Remote;->exclude()Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_3

    .line 111
    :cond_2
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 112
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    .line 115
    :cond_3
    new-instance v8, Lorg/zbus/rpc/RpcMethod;

    invoke-direct {v8}, Lorg/zbus/rpc/RpcMethod;-><init>()V

    .line 116
    invoke-virtual {v8, v1}, Lorg/zbus/rpc/RpcMethod;->setModules(Ljava/util/List;)V

    .line 117
    invoke-virtual {v8, v7}, Lorg/zbus/rpc/RpcMethod;->setName(Ljava/lang/String;)V

    .line 118
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Lorg/zbus/rpc/RpcMethod;->setReturnType(Ljava/lang/String;)V

    .line 119
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 120
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v9, v6

    const/4 v10, 0x0

    :goto_2
    if-ge v10, v9, :cond_4

    aget-object v11, v6, v10

    .line 121
    invoke-virtual {v11}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 123
    :cond_4
    invoke-virtual {v8, v7}, Lorg/zbus/rpc/RpcMethod;->setParamTypes(Ljava/util/List;)V

    .line 124
    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method

.method private checkParamTypes(Lorg/zbus/rpc/RpcProcessor$MethodInstance;Lorg/zbus/rpc/RpcCodec$Request;)V
    .locals 9

    .line 257
    iget-object v0, p1, Lorg/zbus/rpc/RpcProcessor$MethodInstance;->method:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    .line 259
    array-length v1, v0

    invoke-virtual {p2}, Lorg/zbus/rpc/RpcCodec$Request;->getParams()[Ljava/lang/Object;

    move-result-object v2

    array-length v2, v2

    if-eq v1, v2, :cond_4

    const-string v1, ""

    const/4 v2, 0x0

    move-object v4, v1

    const/4 v3, 0x0

    .line 261
    :goto_0
    array-length v5, v0

    const-string v6, ", "

    const/4 v7, 0x1

    if-ge v3, v5, :cond_1

    .line 262
    aget-object v5, v0, v3

    .line 263
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 264
    array-length v5, v0

    sub-int/2addr v5, v7

    if-ge v3, v5, :cond_0

    .line 265
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 268
    :cond_1
    invoke-virtual {p2}, Lorg/zbus/rpc/RpcCodec$Request;->getParams()[Ljava/lang/Object;

    move-result-object p2

    const/4 v0, 0x0

    .line 270
    :goto_1
    array-length v3, p2

    if-ge v0, v3, :cond_3

    .line 271
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p2, v0

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 272
    array-length v3, p2

    sub-int/2addr v3, v7

    if-ge v0, v3, :cond_2

    .line 273
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    const/4 p2, 0x4

    new-array p2, p2, [Ljava/lang/Object;

    .line 276
    iget-object v0, p1, Lorg/zbus/rpc/RpcProcessor$MethodInstance;->method:Ljava/lang/reflect/Method;

    .line 277
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, v2

    aput-object v4, p2, v7

    const/4 v0, 0x2

    iget-object p1, p1, Lorg/zbus/rpc/RpcProcessor$MethodInstance;->method:Ljava/lang/reflect/Method;

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v0

    const/4 p1, 0x3

    aput-object v1, p2, p1

    const-string p1, "Method:%s(%s), called with %s(%s)"

    .line 276
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 278
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_4
    return-void
.end method

.method private findMethod(Lorg/zbus/rpc/RpcCodec$Request;)Lorg/zbus/rpc/RpcProcessor$MethodInstance;
    .locals 7

    .line 235
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Request;->getParamTypes()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, ""

    if-eqz v0, :cond_1

    .line 236
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Request;->getParamTypes()[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    move-object v4, v2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v3, :cond_0

    aget-object v5, v0, v2

    .line 237
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    move-object v2, v4

    .line 240
    :cond_1
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Request;->getModule()Ljava/lang/String;

    move-result-object v0

    .line 241
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Request;->getMethod()Ljava/lang/String;

    move-result-object p1

    .line 242
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 243
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 244
    iget-object v4, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 245
    iget-object p1, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/rpc/RpcProcessor$MethodInstance;

    return-object p1

    .line 247
    :cond_2
    iget-object v2, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 248
    iget-object p1, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/rpc/RpcProcessor$MethodInstance;

    return-object p1

    :cond_3
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const/4 v0, 0x1

    aput-object p1, v2, v0

    const-string p1, "%s:%s not found, module may not set, or wrong"

    .line 250
    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 251
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static getAllInterfaces(Ljava/lang/Class;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    if-eqz p0, :cond_0

    .line 64
    invoke-virtual {p0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 65
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private initCommandTable(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 13

    const-string v0, "\t"

    const-string v1, "register "

    const-string v2, ":"

    .line 152
    invoke-direct {p0, p2}, Lorg/zbus/rpc/RpcProcessor;->addMoudleInfo(Ljava/lang/Object;)V

    .line 155
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    .line 156
    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_5

    aget-object v7, v3, v6

    .line 157
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v8

    const-class v9, Ljava/lang/Object;

    if-ne v8, v9, :cond_0

    goto/16 :goto_3

    .line 159
    :cond_0
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    .line 160
    const-class v9, Lorg/zbus/rpc/Remote;

    invoke-virtual {v7, v9}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v9

    check-cast v9, Lorg/zbus/rpc/Remote;

    if-eqz v9, :cond_2

    .line 162
    invoke-interface {v9}, Lorg/zbus/rpc/Remote;->id()Ljava/lang/String;

    move-result-object v8

    .line 163
    invoke-interface {v9}, Lorg/zbus/rpc/Remote;->exclude()Z

    move-result v9

    if-eqz v9, :cond_1

    goto/16 :goto_3

    :cond_1
    const-string v9, ""

    .line 164
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 165
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    .line 170
    :cond_2
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 171
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v11, 0x0

    .line 172
    :goto_1
    array-length v12, v9

    if-ge v11, v12, :cond_3

    .line 173
    aget-object v12, v9, v11

    invoke-virtual {v12}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 175
    :cond_3
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 176
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 177
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 178
    iget-object v10, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    invoke-interface {v10, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 179
    sget-object v10, Lorg/zbus/rpc/RpcProcessor;->log:Lorg/zbus/kit/log/Logger;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " duplicated"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/zbus/kit/log/Logger;->debug(Ljava/lang/String;)V

    goto :goto_2

    .line 181
    :cond_4
    sget-object v10, Lorg/zbus/rpc/RpcProcessor;->log:Lorg/zbus/kit/log/Logger;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/zbus/kit/log/Logger;->debug(Ljava/lang/String;)V

    .line 182
    sget-object v10, Lorg/zbus/rpc/RpcProcessor;->log:Lorg/zbus/kit/log/Logger;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/zbus/kit/log/Logger;->debug(Ljava/lang/String;)V

    :goto_2
    const/4 v10, 0x1

    .line 184
    invoke-virtual {v7, v10}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 185
    new-instance v10, Lorg/zbus/rpc/RpcProcessor$MethodInstance;

    invoke-direct {v10, p0, v7, p2}, Lorg/zbus/rpc/RpcProcessor$MethodInstance;-><init>(Lorg/zbus/rpc/RpcProcessor;Ljava/lang/reflect/Method;Ljava/lang/Object;)V

    .line 186
    iget-object v7, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    invoke-interface {v7, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    iget-object v7, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    invoke-interface {v7, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception p1

    .line 190
    sget-object p2, Lorg/zbus/rpc/RpcProcessor;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    return-void
.end method

.method private static isBlank(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 228
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, ""

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private removeCommandTable(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 9

    const-string v0, ":"

    .line 195
    invoke-direct {p0, p2}, Lorg/zbus/rpc/RpcProcessor;->removeMoudleInfo(Ljava/lang/Object;)V

    .line 198
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p2

    .line 199
    array-length v1, p2

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p2, v3

    .line 200
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    .line 201
    const-class v6, Lorg/zbus/rpc/Remote;

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v6

    check-cast v6, Lorg/zbus/rpc/Remote;

    if-eqz v6, :cond_1

    .line 203
    invoke-interface {v6}, Lorg/zbus/rpc/Remote;->id()Ljava/lang/String;

    move-result-object v5

    .line 204
    invoke-interface {v6}, Lorg/zbus/rpc/Remote;->exclude()Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_2

    :cond_0
    const-string v6, ""

    .line 205
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 206
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    .line 211
    :cond_1
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    .line 212
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x0

    .line 213
    :goto_1
    array-length v8, v4

    if-ge v7, v8, :cond_2

    .line 214
    aget-object v8, v4, v7

    invoke-virtual {v8}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 216
    :cond_2
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 217
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 218
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 219
    iget-object v6, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    iget-object v4, p0, Lorg/zbus/rpc/RpcProcessor;->methods:Ljava/util/Map;

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 223
    sget-object p2, Lorg/zbus/rpc/RpcProcessor;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    return-void
.end method

.method private removeMoudleInfo(Ljava/lang/Object;)V
    .locals 1

    .line 129
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p1

    .line 130
    iget-object v0, p0, Lorg/zbus/rpc/RpcProcessor;->object2Methods:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public varargs addModule(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 3

    .line 83
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p2, v1

    .line 84
    invoke-direct {p0, p1, v2}, Lorg/zbus/rpc/RpcProcessor;->initCommandTable(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public varargs addModule([Ljava/lang/Object;)V
    .locals 9

    .line 71
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 72
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v4}, Lorg/zbus/rpc/RpcProcessor;->getAllInterfaces(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Class;

    .line 73
    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    new-array v8, v6, [Ljava/lang/Object;

    aput-object v3, v8, v1

    invoke-virtual {p0, v7, v8}, Lorg/zbus/rpc/RpcProcessor;->addModule(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 74
    invoke-virtual {v5}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v5

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v3, v6, v1

    invoke-virtual {p0, v5, v6}, Lorg/zbus/rpc/RpcProcessor;->addModule(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-array v4, v6, [Ljava/lang/Object;

    aput-object v3, v4, v1

    const-string v5, ""

    .line 76
    invoke-virtual {p0, v5, v4}, Lorg/zbus/rpc/RpcProcessor;->addModule(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 77
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v3, v5, v1

    invoke-virtual {p0, v4, v5}, Lorg/zbus/rpc/RpcProcessor;->addModule(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 78
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v3, v5, v1

    invoke-virtual {p0, v4, v5}, Lorg/zbus/rpc/RpcProcessor;->addModule(Ljava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public codec(Lorg/zbus/rpc/RpcCodec;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lorg/zbus/rpc/RpcProcessor;->codec:Lorg/zbus/rpc/RpcCodec;

    return-void
.end method

.method public getCodec()Lorg/zbus/rpc/RpcCodec;
    .locals 1

    .line 336
    iget-object v0, p0, Lorg/zbus/rpc/RpcProcessor;->codec:Lorg/zbus/rpc/RpcCodec;

    return-object v0
.end method

.method public process(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;
    .locals 11

    .line 283
    new-instance v0, Lorg/zbus/rpc/RpcCodec$Response;

    invoke-direct {v0}, Lorg/zbus/rpc/RpcCodec$Response;-><init>()V

    .line 285
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x1f4

    .line 288
    :try_start_0
    iget-object v3, p0, Lorg/zbus/rpc/RpcProcessor;->codec:Lorg/zbus/rpc/RpcCodec;

    invoke-interface {v3, p1}, Lorg/zbus/rpc/RpcCodec;->decodeRequest(Lorg/zbus/net/http/Message;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object v3

    .line 289
    invoke-static {v3}, Lorg/zbus/rpc/RpcCodec$Request;->normalize(Lorg/zbus/rpc/RpcCodec$Request;)V

    .line 290
    invoke-virtual {v3}, Lorg/zbus/rpc/RpcCodec$Request;->getMethod()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/zbus/rpc/RpcProcessor;->isBlank(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 291
    iget-object v3, p0, Lorg/zbus/rpc/RpcProcessor;->object2Methods:Ljava/util/Map;

    goto :goto_1

    .line 293
    :cond_0
    invoke-direct {p0, v3}, Lorg/zbus/rpc/RpcProcessor;->findMethod(Lorg/zbus/rpc/RpcCodec$Request;)Lorg/zbus/rpc/RpcProcessor$MethodInstance;

    move-result-object v4

    .line 294
    invoke-direct {p0, v4, v3}, Lorg/zbus/rpc/RpcProcessor;->checkParamTypes(Lorg/zbus/rpc/RpcProcessor$MethodInstance;Lorg/zbus/rpc/RpcCodec$Request;)V

    .line 296
    iget-object v5, v4, Lorg/zbus/rpc/RpcProcessor$MethodInstance;->method:Ljava/lang/reflect/Method;

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 297
    array-length v6, v5

    new-array v6, v6, [Ljava/lang/Object;

    .line 298
    invoke-virtual {v3}, Lorg/zbus/rpc/RpcCodec$Request;->getParams()[Ljava/lang/Object;

    move-result-object v3

    const/4 v7, 0x0

    .line 299
    :goto_0
    array-length v8, v5

    if-ge v7, v8, :cond_1

    .line 300
    iget-object v8, p0, Lorg/zbus/rpc/RpcProcessor;->codec:Lorg/zbus/rpc/RpcCodec;

    aget-object v9, v3, v7

    aget-object v10, v5, v7

    invoke-interface {v8, v9, v10}, Lorg/zbus/rpc/RpcCodec;->convert(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    aput-object v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 302
    :cond_1
    iget-object v3, v4, Lorg/zbus/rpc/RpcProcessor$MethodInstance;->method:Ljava/lang/reflect/Method;

    iget-object v4, v4, Lorg/zbus/rpc/RpcProcessor$MethodInstance;->instance:Ljava/lang/Object;

    invoke-virtual {v3, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 304
    :goto_1
    invoke-virtual {v0, v3}, Lorg/zbus/rpc/RpcCodec$Response;->setResult(Ljava/lang/Object;)V

    .line 305
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getEncoding()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/zbus/rpc/RpcCodec$Response;->setEncoding(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0xc8

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 311
    invoke-virtual {v0, p1}, Lorg/zbus/rpc/RpcCodec$Response;->setError(Ljava/lang/Throwable;)V

    goto :goto_2

    :catch_0
    move-exception p1

    .line 308
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/zbus/rpc/RpcCodec$Response;->setError(Ljava/lang/Throwable;)V

    .line 315
    :goto_2
    :try_start_1
    iget-object p1, p0, Lorg/zbus/rpc/RpcProcessor;->codec:Lorg/zbus/rpc/RpcCodec;

    invoke-interface {p1, v0}, Lorg/zbus/rpc/RpcCodec;->encodeResponse(Lorg/zbus/rpc/RpcCodec$Response;)Lorg/zbus/net/http/Message;

    move-result-object p1

    .line 316
    invoke-virtual {p1, v1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    .line 317
    invoke-virtual {p1, v2}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p1

    :catchall_1
    move-exception p1

    .line 320
    sget-object v0, Lorg/zbus/rpc/RpcProcessor;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public varargs removeModule(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 3

    .line 146
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p2, v1

    .line 147
    invoke-direct {p0, p1, v2}, Lorg/zbus/rpc/RpcProcessor;->removeCommandTable(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public varargs removeModule([Ljava/lang/Object;)V
    .locals 9

    .line 134
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 135
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v4}, Lorg/zbus/rpc/RpcProcessor;->getAllInterfaces(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Class;

    .line 136
    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    new-array v8, v6, [Ljava/lang/Object;

    aput-object v3, v8, v1

    invoke-virtual {p0, v7, v8}, Lorg/zbus/rpc/RpcProcessor;->removeModule(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 137
    invoke-virtual {v5}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v5

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v3, v6, v1

    invoke-virtual {p0, v5, v6}, Lorg/zbus/rpc/RpcProcessor;->removeModule(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-array v4, v6, [Ljava/lang/Object;

    aput-object v3, v4, v1

    const-string v5, ""

    .line 139
    invoke-virtual {p0, v5, v4}, Lorg/zbus/rpc/RpcProcessor;->removeModule(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 140
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v3, v5, v1

    invoke-virtual {p0, v4, v5}, Lorg/zbus/rpc/RpcProcessor;->removeModule(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 141
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v3, v5, v1

    invoke-virtual {p0, v4, v5}, Lorg/zbus/rpc/RpcProcessor;->removeModule(Ljava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setCodec(Lorg/zbus/rpc/RpcCodec;)V
    .locals 0

    .line 340
    iput-object p1, p0, Lorg/zbus/rpc/RpcProcessor;->codec:Lorg/zbus/rpc/RpcCodec;

    return-void
.end method
