.class public Lcom/yanhua/femv2/activity/tech/LoginActivity_ViewBinding;
.super Ljava/lang/Object;
.source "LoginActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/LoginActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V
    .locals 1

    .line 23
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;Landroid/view/View;)V
    .locals 3

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    .line 30
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0903d0

    const-string v2, "field \'registerTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->registerTv:Landroid/widget/TextView;

    .line 31
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090526

    const-string v2, "field \'zoneTextView\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->zoneTextView:Landroid/widget/TextView;

    .line 32
    const-class v0, Landroid/widget/AutoCompleteTextView;

    const v1, 0x7f0902ac

    const-string v2, "field \'phoneNumberEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/AutoCompleteTextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    .line 33
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f0902dd

    const-string v2, "field \'pswEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    .line 34
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0902de

    const-string v2, "field \'pswTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswTv:Landroid/widget/TextView;

    .line 35
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090504

    const-string v2, "field \'vCodeTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->vCodeTv:Landroid/widget/TextView;

    .line 36
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090177

    const-string v2, "field \'forgetPswTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->forgetPswTv:Landroid/widget/TextView;

    .line 37
    const-class v0, Landroid/widget/Button;

    const v1, 0x7f090191

    const-string v2, "field \'getvcodeBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getvcodeBtn:Landroid/widget/Button;

    .line 38
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09014a

    const-string v2, "field \'eyeImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->eyeImg:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 44
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 46
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    .line 48
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->registerTv:Landroid/widget/TextView;

    .line 49
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->zoneTextView:Landroid/widget/TextView;

    .line 50
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    .line 51
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    .line 52
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswTv:Landroid/widget/TextView;

    .line 53
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->vCodeTv:Landroid/widget/TextView;

    .line 54
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->forgetPswTv:Landroid/widget/TextView;

    .line 55
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getvcodeBtn:Landroid/widget/Button;

    .line 56
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->eyeImg:Landroid/widget/ImageView;

    return-void

    .line 45
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
