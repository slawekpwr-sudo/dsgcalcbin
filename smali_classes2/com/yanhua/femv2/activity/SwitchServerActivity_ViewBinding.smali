.class public Lcom/yanhua/femv2/activity/SwitchServerActivity_ViewBinding;
.super Ljava/lang/Object;
.source "SwitchServerActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/SwitchServerActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/SwitchServerActivity;)V
    .locals 1

    .line 19
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/SwitchServerActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/SwitchServerActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/SwitchServerActivity;Landroid/view/View;)V
    .locals 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/SwitchServerActivity;

    .line 26
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090047

    const-string v2, "field \'title\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/SwitchServerActivity;->title:Landroid/widget/TextView;

    .line 27
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090058

    const-string v2, "field \'tvAliyun\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/SwitchServerActivity;->tvAliyun:Landroid/widget/TextView;

    .line 28
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090118

    const-string v2, "field \'developerTV\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/SwitchServerActivity;->developerTV:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 34
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/SwitchServerActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 36
    iput-object v1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/SwitchServerActivity;

    .line 38
    iput-object v1, v0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->title:Landroid/widget/TextView;

    .line 39
    iput-object v1, v0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->tvAliyun:Landroid/widget/TextView;

    .line 40
    iput-object v1, v0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->developerTV:Landroid/widget/TextView;

    return-void

    .line 35
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
