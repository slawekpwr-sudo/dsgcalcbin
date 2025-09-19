.class Lcom/yanhua/femv2/activity/VersionChangeActivity$2;
.super Ljava/lang/Object;
.source "VersionChangeActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/VersionChangeActivity;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/VersionChangeActivity;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/VersionChangeActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->this$0:Lcom/yanhua/femv2/activity/VersionChangeActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    const p1, 0x7f0e003b

    if-nez p4, :cond_0

    .line 135
    iget-object p2, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    .line 136
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->unBindDev()V

    .line 137
    iget-object p2, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->this$0:Lcom/yanhua/femv2/activity/VersionChangeActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView2:Landroid/widget/ImageView;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 138
    iget-object p2, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->this$0:Lcom/yanhua/femv2/activity/VersionChangeActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 139
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->this$0:Lcom/yanhua/femv2/activity/VersionChangeActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView1:Landroid/widget/ImageView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 140
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;-><init>(Lcom/yanhua/femv2/activity/VersionChangeActivity$2;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    if-ne p4, p2, :cond_1

    .line 159
    iget-object p2, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    .line 160
    iget-object p2, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->this$0:Lcom/yanhua/femv2/activity/VersionChangeActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    :goto_0
    return-void
.end method
