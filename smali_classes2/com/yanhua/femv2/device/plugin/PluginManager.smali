.class public final Lcom/yanhua/femv2/device/plugin/PluginManager;
.super Ljava/lang/Object;
.source "PluginManager.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

.field private final mContext:Landroid/content/Context;

.field private plugins:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/yanhua/femv2/device/plugin/IPlugin;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const-class v0, Lcom/yanhua/femv2/device/plugin/PluginManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/plugin/PluginManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->plugins:Ljava/util/HashMap;

    .line 32
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mContext:Landroid/content/Context;

    .line 33
    iput-object p2, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    return-void
.end method

.method private getPlugin(I)Lcom/yanhua/femv2/device/plugin/IPlugin;
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->plugins:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->plugins:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/IPlugin;

    goto/16 :goto_2

    :cond_0
    const/16 v0, 0xbb9

    if-eq p1, v0, :cond_9

    const/16 v0, 0xbc3

    if-eq p1, v0, :cond_8

    const/16 v0, 0xbcd

    if-eq p1, v0, :cond_8

    const/16 v0, 0xbd8

    if-eq p1, v0, :cond_7

    const/16 v0, 0xbd1

    if-eq p1, v0, :cond_6

    const/16 v0, 0xbd2

    if-eq p1, v0, :cond_5

    const/16 v0, 0xbd4

    if-eq p1, v0, :cond_4

    const/16 v0, 0xbd5

    if-eq p1, v0, :cond_3

    const/16 v0, 0xbda

    if-eq p1, v0, :cond_2

    const/16 v0, 0xbdb

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 99
    :cond_1
    new-instance v0, Lcom/yanhua/femv2/device/plugin/impl/PluginReadJSFile;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/device/plugin/impl/PluginReadJSFile;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    goto :goto_1

    .line 96
    :cond_2
    new-instance v0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    goto :goto_1

    .line 90
    :cond_3
    new-instance v0, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    goto :goto_1

    .line 84
    :cond_4
    new-instance v0, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    goto :goto_1

    .line 87
    :cond_5
    new-instance v0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveFileInfo;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveFileInfo;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    goto :goto_1

    .line 81
    :cond_6
    new-instance v0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    goto :goto_1

    .line 93
    :cond_7
    new-instance v0, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    goto :goto_1

    :cond_8
    :goto_0
    const/4 v0, 0x0

    goto :goto_1

    .line 73
    :cond_9
    new-instance v0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    .line 104
    :goto_1
    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/PluginManager;->plugins:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v0

    :goto_2
    return-object p1
.end method


# virtual methods
.method public exec(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "\""

    const-string v1, "\'"

    const/4 v2, 0x0

    .line 46
    :try_start_0
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    .line 47
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    .line 48
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/plugin/PluginManager;->getPlugin(I)Lcom/yanhua/femv2/device/plugin/IPlugin;

    move-result-object v0

    if-nez v0, :cond_0

    return-object v2

    .line 51
    :cond_0
    invoke-interface {v0, p1, p2, p3}, Lcom/yanhua/femv2/device/plugin/IPlugin;->execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 53
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v2
.end method
