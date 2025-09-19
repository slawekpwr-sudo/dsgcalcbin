.class public Lcom/yanhua/femv2/rongcloud/module/FilePlugin;
.super Ljava/lang/Object;
.source "FilePlugin.java"

# interfaces
.implements Lio/rong/imkit/plugin/IPluginModule;
.implements Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;


# static fields
.field private static final REQUEST_FILE:I = 0x64

.field private static final TAG:Ljava/lang/String; = "FileInputProvider"


# instance fields
.field private context:Landroid/content/Context;

.field conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field targetId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private sendFile(Ljava/lang/String;)V
    .locals 3

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "file://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 112
    invoke-static {v0}, Lio/rong/message/FileMessage;->obtain(Landroid/net/Uri;)Lio/rong/message/FileMessage;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 114
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/message/FileMessage;->setType(Ljava/lang/String;)V

    .line 115
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/FilePlugin;->targetId:Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/module/FilePlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p1, v1, v0}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 116
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    const/4 v1, 0x0

    check-cast v1, Ljava/lang/String;

    new-instance v2, Lcom/yanhua/femv2/rongcloud/module/FilePlugin$2;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/rongcloud/module/FilePlugin$2;-><init>(Lcom/yanhua/femv2/rongcloud/module/FilePlugin;)V

    invoke-virtual {v0, p1, v1, v1, v2}, Lio/rong/imkit/RongIM;->sendMediaMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    const v0, 0x7f080175

    .line 44
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public obtainTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const v0, 0x7f100386

    .line 48
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/16 p2, 0x64

    if-ne p1, p2, :cond_1

    if-eqz p3, :cond_1

    const-string p1, "sendSelectedFiles"

    .line 69
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Ljava/util/HashSet;

    .line 70
    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 72
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 73
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/model/FileInfo;

    .line 74
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "file://"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lio/rong/imkit/model/FileInfo;->getFilePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    .line 75
    invoke-static {p3}, Lio/rong/message/FileMessage;->obtain(Landroid/net/Uri;)Lio/rong/message/FileMessage;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 77
    invoke-virtual {p2}, Lio/rong/imkit/model/FileInfo;->getSuffix()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Lio/rong/message/FileMessage;->setType(Ljava/lang/String;)V

    .line 78
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/FilePlugin;->targetId:Ljava/lang/String;

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/FilePlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, v0, p3}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p2

    .line 79
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p3

    const/4 v0, 0x0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Lcom/yanhua/femv2/rongcloud/module/FilePlugin$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/rongcloud/module/FilePlugin$1;-><init>(Lcom/yanhua/femv2/rongcloud/module/FilePlugin;)V

    invoke-virtual {p3, p2, v0, v0, v1}, Lio/rong/imkit/RongIM;->sendMediaMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onClick(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 1

    .line 52
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/FilePlugin;->context:Landroid/content/Context;

    .line 53
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/FilePlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 54
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getTargetId()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/FilePlugin;->targetId:Ljava/lang/String;

    const-string p2, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    .line 55
    filled-new-array {p2, v0}, [Ljava/lang/String;

    move-result-object p2

    .line 57
    invoke-static {p1, p2}, Lio/rong/imkit/utilities/PermissionCheckUtil;->requestPermissions(Landroid/support/v4/app/Fragment;[Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 60
    new-instance p2, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;-><init>(Landroid/content/Context;)V

    .line 61
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->setCurrentDir(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    .line 62
    invoke-virtual {p2, p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->setListener(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;)V

    .line 63
    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->show()V

    :cond_0
    return-void
.end method

.method public usrSelectedPath(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 106
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/rongcloud/module/FilePlugin;->sendFile(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
