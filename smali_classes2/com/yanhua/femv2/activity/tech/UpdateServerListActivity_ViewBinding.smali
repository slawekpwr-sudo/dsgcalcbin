.class public Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity_ViewBinding;
.super Ljava/lang/Object;
.source "UpdateServerListActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;)V
    .locals 1

    .line 21
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;Landroid/view/View;)V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    .line 28
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09041e

    const-string v2, "field \'mBackImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mBackImg:Landroid/widget/ImageView;

    .line 29
    const-class v0, Landroid/widget/Button;

    const v1, 0x7f09046f

    const-string v2, "field \'mSubmitBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mSubmitBtn:Landroid/widget/Button;

    .line 30
    const-class v0, Landroid/widget/ListView;

    const v1, 0x7f090416

    const-string v2, "field \'mServerLV\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mServerLV:Landroid/widget/ListView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 36
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 38
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    .line 40
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mBackImg:Landroid/widget/ImageView;

    .line 41
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mSubmitBtn:Landroid/widget/Button;

    .line 42
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mServerLV:Landroid/widget/ListView;

    return-void

    .line 37
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
