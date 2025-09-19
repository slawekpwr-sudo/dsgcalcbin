.class public Lio/rong/imkit/RongExtensionManager;
.super Ljava/lang/Object;
.source "RongExtensionManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/RongExtensionManager$SingletonHolder;
    }
.end annotation


# static fields
.field private static final DEFAULT_BQMM:Ljava/lang/String; = "com.melink.bqmmplugin.rc.BQMMExtensionModule"

.field private static final DEFAULT_REDPACKET:Ljava/lang/String; = "com.jrmf360.rylib.modules.JrmfExtensionModule"

.field private static final TAG:Ljava/lang/String; = "RongExtensionManager"

.field private static mAppKey:Ljava/lang/String;

.field private static mExtModules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/IExtensionModule;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 6

    const-string v0, "add module "

    const-string v1, "RongExtensionManager"

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    sget-object v2, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "com.jrmf360.rylib.modules.JrmfExtensionModule"

    .line 26
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Class;

    .line 27
    invoke-virtual {v3, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    .line 28
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/IExtensionModule;

    .line 29
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    sget-object v4, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 31
    sget-object v4, Lio/rong/imkit/RongExtensionManager;->mAppKey:Ljava/lang/String;

    invoke-interface {v3, v4}, Lio/rong/imkit/IExtensionModule;->onInit(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v3, "Can\'t find com.jrmf360.rylib.modules.JrmfExtensionModule"

    .line 33
    invoke-static {v1, v3}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    :try_start_1
    const-string v3, "com.melink.bqmmplugin.rc.BQMMExtensionModule"

    .line 37
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Class;

    .line 38
    invoke-virtual {v3, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    .line 39
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/IExtensionModule;

    .line 40
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 42
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mAppKey:Ljava/lang/String;

    invoke-interface {v2, v0}, Lio/rong/imkit/IExtensionModule;->onInit(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    const-string v0, "Can\'t find com.melink.bqmmplugin.rc.BQMMExtensionModule"

    .line 44
    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_1
    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/RongExtensionManager$1;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Lio/rong/imkit/RongExtensionManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lio/rong/imkit/RongExtensionManager;
    .locals 1

    .line 54
    sget-object v0, Lio/rong/imkit/RongExtensionManager$SingletonHolder;->sInstance:Lio/rong/imkit/RongExtensionManager;

    return-object v0
.end method

.method static init(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const-string v0, "RongExtensionManager"

    const-string v1, "init"

    .line 64
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    invoke-static {p0}, Lio/rong/imkit/emoticon/AndroidEmoji;->init(Landroid/content/Context;)V

    .line 67
    invoke-static {p0}, Lio/rong/imkit/utilities/RongUtils;->init(Landroid/content/Context;)V

    .line 68
    sput-object p1, Lio/rong/imkit/RongExtensionManager;->mAppKey:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method connect(Ljava/lang/String;)V
    .locals 2

    .line 140
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/IExtensionModule;

    .line 141
    invoke-interface {v1, p1}, Lio/rong/imkit/IExtensionModule;->onConnect(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method disconnect()V
    .locals 2

    .line 149
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 152
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/IExtensionModule;

    .line 153
    invoke-interface {v1}, Lio/rong/imkit/IExtensionModule;->onDisconnect()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getExtensionModules()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imkit/IExtensionModule;",
            ">;"
        }
    .end annotation

    .line 131
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    return-object v0
.end method

.method onReceivedMessage(Lio/rong/imlib/model/Message;)V
    .locals 2

    .line 164
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/IExtensionModule;

    .line 165
    invoke-interface {v1, p1}, Lio/rong/imkit/IExtensionModule;->onReceivedMessage(Lio/rong/imlib/model/Message;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public registerExtensionModule(Lio/rong/imkit/IExtensionModule;)V
    .locals 3

    .line 83
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    const-string v1, "RongExtensionManager"

    if-nez v0, :cond_0

    const-string p1, "Not init in the main process."

    .line 84
    invoke-static {v1, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    if-eqz p1, :cond_4

    .line 87
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 91
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerExtensionModule "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/IExtensionModule;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "com.jrmf360.rylib.modules.JrmfExtensionModule"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/IExtensionModule;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "com.melink.bqmmplugin.rc.BQMMExtensionModule"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 94
    :cond_2
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_0

    .line 96
    :cond_3
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    :goto_0
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mAppKey:Ljava/lang/String;

    invoke-interface {p1, v0}, Lio/rong/imkit/IExtensionModule;->onInit(Ljava/lang/String;)V

    return-void

    :cond_4
    :goto_1
    const-string p1, "Illegal extensionModule."

    .line 88
    invoke-static {v1, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public unregisterExtensionModule(Lio/rong/imkit/IExtensionModule;)V
    .locals 3

    .line 113
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    const-string v1, "RongExtensionManager"

    if-nez v0, :cond_0

    const-string p1, "Not init in the main process."

    .line 114
    invoke-static {v1, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    if-eqz p1, :cond_2

    .line 117
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 121
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterExtensionModule "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    sget-object v0, Lio/rong/imkit/RongExtensionManager;->mExtModules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void

    :cond_2
    :goto_0
    const-string p1, "Illegal extensionModule."

    .line 118
    invoke-static {v1, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
