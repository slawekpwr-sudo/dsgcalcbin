.class Lcom/yanhua/femv2/activity/SplashActivity$4$1;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Lcom/umeng/message/api/UPushRegisterCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity$4;->onSureClick(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity$4;)V
    .locals 0

    .line 343
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 1

    .line 346
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    new-instance v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;-><init>(Lcom/yanhua/femv2/activity/SplashActivity$4$1;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
