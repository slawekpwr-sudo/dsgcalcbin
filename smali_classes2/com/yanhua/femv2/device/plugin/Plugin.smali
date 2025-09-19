.class public abstract Lcom/yanhua/femv2/device/plugin/Plugin;
.super Ljava/lang/Object;
.source "Plugin.java"

# interfaces
.implements Lcom/yanhua/femv2/device/plugin/IPlugin;


# instance fields
.field protected mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

.field protected mContext:Landroid/content/Context;

.field protected mURL:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/Plugin;->mContext:Landroid/content/Context;

    .line 21
    iput-object p2, p0, Lcom/yanhua/femv2/device/plugin/Plugin;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    .line 22
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getServerBaseUrl()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/Plugin;->mURL:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bean(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public abstract execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public sendCommandToUI(ILjava/lang/Object;)V
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/Plugin;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/device/plugin/IPluginCallback;->sendToUI(ILjava/lang/Object;)V

    return-void
.end method

.method public sendCommandToUI(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/Plugin;->mCallback:Lcom/yanhua/femv2/device/plugin/IPluginCallback;

    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/device/plugin/IPluginCallback;->sendToUI(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
