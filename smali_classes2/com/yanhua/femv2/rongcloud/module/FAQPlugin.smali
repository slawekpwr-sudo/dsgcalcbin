.class public Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;
.super Ljava/lang/Object;
.source "FAQPlugin.java"

# interfaces
.implements Lio/rong/imkit/plugin/IPluginModule;


# static fields
.field public static final FAQ_REQ_CODE:I = 0x1f

.field private static final TAG:Ljava/lang/String;


# instance fields
.field conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mContext:Landroid/content/Context;

.field private mRongExtension:Lio/rong/imkit/RongExtension;

.field targetId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->mContext:Landroid/content/Context;

    const v0, 0x7f0800a6

    .line 44
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public obtainTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 49
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->mContext:Landroid/content/Context;

    const v0, 0x7f100169

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne v0, p2, :cond_0

    const/16 v2, 0x11

    if-ne v2, p1, :cond_0

    .line 64
    sget-object p1, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->TAG:Ljava/lang/String;

    const-string p2, "onActivityResult"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p3, :cond_1

    const-string p1, "trans_arg_msg"

    .line 66
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "trans_arg_tag_id"

    .line 67
    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 68
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 69
    invoke-static {p1}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object p1

    .line 70
    iget-object p3, p0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, p3, p1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 71
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin$1;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin$1;-><init>(Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;)V

    invoke-virtual {p2, p1, v1, v1, p3}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_0

    :cond_0
    if-ne v0, p2, :cond_1

    const/16 p2, 0x1f

    if-ne p2, p1, :cond_1

    if-eqz p3, :cond_1

    const-string p1, "question_key"

    .line 95
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "url_key"

    .line 96
    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 97
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_1

    invoke-static {p2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_1

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p3, v0

    const/4 p1, 0x1

    aput-object p2, p3, p1

    const-string p1, "%s\r\n%s"

    .line 98
    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object p1

    .line 99
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->targetId:Ljava/lang/String;

    iget-object p3, p0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, p3, p1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 101
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin$2;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin$2;-><init>(Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;)V

    invoke-virtual {p2, p1, v1, v1, p3}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onClick(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 2

    .line 54
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 55
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->targetId:Ljava/lang/String;

    .line 56
    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/FAQPlugin;->mRongExtension:Lio/rong/imkit/RongExtension;

    .line 57
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v1, Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 p1, 0x1f

    .line 58
    invoke-virtual {p2, v0, p1, p0}, Lio/rong/imkit/RongExtension;->startActivityForPluginResult(Landroid/content/Intent;ILio/rong/imkit/plugin/IPluginModule;)V

    return-void
.end method
