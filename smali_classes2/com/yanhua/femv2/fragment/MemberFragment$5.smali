.class Lcom/yanhua/femv2/fragment/MemberFragment$5;
.super Ljava/lang/Object;
.source "MemberFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/MemberFragment;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/MemberFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$5;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 208
    sget-object p1, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v0, "setOnClickListener"

    const-string v1, "authorTv"

    invoke-static {p1, v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object p1

    const v0, 0x7f100570

    if-eqz p1, :cond_1

    .line 210
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object p1

    .line 211
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz p1, :cond_0

    if-eqz v1, :cond_0

    .line 213
    new-instance v0, Landroid/content/Intent;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/MemberFragment$5;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-virtual {v2}, Lcom/yanhua/femv2/fragment/MemberFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const-class v3, Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "dev_id"

    .line 214
    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "dev_name"

    .line 215
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 216
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$5;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/MemberFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 218
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$5;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$5;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 221
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$5;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$5;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    iget-object v1, v1, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
