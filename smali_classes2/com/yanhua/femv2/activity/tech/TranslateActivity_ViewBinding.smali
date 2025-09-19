.class public Lcom/yanhua/femv2/activity/tech/TranslateActivity_ViewBinding;
.super Ljava/lang/Object;
.source "TranslateActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/TranslateActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V
    .locals 1

    .line 22
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;Landroid/view/View;)V
    .locals 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    .line 29
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09041d

    const-string v2, "field \'settingImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->settingImg:Landroid/widget/ImageView;

    .line 30
    const-class v0, Lcom/yanhua/femv2/ui/SearchEditText;

    const v1, 0x7f090164

    const-string v2, "field \'filterEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/SearchEditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->filterEt:Lcom/yanhua/femv2/ui/SearchEditText;

    .line 31
    const-class v0, Landroid/widget/ListView;

    const v1, 0x7f090184

    const-string v2, "field \'mFriendList\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mFriendList:Landroid/widget/ListView;

    .line 32
    const-class v0, Landroid/widget/Button;

    const v1, 0x7f09018f

    const-string v2, "field \'functionBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->functionBtn:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 40
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    .line 42
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->settingImg:Landroid/widget/ImageView;

    .line 43
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->filterEt:Lcom/yanhua/femv2/ui/SearchEditText;

    .line 44
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->mFriendList:Landroid/widget/ListView;

    .line 45
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->functionBtn:Landroid/widget/Button;

    return-void

    .line 39
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
