.class public Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin;
.super Ljava/lang/Object;
.source "CustomImagePlugin.java"

# interfaces
.implements Lio/rong/imkit/plugin/IPluginModule;


# instance fields
.field conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field targetId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    const v0, 0x7f08014c

    .line 34
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public obtainTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const v0, 0x7f100381

    .line 39
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 7

    if-nez p3, :cond_0

    return-void

    :cond_0
    const-string p1, "android.intent.extra.RETURN_RESULT"

    .line 57
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 58
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/Uri;

    .line 59
    invoke-static {p2, p2}, Lio/rong/message/ImageMessage;->obtain(Landroid/net/Uri;Landroid/net/Uri;)Lio/rong/message/ImageMessage;

    move-result-object v3

    .line 60
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin;->targetId:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin$1;

    invoke-direct {v6, p0}, Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin$1;-><init>(Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin;)V

    invoke-virtual/range {v0 .. v6}, Lio/rong/imkit/RongIM;->sendImageMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$SendImageMessageCallback;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onClick(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 1

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    .line 44
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 45
    invoke-static {p1, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->requestPermissions(Landroid/support/v4/app/Fragment;[Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 46
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 47
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getTargetId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/CustomImagePlugin;->targetId:Ljava/lang/String;

    :cond_0
    return-void
.end method
