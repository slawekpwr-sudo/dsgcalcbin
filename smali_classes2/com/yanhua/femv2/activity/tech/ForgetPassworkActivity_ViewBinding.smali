.class public Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity_ViewBinding;
.super Ljava/lang/Object;
.source "ForgetPassworkActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V
    .locals 1

    .line 23
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Landroid/view/View;)V
    .locals 3

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    .line 30
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f0902ac

    const-string v2, "field \'phoneNumberEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->phoneNumberEt:Landroid/widget/EditText;

    .line 31
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090504

    const-string v2, "field \'vCodeTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeTv:Landroid/widget/TextView;

    .line 32
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f09010f

    const-string v2, "field \'devCodeTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devCodeTv:Landroid/widget/TextView;

    .line 33
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f0900b2

    const-string v2, "field \'captchaEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->captchaEt:Landroid/widget/EditText;

    .line 34
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f0902dd

    const-string v2, "field \'pswEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->pswEt:Landroid/widget/EditText;

    .line 35
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090472

    const-string v2, "field \'surePswEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->surePswEt:Landroid/widget/EditText;

    .line 36
    const-class v0, Landroid/widget/Button;

    const v1, 0x7f0903cf

    const-string v2, "field \'registerBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->registerBtn:Landroid/widget/Button;

    .line 37
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09014a

    const-string v2, "field \'eyeImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->eyeImg:Landroid/widget/ImageView;

    .line 38
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09014b

    const-string v2, "field \'eyeImg1\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->eyeImg1:Landroid/widget/ImageView;

    .line 39
    const-class v0, Landroid/widget/RadioButton;

    const v1, 0x7f090502

    const-string v2, "field \'vCodeRb\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeRb:Landroid/widget/RadioButton;

    .line 40
    const-class v0, Landroid/widget/RadioButton;

    const v1, 0x7f09010e

    const-string v2, "field \'devCodeRb\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devCodeRb:Landroid/widget/RadioButton;

    .line 41
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090120

    const-string v2, "field \'deviceName\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->deviceName:Landroid/widget/TextView;

    .line 42
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090190

    const-string v2, "field \'getCodeTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getCodeTv:Landroid/widget/TextView;

    .line 43
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090525

    const-string v2, "field \'zoneTextView\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->zoneTextView:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 51
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    .line 53
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->phoneNumberEt:Landroid/widget/EditText;

    .line 54
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeTv:Landroid/widget/TextView;

    .line 55
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devCodeTv:Landroid/widget/TextView;

    .line 56
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->captchaEt:Landroid/widget/EditText;

    .line 57
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->pswEt:Landroid/widget/EditText;

    .line 58
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->surePswEt:Landroid/widget/EditText;

    .line 59
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->registerBtn:Landroid/widget/Button;

    .line 60
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->eyeImg:Landroid/widget/ImageView;

    .line 61
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->eyeImg1:Landroid/widget/ImageView;

    .line 62
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->vCodeRb:Landroid/widget/RadioButton;

    .line 63
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->devCodeRb:Landroid/widget/RadioButton;

    .line 64
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->deviceName:Landroid/widget/TextView;

    .line 65
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getCodeTv:Landroid/widget/TextView;

    .line 66
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->zoneTextView:Landroid/widget/TextView;

    return-void

    .line 50
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
