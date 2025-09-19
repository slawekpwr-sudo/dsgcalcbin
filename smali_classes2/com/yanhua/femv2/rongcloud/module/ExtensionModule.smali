.class public Lcom/yanhua/femv2/rongcloud/module/ExtensionModule;
.super Lio/rong/imkit/DefaultExtensionModule;
.source "ExtensionModule.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lio/rong/imkit/DefaultExtensionModule;-><init>()V

    return-void
.end method


# virtual methods
.method public getEmoticonTabs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imkit/emoticon/IEmoticonTab;",
            ">;"
        }
    .end annotation

    .line 63
    invoke-super {p0}, Lio/rong/imkit/DefaultExtensionModule;->getEmoticonTabs()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getPluginModules(Lio/rong/imlib/model/Conversation$ConversationType;)Ljava/util/List;
    .locals 4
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

    .line 38
    invoke-super {p0, p1}, Lio/rong/imkit/DefaultExtensionModule;->getPluginModules(Lio/rong/imlib/model/Conversation$ConversationType;)Ljava/util/List;

    move-result-object p1

    .line 39
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/plugin/IPluginModule;

    .line 40
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "FilePlugin"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 41
    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 46
    :cond_1
    new-instance v0, Lcom/yanhua/femv2/rongcloud/module/FilePlugin;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/module/FilePlugin;-><init>()V

    .line 48
    :try_start_0
    new-instance v1, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;

    invoke-direct {v1}, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;-><init>()V

    .line 49
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    new-instance v0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v0

    if-nez v0, :cond_2

    .line 53
    new-instance v0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 55
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return-object p1
.end method

.method public onAttachedToExtension(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 23
    invoke-super {p0, p1}, Lio/rong/imkit/DefaultExtensionModule;->onAttachedToExtension(Lio/rong/imkit/RongExtension;)V

    return-void
.end method

.method public onDetachedFromExtension()V
    .locals 0

    .line 28
    invoke-super {p0}, Lio/rong/imkit/DefaultExtensionModule;->onDetachedFromExtension()V

    return-void
.end method

.method public onReceivedMessage(Lio/rong/imlib/model/Message;)V
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lio/rong/imkit/DefaultExtensionModule;->onReceivedMessage(Lio/rong/imlib/model/Message;)V

    return-void
.end method
