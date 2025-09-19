.class Lcom/yanhua/femv2/activity/SplashActivity$3;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->showAgreementDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SplashActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$3;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V
    .locals 2

    .line 396
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$3;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/SplashActivity;->access$200(Lcom/yanhua/femv2/activity/SplashActivity;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    const-string v0, "agreement_accepted"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 397
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$3;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/SplashActivity;->authDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->dismiss()V

    .line 398
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$3;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/yanhua/femv2/activity/SplashActivity;->authDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    .line 399
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    return-void
.end method
