.class public Lio/rong/imkit/DefaultExtensionModule;
.super Ljava/lang/Object;
.source "DefaultExtensionModule.java"

# interfaces
.implements Lio/rong/imkit/IExtensionModule;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mEditText:Landroid/widget/EditText;

.field private stack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field

.field types:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const-class v0, Lio/rong/imkit/DefaultExtensionModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/rong/imkit/DefaultExtensionModule;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lio/rong/imkit/DefaultExtensionModule;->types:[Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/DefaultExtensionModule;)Landroid/widget/EditText;
    .locals 0

    .line 26
    iget-object p0, p0, Lio/rong/imkit/DefaultExtensionModule;->mEditText:Landroid/widget/EditText;

    return-object p0
.end method


# virtual methods
.method public getEmoticonTabs()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imkit/emoticon/IEmoticonTab;",
            ">;"
        }
    .end annotation

    .line 127
    new-instance v0, Lio/rong/imkit/emoticon/EmojiTab;

    invoke-direct {v0}, Lio/rong/imkit/emoticon/EmojiTab;-><init>()V

    .line 128
    new-instance v1, Lio/rong/imkit/DefaultExtensionModule$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/DefaultExtensionModule$1;-><init>(Lio/rong/imkit/DefaultExtensionModule;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/emoticon/EmojiTab;->setOnItemClickListener(Lio/rong/imkit/emoticon/IEmojiItemClickListener;)V

    .line 140
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 141
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method public getPluginModules(Lio/rong/imlib/model/Conversation$ConversationType;)Ljava/util/List;
    .locals 10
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

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 79
    new-instance v1, Lio/rong/imkit/plugin/ImagePlugin;

    invoke-direct {v1}, Lio/rong/imkit/plugin/ImagePlugin;-><init>()V

    .line 80
    new-instance v2, Lio/rong/imkit/widget/provider/FilePlugin;

    invoke-direct {v2}, Lio/rong/imkit/widget/provider/FilePlugin;-><init>()V

    .line 82
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :try_start_0
    const-string v1, "com.amap.api.netlocation.AMapNetworkLocationClient"

    .line 85
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 87
    new-instance v1, Lio/rong/imkit/plugin/CombineLocationPlugin;

    invoke-direct {v1}, Lio/rong/imkit/plugin/CombineLocationPlugin;-><init>()V

    .line 88
    new-instance v3, Lio/rong/imkit/plugin/DefaultLocationPlugin;

    invoke-direct {v3}, Lio/rong/imkit/plugin/DefaultLocationPlugin;-><init>()V

    .line 91
    iget-object v4, p0, Lio/rong/imkit/DefaultExtensionModule;->types:[Ljava/lang/String;

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    iget-object v4, p0, Lio/rong/imkit/DefaultExtensionModule;->types:[Ljava/lang/String;

    array-length v4, v4

    if-lez v4, :cond_1

    .line 92
    iget-object v4, p0, Lio/rong/imkit/DefaultExtensionModule;->types:[Ljava/lang/String;

    array-length v6, v4

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_1

    aget-object v8, v4, v7

    .line 93
    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v5, :cond_2

    .line 101
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 103
    :cond_2
    iget-object v4, p0, Lio/rong/imkit/DefaultExtensionModule;->types:[Ljava/lang/String;

    if-nez v4, :cond_3

    sget-object v4, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v4}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 104
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 106
    :cond_3
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    .line 112
    sget-object v3, Lio/rong/imkit/DefaultExtensionModule;->TAG:Ljava/lang/String;

    const-string v4, "Not include AMap"

    invoke-static {v3, v4}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 115
    :cond_4
    :goto_2
    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 116
    invoke-virtual {p1, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 117
    invoke-virtual {p1, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 118
    :cond_5
    invoke-static {}, Lio/rong/imkit/manager/InternalModuleManager;->getInstance()Lio/rong/imkit/manager/InternalModuleManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Lio/rong/imkit/manager/InternalModuleManager;->getExternalPlugins(Lio/rong/imlib/model/Conversation$ConversationType;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 120
    :cond_6
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public onAttachedToExtension(Lio/rong/imkit/RongExtension;)V
    .locals 3

    .line 48
    invoke-virtual {p1}, Lio/rong/imkit/RongExtension;->getInputEditText()Landroid/widget/EditText;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/DefaultExtensionModule;->mEditText:Landroid/widget/EditText;

    .line 49
    invoke-virtual {p1}, Lio/rong/imkit/RongExtension;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 50
    sget-object v0, Lio/rong/imkit/DefaultExtensionModule;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "attach "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/rong/imkit/DefaultExtensionModule;->stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    iget-object v0, p0, Lio/rong/imkit/DefaultExtensionModule;->stack:Ljava/util/Stack;

    iget-object v1, p0, Lio/rong/imkit/DefaultExtensionModule;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    :try_start_0
    const-string v1, "rc_realtime_support_conversation_types"

    const-string v2, "array"

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, v2, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/DefaultExtensionModule;->types:[Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 57
    :catch_0
    sget-object p1, Lio/rong/imkit/DefaultExtensionModule;->TAG:Ljava/lang/String;

    const-string v0, "not config rc_realtime_support_conversation_types in rc_config.xml"

    invoke-static {p1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public onConnect(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onDetachedFromExtension()V
    .locals 3

    .line 63
    sget-object v0, Lio/rong/imkit/DefaultExtensionModule;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "detach "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/rong/imkit/DefaultExtensionModule;->stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    iget-object v0, p0, Lio/rong/imkit/DefaultExtensionModule;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 65
    iget-object v0, p0, Lio/rong/imkit/DefaultExtensionModule;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 66
    iget-object v0, p0, Lio/rong/imkit/DefaultExtensionModule;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/DefaultExtensionModule;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lio/rong/imkit/DefaultExtensionModule;->mEditText:Landroid/widget/EditText;

    :cond_1
    return-void
.end method

.method public onDisconnect()V
    .locals 0

    return-void
.end method

.method public onInit(Ljava/lang/String;)V
    .locals 0

    .line 38
    new-instance p1, Ljava/util/Stack;

    invoke-direct {p1}, Ljava/util/Stack;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/DefaultExtensionModule;->stack:Ljava/util/Stack;

    return-void
.end method

.method public onReceivedMessage(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method
