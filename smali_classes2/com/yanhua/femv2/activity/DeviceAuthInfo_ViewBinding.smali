.class public Lcom/yanhua/femv2/activity/DeviceAuthInfo_ViewBinding;
.super Ljava/lang/Object;
.source "DeviceAuthInfo_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/DeviceAuthInfo;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)V
    .locals 1

    .line 20
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Landroid/view/View;)V
    .locals 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo_ViewBinding;->target:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    .line 27
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090496

    const-string v2, "field \'devName\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->devName:Landroid/widget/TextView;

    .line 28
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090495

    const-string v2, "field \'devId\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->devId:Landroid/widget/TextView;

    .line 29
    const-class v0, Landroid/widget/ListView;

    const v1, 0x7f090236

    const-string v2, "field \'listView\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->listView:Landroid/widget/ListView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo_ViewBinding;->target:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 37
    iput-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo_ViewBinding;->target:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    .line 39
    iput-object v1, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->devName:Landroid/widget/TextView;

    .line 40
    iput-object v1, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->devId:Landroid/widget/TextView;

    .line 41
    iput-object v1, v0, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->listView:Landroid/widget/ListView;

    return-void

    .line 36
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
