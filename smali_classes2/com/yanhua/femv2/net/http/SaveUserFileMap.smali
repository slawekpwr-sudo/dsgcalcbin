.class public Lcom/yanhua/femv2/net/http/SaveUserFileMap;
.super Ljava/lang/Object;
.source "SaveUserFileMap.java"


# static fields
.field private static volatile instance:Lcom/yanhua/femv2/net/http/SaveUserFileMap;


# instance fields
.field private saveMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->saveMap:Ljava/util/HashMap;

    return-void
.end method

.method public static wrap()Lcom/yanhua/femv2/net/http/SaveUserFileMap;
    .locals 2

    .line 24
    sget-object v0, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->instance:Lcom/yanhua/femv2/net/http/SaveUserFileMap;

    if-nez v0, :cond_1

    .line 25
    const-class v0, Lcom/yanhua/femv2/net/http/SaveUserFileMap;

    monitor-enter v0

    .line 26
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->instance:Lcom/yanhua/femv2/net/http/SaveUserFileMap;

    if-nez v1, :cond_0

    .line 27
    new-instance v1, Lcom/yanhua/femv2/net/http/SaveUserFileMap;

    invoke-direct {v1}, Lcom/yanhua/femv2/net/http/SaveUserFileMap;-><init>()V

    sput-object v1, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->instance:Lcom/yanhua/femv2/net/http/SaveUserFileMap;

    .line 29
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 32
    :cond_1
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->instance:Lcom/yanhua/femv2/net/http/SaveUserFileMap;

    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->saveMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public get(Ljava/lang/String;)Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->saveMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;

    return-object p1
.end method

.method public put(Ljava/lang/String;Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->saveMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
