.class Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$2;
.super Ljava/lang/Object;
.source "ConnectModeChoiceActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 153
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isGPSOPen()Z

    move-result p1

    if-nez p1, :cond_0

    .line 154
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    const v0, 0x7f1000e4

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 156
    :cond_0
    new-instance p1, Lcom/google/zxing/integration/android/IntentIntegrator;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p1, v0}, Lcom/google/zxing/integration/android/IntentIntegrator;-><init>(Landroid/app/Activity;)V

    const/4 v0, 0x1

    .line 157
    invoke-virtual {p1, v0}, Lcom/google/zxing/integration/android/IntentIntegrator;->setBeepEnabled(Z)Lcom/google/zxing/integration/android/IntentIntegrator;

    .line 159
    const-class v0, Lcom/yanhua/femv2/activity/ScanActivity;

    invoke-virtual {p1, v0}, Lcom/google/zxing/integration/android/IntentIntegrator;->setCaptureActivity(Ljava/lang/Class;)Lcom/google/zxing/integration/android/IntentIntegrator;

    const-string v0, "isfromshop"

    const-string v1, "3"

    .line 160
    invoke-virtual {p1, v0, v1}, Lcom/google/zxing/integration/android/IntentIntegrator;->addExtra(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/zxing/integration/android/IntentIntegrator;

    .line 161
    invoke-virtual {p1}, Lcom/google/zxing/integration/android/IntentIntegrator;->initiateScan()V

    return-void
.end method
