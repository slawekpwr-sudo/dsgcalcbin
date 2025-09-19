.class public Lcom/yanhua/femv2/activity/tech/TechSettingActivity_ViewBinding;
.super Ljava/lang/Object;
.source "TechSettingActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;)V
    .locals 1

    .line 22
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Landroid/view/View;)V
    .locals 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    .line 29
    const-class v0, Landroid/widget/GridView;

    const v1, 0x7f090088

    const-string v2, "field \'mBrandGv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mBrandGv:Landroid/widget/GridView;

    .line 30
    const-class v0, Lcom/yanhua/femv2/ui/CustomeGridView;

    const v1, 0x7f090410

    const-string v2, "field \'mServerGv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/CustomeGridView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerGv:Lcom/yanhua/femv2/ui/CustomeGridView;

    .line 31
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090106

    const-string v2, "field \'mDescTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mDescTv:Landroid/widget/TextView;

    .line 32
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090419

    const-string v2, "field \'mServerTimeTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerTimeTv:Landroid/widget/TextView;

    .line 33
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f090418

    const-string v2, "field \'mServerTimeLL\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerTimeLL:Landroid/widget/LinearLayout;

    .line 34
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f090103

    const-string v2, "field \'mDescLL\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mDescLL:Landroid/widget/LinearLayout;

    const v0, 0x7f09008a

    const-string v1, "field \'mBrandView\'"

    .line 35
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mBrandView:Landroid/view/View;

    const v0, 0x7f090412

    const-string v1, "field \'mServerView\'"

    .line 36
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object p2

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerView:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 44
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    .line 46
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mBrandGv:Landroid/widget/GridView;

    .line 47
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerGv:Lcom/yanhua/femv2/ui/CustomeGridView;

    .line 48
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mDescTv:Landroid/widget/TextView;

    .line 49
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerTimeTv:Landroid/widget/TextView;

    .line 50
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerTimeLL:Landroid/widget/LinearLayout;

    .line 51
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mDescLL:Landroid/widget/LinearLayout;

    .line 52
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mBrandView:Landroid/view/View;

    .line 53
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerView:Landroid/view/View;

    return-void

    .line 43
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
