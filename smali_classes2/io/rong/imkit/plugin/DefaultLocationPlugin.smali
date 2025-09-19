.class public Lio/rong/imkit/plugin/DefaultLocationPlugin;
.super Ljava/lang/Object;
.source "DefaultLocationPlugin.java"

# interfaces
.implements Lio/rong/imkit/plugin/IPluginModule;
.implements Lio/rong/imkit/plugin/IPluginRequestPermissionResultCallback;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private startLocationActivity(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 2

    .line 43
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const-class v1, Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 p1, 0x1

    .line 44
    invoke-virtual {p2, v0, p1, p0}, Lio/rong/imkit/RongExtension;->startActivityForPluginResult(Landroid/content/Intent;ILio/rong/imkit/plugin/IPluginModule;)V

    return-void
.end method


# virtual methods
.method public obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$drawable;->rc_ext_plugin_location_selector:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public obtainTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 24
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

    .line 29
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 30
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 31
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/plugin/DefaultLocationPlugin;->startLocationActivity(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V

    goto :goto_0

    :cond_0
    const/16 p1, 0xff

    .line 33
    invoke-virtual {p2, v0, p1, p0}, Lio/rong/imkit/RongExtension;->requestPermissionForPluginResult([Ljava/lang/String;ILio/rong/imkit/plugin/IPluginModule;)V

    :goto_0
    return-void
.end method

.method public onRequestPermissionResult(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;I[Ljava/lang/String;[I)Z
    .locals 0

    .line 49
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    invoke-static {p3, p4}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 50
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/plugin/DefaultLocationPlugin;->startLocationActivity(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V

    goto :goto_0

    .line 52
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
