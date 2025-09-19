.class public Lio/rong/imkit/manager/InternalModuleManager;
.super Ljava/lang/Object;
.source "InternalModuleManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/manager/InternalModuleManager$SingletonHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "InternalModuleManager"

.field private static callModule:Lio/rong/imkit/manager/IExternalModule;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/manager/InternalModuleManager$1;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Lio/rong/imkit/manager/InternalModuleManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lio/rong/imkit/manager/InternalModuleManager;
    .locals 1

    .line 27
    sget-object v0, Lio/rong/imkit/manager/InternalModuleManager$SingletonHolder;->sInstance:Lio/rong/imkit/manager/InternalModuleManager;

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 4

    const-string v0, "InternalModuleManager"

    const-string v1, "init"

    .line 31
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    const-string v1, "io.rong.callkit.RongCallModule"

    .line 34
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 35
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    .line 36
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/manager/IExternalModule;

    sput-object v1, Lio/rong/imkit/manager/InternalModuleManager;->callModule:Lio/rong/imkit/manager/IExternalModule;

    .line 37
    sget-object v1, Lio/rong/imkit/manager/InternalModuleManager;->callModule:Lio/rong/imkit/manager/IExternalModule;

    invoke-interface {v1, p0}, Lio/rong/imkit/manager/IExternalModule;->onCreate(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "Can not find RongCallModule."

    .line 39
    invoke-static {v0, p0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public getExternalPlugins(Lio/rong/imlib/model/Conversation$ConversationType;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            ")",
            "Ljava/util/List<",
            "Lio/rong/imkit/plugin/IPluginModule;",
            ">;"
        }
    .end annotation

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 52
    sget-object v1, Lio/rong/imkit/manager/InternalModuleManager;->callModule:Lio/rong/imkit/manager/IExternalModule;

    if-eqz v1, :cond_1

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 53
    invoke-virtual {p1, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 54
    invoke-virtual {p1, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 55
    invoke-virtual {p1, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 56
    :cond_0
    sget-object v1, Lio/rong/imkit/manager/InternalModuleManager;->callModule:Lio/rong/imkit/manager/IExternalModule;

    invoke-interface {v1, p1}, Lio/rong/imkit/manager/IExternalModule;->getPlugins(Lio/rong/imlib/model/Conversation$ConversationType;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1
    return-object v0
.end method

.method public onConnected(Ljava/lang/String;)V
    .locals 2

    const-string v0, "InternalModuleManager"

    const-string v1, "onConnected"

    .line 62
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    sget-object v0, Lio/rong/imkit/manager/InternalModuleManager;->callModule:Lio/rong/imkit/manager/IExternalModule;

    if-eqz v0, :cond_0

    .line 64
    invoke-interface {v0, p1}, Lio/rong/imkit/manager/IExternalModule;->onConnected(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onInitialized(Ljava/lang/String;)V
    .locals 2

    const-string v0, "InternalModuleManager"

    const-string v1, "onInitialized"

    .line 44
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    sget-object v0, Lio/rong/imkit/manager/InternalModuleManager;->callModule:Lio/rong/imkit/manager/IExternalModule;

    if-eqz v0, :cond_0

    .line 46
    invoke-interface {v0, p1}, Lio/rong/imkit/manager/IExternalModule;->onInitialized(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onLoaded()V
    .locals 2

    const-string v0, "InternalModuleManager"

    const-string v1, "onLoaded"

    .line 69
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    sget-object v0, Lio/rong/imkit/manager/InternalModuleManager;->callModule:Lio/rong/imkit/manager/IExternalModule;

    if-eqz v0, :cond_0

    .line 71
    invoke-interface {v0}, Lio/rong/imkit/manager/IExternalModule;->onViewCreated()V

    :cond_0
    return-void
.end method
