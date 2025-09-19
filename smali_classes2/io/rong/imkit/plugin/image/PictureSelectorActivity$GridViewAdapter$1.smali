.class Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$1;
.super Ljava/lang/Object;
.source "PictureSelectorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;)V
    .locals 0

    .line 488
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string p1, "android.permission.CAMERA"

    .line 491
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 492
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    iget-object v0, v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v0, p1}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 493
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    iget-object v0, v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    const/16 v1, 0x64

    invoke-static {v0, p1, v1}, Lio/rong/imkit/utilities/PermissionCheckUtil;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)Z

    return-void

    .line 496
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->requestCamera()V

    return-void
.end method
