.class public Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;
.super Ljava/lang/Object;
.source "CameraPlugin.java"

# interfaces
.implements Lio/rong/imkit/plugin/IPluginModule;


# instance fields
.field conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mContext:Landroid/content/Context;

.field private mRongExtension:Lio/rong/imkit/RongExtension;

.field private picPath:Ljava/lang/String;

.field targetId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 54
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->mContext:Landroid/content/Context;

    const v0, 0x7f08007c

    .line 55
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public obtainTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 60
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->mContext:Landroid/content/Context;

    const v0, 0x7f100443

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 7

    const/4 v0, -0x1

    if-eq v0, p2, :cond_0

    return-void

    :cond_0
    const/16 p2, 0x17

    if-ne p1, p2, :cond_1

    .line 93
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "file://"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->picPath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 94
    invoke-static {p1, p1}, Lio/rong/message/ImageMessage;->obtain(Landroid/net/Uri;Landroid/net/Uri;)Lio/rong/message/ImageMessage;

    move-result-object v3

    .line 95
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->targetId:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin$1;

    invoke-direct {v6, p0}, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin$1;-><init>(Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;)V

    invoke-virtual/range {v0 .. v6}, Lio/rong/imkit/RongIM;->sendImageMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$SendImageMessageCallback;)V

    goto :goto_0

    :cond_1
    const-string p1, "uri"

    .line 127
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 128
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    :goto_0
    return-void
.end method

.method public onClick(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 4

    const-string v0, "android.permission.CAMERA"

    .line 65
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 67
    invoke-static {p1, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->requestPermissions(Landroid/support/v4/app/Fragment;[Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 68
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 69
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getTargetId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->targetId:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->mRongExtension:Lio/rong/imkit/RongExtension;

    .line 72
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ".jpg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "camera"

    .line 75
    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->picPath:Ljava/lang/String;

    .line 76
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->picPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 77
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v1, v3, :cond_0

    .line 78
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0, v2}, Landroid/content/ContentValues;-><init>(I)V

    .line 79
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->picPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "_data"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/module/CameraPlugin;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    :cond_0
    const-string v1, "output"

    .line 82
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/16 v0, 0x17

    .line 83
    invoke-virtual {p2, p1, v0, p0}, Lio/rong/imkit/RongExtension;->startActivityForPluginResult(Landroid/content/Intent;ILio/rong/imkit/plugin/IPluginModule;)V

    :cond_1
    return-void
.end method
