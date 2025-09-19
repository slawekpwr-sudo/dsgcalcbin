.class public Lcom/yanhua/femv2/activity/BindDevActivity_ViewBinding;
.super Ljava/lang/Object;
.source "BindDevActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/BindDevActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/BindDevActivity;)V
    .locals 1

    .line 21
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/BindDevActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/BindDevActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/BindDevActivity;Landroid/view/View;)V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/BindDevActivity;

    .line 28
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090117

    const-string v2, "field \'mDevNameTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevNameTv:Landroid/widget/TextView;

    .line 29
    const-class v0, Landroid/widget/ListView;

    const v1, 0x7f090115

    const-string v2, "field \'mDevsLv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevsLv:Landroid/widget/ListView;

    .line 30
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090243

    const-string v2, "field \'mRefreshImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->mRefreshImg:Landroid/widget/ImageView;

    .line 31
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090210

    const-string v2, "field \'jumpTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/BindDevActivity;->jumpTv:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/BindDevActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 39
    iput-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/BindDevActivity;

    .line 41
    iput-object v1, v0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevNameTv:Landroid/widget/TextView;

    .line 42
    iput-object v1, v0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevsLv:Landroid/widget/ListView;

    .line 43
    iput-object v1, v0, Lcom/yanhua/femv2/activity/BindDevActivity;->mRefreshImg:Landroid/widget/ImageView;

    .line 44
    iput-object v1, v0, Lcom/yanhua/femv2/activity/BindDevActivity;->jumpTv:Landroid/widget/TextView;

    return-void

    .line 38
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
