.class Lorg/zbus/kit/pool/impl/CommonsPool2$Commons2PoolFactory;
.super Lorg/apache/commons/pool2/BasePooledObjectFactory;
.source "CommonsPool2Factory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/kit/pool/impl/CommonsPool2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Commons2PoolFactory"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/pool2/BasePooledObjectFactory<",
        "TT;>;"
    }
.end annotation


# instance fields
.field support:Lorg/zbus/kit/pool/ObjectFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/zbus/kit/pool/ObjectFactory<",
            "TT;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/zbus/kit/pool/impl/CommonsPool2;


# direct methods
.method public constructor <init>(Lorg/zbus/kit/pool/impl/CommonsPool2;Lorg/zbus/kit/pool/ObjectFactory;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/kit/pool/ObjectFactory<",
            "TT;>;)V"
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lorg/zbus/kit/pool/impl/CommonsPool2$Commons2PoolFactory;->this$0:Lorg/zbus/kit/pool/impl/CommonsPool2;

    invoke-direct {p0}, Lorg/apache/commons/pool2/BasePooledObjectFactory;-><init>()V

    .line 84
    iput-object p2, p0, Lorg/zbus/kit/pool/impl/CommonsPool2$Commons2PoolFactory;->support:Lorg/zbus/kit/pool/ObjectFactory;

    return-void
.end method


# virtual methods
.method public create()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/CommonsPool2$Commons2PoolFactory;->support:Lorg/zbus/kit/pool/ObjectFactory;

    invoke-interface {v0}, Lorg/zbus/kit/pool/ObjectFactory;->createObject()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public destroyObject(Lorg/apache/commons/pool2/PooledObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/PooledObject<",
            "TT;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 99
    invoke-interface {p1}, Lorg/apache/commons/pool2/PooledObject;->getObject()Ljava/lang/Object;

    move-result-object p1

    .line 100
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/CommonsPool2$Commons2PoolFactory;->support:Lorg/zbus/kit/pool/ObjectFactory;

    invoke-interface {v0, p1}, Lorg/zbus/kit/pool/ObjectFactory;->destroyObject(Ljava/lang/Object;)V

    return-void
.end method

.method public validateObject(Lorg/apache/commons/pool2/PooledObject;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/PooledObject<",
            "TT;>;)Z"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lorg/zbus/kit/pool/impl/CommonsPool2$Commons2PoolFactory;->support:Lorg/zbus/kit/pool/ObjectFactory;

    invoke-interface {p1}, Lorg/apache/commons/pool2/PooledObject;->getObject()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/zbus/kit/pool/ObjectFactory;->validateObject(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public wrap(Ljava/lang/Object;)Lorg/apache/commons/pool2/PooledObject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lorg/apache/commons/pool2/PooledObject<",
            "TT;>;"
        }
    .end annotation

    .line 94
    new-instance v0, Lorg/apache/commons/pool2/impl/DefaultPooledObject;

    invoke-direct {v0, p1}, Lorg/apache/commons/pool2/impl/DefaultPooledObject;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
