.class public Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity_ViewBinding;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V
    .locals 1

    .line 21
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Landroid/view/View;)V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    .line 28
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f0901c1

    const-string v2, "field \'mIconRL\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mIconRL:Landroid/widget/RelativeLayout;

    .line 29
    const-class v0, Lcom/yanhua/femv2/ui/CircleImageView;

    const v1, 0x7f0901c0

    const-string v2, "field \'mIconImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/CircleImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    .line 30
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f090285

    const-string v2, "field \'mNickRL\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickRL:Landroid/widget/RelativeLayout;

    .line 31
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090286

    const-string v2, "field \'mNickTV\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickTV:Landroid/widget/TextView;

    .line 32
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090427

    const-string v2, "field \'mSexTV\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexTV:Landroid/widget/TextView;

    .line 33
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f090426

    const-string v2, "field \'mSexRL\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexRL:Landroid/widget/RelativeLayout;

    .line 34
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f09024e

    const-string v2, "field \'mailBoxRL\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mailBoxRL:Landroid/widget/RelativeLayout;

    .line 35
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f09024f

    const-string v2, "field \'mailTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mailTv:Landroid/widget/TextView;

    .line 36
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f0900cd

    const-string v2, "field \'companyRL\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->companyRL:Landroid/widget/RelativeLayout;

    .line 37
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0900ce

    const-string v2, "field \'companyTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->companyTv:Landroid/widget/TextView;

    .line 38
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f0903c7

    const-string v2, "field \'realNameRL\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->realNameRL:Landroid/widget/RelativeLayout;

    .line 39
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0903c8

    const-string v2, "field \'realNameTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->realNameTv:Landroid/widget/TextView;

    .line 40
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f090050

    const-string v2, "field \'addressRL\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->addressRL:Landroid/widget/RelativeLayout;

    .line 41
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f090527

    const-string v2, "field \'zone_rl\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->zone_rl:Landroid/widget/RelativeLayout;

    .line 42
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090052

    const-string v2, "field \'addressTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->addressTv:Landroid/widget/TextView;

    .line 43
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0902af

    const-string v2, "field \'mNumberTV\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNumberTV:Landroid/widget/TextView;

    .line 44
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f090480

    const-string v2, "field \'mTechSettingRl\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mTechSettingRl:Landroid/widget/RelativeLayout;

    .line 45
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090528

    const-string v2, "field \'zone_tv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->zone_tv:Landroid/widget/TextView;

    .line 46
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0900fa

    const-string v2, "field \'mDelBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mDelBtn:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 54
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    .line 56
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mIconRL:Landroid/widget/RelativeLayout;

    .line 57
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    .line 58
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickRL:Landroid/widget/RelativeLayout;

    .line 59
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNickTV:Landroid/widget/TextView;

    .line 60
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexTV:Landroid/widget/TextView;

    .line 61
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mSexRL:Landroid/widget/RelativeLayout;

    .line 62
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mailBoxRL:Landroid/widget/RelativeLayout;

    .line 63
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mailTv:Landroid/widget/TextView;

    .line 64
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->companyRL:Landroid/widget/RelativeLayout;

    .line 65
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->companyTv:Landroid/widget/TextView;

    .line 66
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->realNameRL:Landroid/widget/RelativeLayout;

    .line 67
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->realNameTv:Landroid/widget/TextView;

    .line 68
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->addressRL:Landroid/widget/RelativeLayout;

    .line 69
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->zone_rl:Landroid/widget/RelativeLayout;

    .line 70
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->addressTv:Landroid/widget/TextView;

    .line 71
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mNumberTV:Landroid/widget/TextView;

    .line 72
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mTechSettingRl:Landroid/widget/RelativeLayout;

    .line 73
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->zone_tv:Landroid/widget/TextView;

    .line 74
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mDelBtn:Landroid/widget/TextView;

    return-void

    .line 53
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
