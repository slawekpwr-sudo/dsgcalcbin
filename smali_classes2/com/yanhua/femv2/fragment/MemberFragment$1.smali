.class Lcom/yanhua/femv2/fragment/MemberFragment$1;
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

    .line 156
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$1;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 159
    sget-object p1, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v0, "setOnClickListener"

    const-string v1, "mIconImg"

    invoke-static {p1, v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    if-nez p1, :cond_0

    .line 162
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$1;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    const-class v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    return-void

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment$1;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/MemberFragment;->access$000(Lcom/yanhua/femv2/fragment/MemberFragment;Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    return-void
.end method
