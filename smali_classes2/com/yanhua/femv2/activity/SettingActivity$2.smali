.class Lcom/yanhua/femv2/activity/SettingActivity$2;
.super Ljava/lang/Object;
.source "SettingActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SettingActivity;->onClickClearCache(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SettingActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SettingActivity;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/SettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 217
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/SettingActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/SettingActivity;->access$000(Lcom/yanhua/femv2/activity/SettingActivity;)V

    .line 218
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/SettingActivity;

    const v0, 0x7f1000c4

    .line 219
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/SettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 218
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult()V
    .locals 2

    .line 209
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/SettingActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SettingActivity;->access$000(Lcom/yanhua/femv2/activity/SettingActivity;)V

    .line 210
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/SettingActivity;

    const v1, 0x7f1000c5

    .line 211
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/SettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 210
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 212
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/support/RefreshWebView;

    invoke-direct {v1}, Lcom/yanhua/femv2/support/RefreshWebView;-><init>()V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
