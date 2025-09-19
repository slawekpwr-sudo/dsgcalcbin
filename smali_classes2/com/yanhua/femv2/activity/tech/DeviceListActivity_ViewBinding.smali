.class public Lcom/yanhua/femv2/activity/tech/DeviceListActivity_ViewBinding;
.super Ljava/lang/Object;
.source "DeviceListActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;)V
    .locals 1

    .line 20
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/DeviceListActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;Landroid/view/View;)V
    .locals 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    .line 27
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090073

    const-string v2, "field \'bindWithUserTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->bindWithUserTv:Landroid/widget/TextView;

    .line 28
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0900a5

    const-string v2, "field \'cBindTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->cBindTv:Landroid/widget/TextView;

    .line 29
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0900a6

    const-string v2, "field \'cBindDevVersionTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->cBindDevVersionTv:Landroid/widget/TextView;

    .line 30
    const-class v0, Landroid/widget/ListView;

    const v1, 0x7f09011b

    const-string v2, "field \'deviceList\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceList:Landroid/widget/ListView;

    .line 31
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0900a4

    const-string v2, "field \'cBindNameTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->cBindNameTv:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 39
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    .line 41
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->bindWithUserTv:Landroid/widget/TextView;

    .line 42
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->cBindTv:Landroid/widget/TextView;

    .line 43
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->cBindDevVersionTv:Landroid/widget/TextView;

    .line 44
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->deviceList:Landroid/widget/ListView;

    .line 45
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->cBindNameTv:Landroid/widget/TextView;

    return-void

    .line 38
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
