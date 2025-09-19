.class public Lcom/yanhua/femv2/activity/tech/GroupListActivity_ViewBinding;
.super Ljava/lang/Object;
.source "GroupListActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/GroupListActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)V
    .locals 1

    .line 19
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/GroupListActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupListActivity;Landroid/view/View;)V
    .locals 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    .line 26
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09041e

    const-string v2, "field \'mBackImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mBackImg:Landroid/widget/ImageView;

    .line 27
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09004c

    const-string v2, "field \'mAddGroupImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mAddGroupImg:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 33
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 35
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    .line 37
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mBackImg:Landroid/widget/ImageView;

    .line 38
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->mAddGroupImg:Landroid/widget/ImageView;

    return-void

    .line 34
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
