.class public Lio/rong/imkit/plugin/CombineLocationPlugin;
.super Ljava/lang/Object;
.source "CombineLocationPlugin.java"

# interfaces
.implements Lio/rong/imkit/plugin/IPluginModule;
.implements Lio/rong/imkit/plugin/IPluginRequestPermissionResultCallback;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private sendOrShareLocation(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 49
    sget v1, Lio/rong/imkit/R$string;->rc_plugin_location_message:I

    .line 50
    invoke-virtual {p1, v1}, Landroid/support/v4/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget v1, Lio/rong/imkit/R$string;->rc_plugin_location_sharing:I

    .line 51
    invoke-virtual {p1, v1}, Landroid/support/v4/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 54
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/imkit/utilities/OptionsPopupDialog;->newInstance(Landroid/content/Context;[Ljava/lang/String;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/plugin/CombineLocationPlugin$1;

    invoke-direct {v1, p0, p1, p2}, Lio/rong/imkit/plugin/CombineLocationPlugin$1;-><init>(Lio/rong/imkit/plugin/CombineLocationPlugin;Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->setOptionsPopupDialogListener(Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    .line 72
    invoke-virtual {p1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->show()V

    return-void
.end method


# virtual methods
.method public obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 24
    sget v0, Lio/rong/imkit/R$drawable;->rc_ext_plugin_location_selector:I

    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public obtainTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 29
    sget v0, Lio/rong/imkit/R$string;->rc_plugin_location:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onClick(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 3

    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    const-string v2, "android.permission.ACCESS_NETWORK_STATE"

    .line 34
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 35
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 36
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/plugin/CombineLocationPlugin;->sendOrShareLocation(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V

    goto :goto_0

    :cond_0
    const/16 p1, 0xff

    .line 38
    invoke-virtual {p2, v0, p1, p0}, Lio/rong/imkit/RongExtension;->requestPermissionForPluginResult([Ljava/lang/String;ILio/rong/imkit/plugin/IPluginModule;)V

    :goto_0
    return-void
.end method

.method public onRequestPermissionResult(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;I[Ljava/lang/String;[I)Z
    .locals 0

    .line 77
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    invoke-static {p3, p4}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 78
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/plugin/CombineLocationPlugin;->sendOrShareLocation(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V

    goto :goto_0

    .line 80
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
