.class Lorg/zbus/rpc/RpcProcessor$MethodInstance;
.super Ljava/lang/Object;
.source "RpcProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/rpc/RpcProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MethodInstance"
.end annotation


# instance fields
.field public instance:Ljava/lang/Object;

.field public method:Ljava/lang/reflect/Method;

.field final synthetic this$0:Lorg/zbus/rpc/RpcProcessor;


# direct methods
.method public constructor <init>(Lorg/zbus/rpc/RpcProcessor;Ljava/lang/reflect/Method;Ljava/lang/Object;)V
    .locals 0

    .line 329
    iput-object p1, p0, Lorg/zbus/rpc/RpcProcessor$MethodInstance;->this$0:Lorg/zbus/rpc/RpcProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 330
    iput-object p2, p0, Lorg/zbus/rpc/RpcProcessor$MethodInstance;->method:Ljava/lang/reflect/Method;

    .line 331
    iput-object p3, p0, Lorg/zbus/rpc/RpcProcessor$MethodInstance;->instance:Ljava/lang/Object;

    return-void
.end method
