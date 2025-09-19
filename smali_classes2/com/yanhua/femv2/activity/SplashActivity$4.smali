.class Lcom/yanhua/femv2/activity/SplashActivity$4;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;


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

    .line 337
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSureClick(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V
    .locals 1

    .line 340
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/SplashActivity;->authDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->dismiss()V

    .line 342
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/SplashActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/helper/PushHelper;->init(Landroid/content/Context;)V

    .line 343
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/SplashActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/SplashActivity$4$1;-><init>(Lcom/yanhua/femv2/activity/SplashActivity$4;)V

    invoke-virtual {p1, v0}, Lcom/umeng/message/PushAgent;->register(Lcom/umeng/message/api/UPushRegisterCallback;)V

    return-void
.end method
