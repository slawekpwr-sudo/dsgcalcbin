.class public Lcom/yanhua/femv2/activity/tech/FriendInfoActivity_ViewBinding;
.super Ljava/lang/Object;
.source "FriendInfoActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)V
    .locals 1

    .line 24
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Landroid/view/View;)V
    .locals 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    .line 31
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0904c1

    const-string v2, "field \'mBackTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mBackTv:Landroid/widget/TextView;

    .line 32
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f09026b

    const-string v2, "field \'mMoreTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mMoreTv:Landroid/widget/TextView;

    .line 33
    const-class v0, Lcom/yanhua/femv2/ui/CircleImageView;

    const v1, 0x7f0900e7

    const-string v2, "field \'mIconImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/CircleImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    .line 34
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090286

    const-string v2, "field \'mNickTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mNickTv:Landroid/widget/TextView;

    .line 35
    const-class v0, Landroid/widget/GridView;

    const v1, 0x7f090088

    const-string v2, "field \'mBrandGv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mBrandGv:Landroid/widget/GridView;

    .line 36
    const-class v0, Lcom/yanhua/femv2/ui/CustomeGridView;

    const v1, 0x7f090410

    const-string v2, "field \'mServerGv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/CustomeGridView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mServerGv:Lcom/yanhua/femv2/ui/CustomeGridView;

    .line 37
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090106

    const-string v2, "field \'mDescTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mDescTv:Landroid/widget/TextView;

    .line 38
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090419

    const-string v2, "field \'mServerTimeTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mServerTimeTv:Landroid/widget/TextView;

    .line 39
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0902cc

    const-string v2, "field \'mPopularityTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mPopularityTv:Landroid/widget/TextView;

    .line 40
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0903d4

    const-string v2, "field \'mResolvedTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mResolvedTv:Landroid/widget/TextView;

    .line 41
    const-class v0, Landroid/widget/Button;

    const v1, 0x7f09040e

    const-string v2, "field \'mSendBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    .line 42
    const-class v0, Landroid/widget/Switch;

    const v1, 0x7f0903d2

    const-string v2, "field \'mRemoteSwt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/Switch;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mRemoteSwt:Landroid/widget/Switch;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 50
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    .line 52
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mBackTv:Landroid/widget/TextView;

    .line 53
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mMoreTv:Landroid/widget/TextView;

    .line 54
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mIconImg:Lcom/yanhua/femv2/ui/CircleImageView;

    .line 55
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mNickTv:Landroid/widget/TextView;

    .line 56
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mBrandGv:Landroid/widget/GridView;

    .line 57
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mServerGv:Lcom/yanhua/femv2/ui/CustomeGridView;

    .line 58
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mDescTv:Landroid/widget/TextView;

    .line 59
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mServerTimeTv:Landroid/widget/TextView;

    .line 60
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mPopularityTv:Landroid/widget/TextView;

    .line 61
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mResolvedTv:Landroid/widget/TextView;

    .line 62
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    .line 63
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mRemoteSwt:Landroid/widget/Switch;

    return-void

    .line 49
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
