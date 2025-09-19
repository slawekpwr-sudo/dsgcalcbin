.class public Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;
.super Ljava/lang/Object;
.source "TranslateLanguagePlugin.java"

# interfaces
.implements Lio/rong/imkit/plugin/IPluginModule;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mContext:Landroid/content/Context;

.field private mRongExtension:Lio/rong/imkit/RongExtension;

.field targetId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;->mContext:Landroid/content/Context;

    const v0, 0x7f08027d

    .line 40
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public obtainTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 45
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;->mContext:Landroid/content/Context;

    const v0, 0x7f100558

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/4 v0, -0x1

    if-ne v0, p2, :cond_0

    const/16 p2, 0x11

    if-ne p2, p1, :cond_0

    .line 62
    sget-object p1, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;->TAG:Ljava/lang/String;

    const-string p2, "onActivityResult"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p3, :cond_0

    const-string p1, "trans_arg_msg"

    .line 64
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "trans_arg_tag_id"

    .line 65
    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 66
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_0

    .line 67
    invoke-static {p1}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object p1

    .line 68
    iget-object p3, p0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, p3, p1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 69
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin$1;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin$1;-><init>(Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;)V

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0, v0, p3}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 2

    .line 50
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 51
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;->targetId:Ljava/lang/String;

    .line 52
    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;->mRongExtension:Lio/rong/imkit/RongExtension;

    .line 53
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v1, Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 54
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/TranslateLanguagePlugin;->targetId:Ljava/lang/String;

    const-string v1, "trans_arg_tag_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 p1, 0x11

    .line 55
    invoke-virtual {p2, v0, p1, p0}, Lio/rong/imkit/RongExtension;->startActivityForPluginResult(Landroid/content/Intent;ILio/rong/imkit/plugin/IPluginModule;)V

    return-void
.end method
