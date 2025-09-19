.class Lio/rong/imkit/plugin/location/AMapRealTimeActivity$1;
.super Ljava/lang/Object;
.source "AMapRealTimeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$1;->this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 73
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$1;->this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    sget v1, Lio/rong/imkit/R$string;->rc_ext_exit_location_sharing:I

    .line 74
    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$1;->this$0:Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    sget v2, Lio/rong/imkit/R$string;->rc_ext_exit_location_sharing_confirm:I

    .line 75
    invoke-virtual {v1, v2}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    .line 73
    invoke-static {p1, v2, v0, v1}, Lio/rong/imkit/utilities/PromptPopupDialog;->newInstance(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/utilities/PromptPopupDialog;

    move-result-object p1

    .line 76
    new-instance v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$1$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$1$1;-><init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity$1;)V

    invoke-virtual {p1, v0}, Lio/rong/imkit/utilities/PromptPopupDialog;->setPromptButtonClickedListener(Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;)Lio/rong/imkit/utilities/PromptPopupDialog;

    .line 83
    invoke-virtual {p1}, Lio/rong/imkit/utilities/PromptPopupDialog;->show()V

    return-void
.end method
