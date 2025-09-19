.class Lcom/yanhua/femv2/fragment/MemberFragment$6;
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

    .line 227
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$6;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 230
    sget-object p1, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v0, "setOnClickListener"

    const-string v1, "updatePswTv"

    invoke-static {p1, v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    if-nez p1, :cond_0

    .line 232
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$6;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment$6;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    const v1, 0x7f100162

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 235
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$6;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p1, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    const-class v2, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/MemberFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
