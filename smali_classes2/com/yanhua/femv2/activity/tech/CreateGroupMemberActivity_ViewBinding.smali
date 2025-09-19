.class public Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity_ViewBinding;
.super Ljava/lang/Object;
.source "CreateGroupMemberActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;)V
    .locals 1

    .line 23
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;Landroid/view/View;)V
    .locals 3

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;

    .line 30
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09041e

    const-string v2, "field \'mBackImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mBackImg:Landroid/widget/ImageView;

    .line 31
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090471

    const-string v2, "field \'mSubminTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mSubminTv:Landroid/widget/TextView;

    .line 32
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f0901a5

    const-string v2, "field \'mNameEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mNameEt:Landroid/widget/EditText;

    .line 33
    const-class v0, Landroid/widget/Button;

    const v1, 0x7f0901c2

    const-string v2, "field \'mSelectBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mSelectBtn:Landroid/widget/Button;

    .line 34
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f0901c0

    const-string v2, "field \'mIconImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mIconImg:Landroid/widget/ImageView;

    .line 35
    const-class v0, Landroid/widget/ListView;

    const v1, 0x7f090184

    const-string v2, "field \'mFriendLv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mFriendLv:Landroid/widget/ListView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 43
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;

    .line 45
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mBackImg:Landroid/widget/ImageView;

    .line 46
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mSubminTv:Landroid/widget/TextView;

    .line 47
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mNameEt:Landroid/widget/EditText;

    .line 48
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mSelectBtn:Landroid/widget/Button;

    .line 49
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mIconImg:Landroid/widget/ImageView;

    .line 50
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->mFriendLv:Landroid/widget/ListView;

    return-void

    .line 42
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
