.class Lio/rong/imkit/plugin/CombineLocationPlugin$1;
.super Ljava/lang/Object;
.source "CombineLocationPlugin.java"

# interfaces
.implements Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/CombineLocationPlugin;->sendOrShareLocation(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/CombineLocationPlugin;

.field final synthetic val$currentFragment:Landroid/support/v4/app/Fragment;

.field final synthetic val$extension:Lio/rong/imkit/RongExtension;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/CombineLocationPlugin;Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lio/rong/imkit/plugin/CombineLocationPlugin$1;->this$0:Lio/rong/imkit/plugin/CombineLocationPlugin;

    iput-object p2, p0, Lio/rong/imkit/plugin/CombineLocationPlugin$1;->val$currentFragment:Landroid/support/v4/app/Fragment;

    iput-object p3, p0, Lio/rong/imkit/plugin/CombineLocationPlugin$1;->val$extension:Lio/rong/imkit/RongExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsItemClicked(I)V
    .locals 3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 58
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Lio/rong/imkit/plugin/CombineLocationPlugin$1;->val$currentFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {v1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lio/rong/imkit/plugin/location/AMapLocationActivity;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 59
    iget-object v1, p0, Lio/rong/imkit/plugin/CombineLocationPlugin$1;->val$extension:Lio/rong/imkit/RongExtension;

    iget-object v2, p0, Lio/rong/imkit/plugin/CombineLocationPlugin$1;->this$0:Lio/rong/imkit/plugin/CombineLocationPlugin;

    invoke-virtual {v1, p1, v0, v2}, Lio/rong/imkit/RongExtension;->startActivityForPluginResult(Landroid/content/Intent;ILio/rong/imkit/plugin/IPluginModule;)V

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_3

    .line 61
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/LocationManager;->joinLocationSharing()I

    move-result p1

    if-nez p1, :cond_1

    .line 63
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lio/rong/imkit/plugin/CombineLocationPlugin$1;->val$currentFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 64
    iget-object v0, p0, Lio/rong/imkit/plugin/CombineLocationPlugin$1;->val$currentFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v4/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    if-ne p1, v0, :cond_2

    .line 66
    iget-object p1, p0, Lio/rong/imkit/plugin/CombineLocationPlugin$1;->val$currentFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$string;->rc_network_exception:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 68
    iget-object p1, p0, Lio/rong/imkit/plugin/CombineLocationPlugin$1;->val$currentFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$string;->rc_location_sharing_exceed_max:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_0
    return-void
.end method
