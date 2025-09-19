.class public Lio/rong/imlib/ModuleManager;
.super Ljava/lang/Object;
.source "ModuleManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/ModuleManager$ConnectivityStateChangedListener;,
        Lio/rong/imlib/ModuleManager$MessageRouter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ModuleManager"

.field private static connectivityStateChangedListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/ModuleManager$ConnectivityStateChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private static messageRouters:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/ModuleManager$MessageRouter;",
            ">;"
        }
    .end annotation
.end field

.field private static rongCallClientInstance:Ljava/lang/Object;

.field private static sListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/rong/imlib/ModuleManager;->messageRouters:Ljava/util/ArrayList;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/rong/imlib/ModuleManager;->connectivityStateChangedListeners:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addConnectivityStateChangedListener(Lio/rong/imlib/ModuleManager$ConnectivityStateChangedListener;)V
    .locals 1

    .line 76
    sget-object v0, Lio/rong/imlib/ModuleManager;->connectivityStateChangedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static addMessageRouter(Lio/rong/imlib/ModuleManager$MessageRouter;)V
    .locals 1

    .line 80
    sget-object v0, Lio/rong/imlib/ModuleManager;->messageRouters:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static connectivityChanged(Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;)V
    .locals 2

    .line 70
    sget-object v0, Lio/rong/imlib/ModuleManager;->connectivityStateChangedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/ModuleManager$ConnectivityStateChangedListener;

    .line 71
    invoke-interface {v1, p0}, Lio/rong/imlib/ModuleManager$ConnectivityStateChangedListener;->onChanged(Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static getListener()Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;
    .locals 1

    .line 100
    sget-object v0, Lio/rong/imlib/ModuleManager;->sListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    return-object v0
.end method

.method static init(Landroid/content/Context;Lio/rong/imlib/IHandler;Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;)V
    .locals 7

    const-string v0, "ModuleManager"

    const-string v1, "init"

    .line 24
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    sput-object p2, Lio/rong/imlib/ModuleManager;->sListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    :try_start_0
    const-string v1, "io.rong.calllib.RongCallClient"

    .line 28
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    .line 29
    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Lio/rong/imlib/IHandler;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    aput-object p1, v2, v6

    .line 30
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lio/rong/imlib/ModuleManager;->rongCallClientInstance:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v1, "Can not find RongCallClient module."

    .line 32
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    :goto_0
    invoke-static {}, Lio/rong/imlib/location/RealTimeLocationManager;->getInstance()Lio/rong/imlib/location/RealTimeLocationManager;

    move-result-object v0

    invoke-virtual {v0, p0, p2, p1}, Lio/rong/imlib/location/RealTimeLocationManager;->init(Landroid/content/Context;Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;Lio/rong/imlib/IHandler;)V

    .line 36
    invoke-static {}, Lio/rong/imlib/cs/CustomServiceManager;->getInstance()Lio/rong/imlib/cs/CustomServiceManager;

    move-result-object v0

    invoke-virtual {v0, p0, p2, p1}, Lio/rong/imlib/cs/CustomServiceManager;->init(Landroid/content/Context;Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;Lio/rong/imlib/IHandler;)V

    return-void
.end method

.method public static removeConnectivityStateChangedListener(Lio/rong/imlib/ModuleManager$ConnectivityStateChangedListener;)V
    .locals 1

    .line 88
    sget-object v0, Lio/rong/imlib/ModuleManager;->connectivityStateChangedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public static removeMessageRouter(Lio/rong/imlib/ModuleManager$MessageRouter;)V
    .locals 1

    .line 84
    sget-object v0, Lio/rong/imlib/ModuleManager;->messageRouters:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method static routeMessage(Lio/rong/imlib/model/Message;IZI)Z
    .locals 2

    .line 61
    sget-object v0, Lio/rong/imlib/ModuleManager;->messageRouters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/ModuleManager$MessageRouter;

    .line 62
    invoke-interface {v1, p0, p1, p2, p3}, Lio/rong/imlib/ModuleManager$MessageRouter;->onReceived(Lio/rong/imlib/model/Message;IZI)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static unInit()V
    .locals 4

    .line 40
    sget-object v0, Lio/rong/imlib/ModuleManager;->rongCallClientInstance:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const-string v0, "io.rong.calllib.RongCallClient"

    const/4 v1, 0x0

    .line 43
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "unInit"

    .line 44
    move-object v3, v1

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x1

    .line 45
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 46
    sget-object v2, Lio/rong/imlib/ModuleManager;->rongCallClientInstance:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 54
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 52
    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception v0

    .line 50
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    goto :goto_0

    :catch_3
    move-exception v0

    .line 48
    invoke-virtual {v0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    .line 56
    :goto_0
    sput-object v1, Lio/rong/imlib/ModuleManager;->rongCallClientInstance:Ljava/lang/Object;

    :cond_0
    return-void
.end method
