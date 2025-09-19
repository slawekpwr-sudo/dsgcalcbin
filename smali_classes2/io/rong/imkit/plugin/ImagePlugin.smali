.class public Lio/rong/imkit/plugin/ImagePlugin;
.super Ljava/lang/Object;
.source "ImagePlugin.java"

# interfaces
.implements Lio/rong/imkit/plugin/IPluginModule;
.implements Lio/rong/imkit/plugin/IPluginRequestPermissionResultCallback;


# instance fields
.field conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field targetId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 23
    sget v0, Lio/rong/imkit/R$drawable;->rc_ext_plugin_image_selector:I

    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public obtainTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 28
    sget v0, Lio/rong/imkit/R$string;->rc_plugin_image:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onClick(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 2

    .line 33
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/plugin/ImagePlugin;->conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 34
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/plugin/ImagePlugin;->targetId:Ljava/lang/String;

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v1, "android.permission.CAMERA"

    .line 35
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 36
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 37
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const-class v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 p1, 0x17

    .line 38
    invoke-virtual {p2, v0, p1, p0}, Lio/rong/imkit/RongExtension;->startActivityForPluginResult(Landroid/content/Intent;ILio/rong/imkit/plugin/IPluginModule;)V

    goto :goto_0

    :cond_0
    const/16 p1, 0xff

    .line 40
    invoke-virtual {p2, v0, p1, p0}, Lio/rong/imkit/RongExtension;->requestPermissionForPluginResult([Ljava/lang/String;ILio/rong/imkit/plugin/IPluginModule;)V

    :goto_0
    return-void
.end method

.method public onRequestPermissionResult(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;I[Ljava/lang/String;[I)Z
    .locals 0

    .line 51
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    invoke-static {p3, p4}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 52
    new-instance p3, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const-class p4, Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-direct {p3, p1, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 p1, 0x17

    .line 53
    invoke-virtual {p2, p3, p1, p0}, Lio/rong/imkit/RongExtension;->startActivityForPluginResult(Landroid/content/Intent;ILio/rong/imkit/plugin/IPluginModule;)V

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1, p4, p5}, Lio/rong/imkit/utilities/PermissionCheckUtil;->getNotGrantedPermissionMsg(Landroid/content/Context;[Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lio/rong/imkit/RongExtension;->showRequestPermissionFailedAlter(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method
