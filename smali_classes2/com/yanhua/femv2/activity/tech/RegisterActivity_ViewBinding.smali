.class public Lcom/yanhua/femv2/activity/tech/RegisterActivity_ViewBinding;
.super Ljava/lang/Object;
.source "RegisterActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/tech/RegisterActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V
    .locals 1

    .line 25
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Landroid/view/View;)V
    .locals 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    .line 32
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f0902ac

    const-string v2, "field \'phoneNumberEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneNumberEt:Landroid/widget/EditText;

    .line 33
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090501

    const-string v2, "field \'vCodeEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    .line 34
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f0902dd

    const-string v2, "field \'pswEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->pswEt:Landroid/widget/EditText;

    .line 35
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090472

    const-string v2, "field \'surePswEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->surePswEt:Landroid/widget/EditText;

    .line 36
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f0900a8

    const-string v2, "field \'callNameEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->callNameEt:Landroid/widget/EditText;

    .line 37
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f09024d

    const-string v2, "field \'mailEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mailEt:Landroid/widget/EditText;

    .line 38
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f0900cc

    const-string v2, "field \'companyEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->companyEt:Landroid/widget/EditText;

    .line 39
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f09004f

    const-string v2, "field \'addressEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->addressEt:Landroid/widget/EditText;

    .line 40
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090112

    const-string v2, "field \'devNameEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->devNameEt:Landroid/widget/EditText;

    .line 41
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090111

    const-string v2, "field \'devIMEI\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->devIMEI:Landroid/widget/EditText;

    .line 42
    const-class v0, Landroid/widget/Button;

    const v1, 0x7f0903cf

    const-string v2, "field \'registerBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerBtn:Landroid/widget/Button;

    .line 43
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09014a

    const-string v2, "field \'eyeImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->eyeImg:Landroid/widget/ImageView;

    .line 44
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09014b

    const-string v2, "field \'eyeImg1\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->eyeImg1:Landroid/widget/ImageView;

    .line 45
    const-class v0, Landroid/widget/CheckBox;

    const v1, 0x7f090054

    const-string v2, "field \'checkBox\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->checkBox:Landroid/widget/CheckBox;

    .line 46
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090192

    const-string v2, "field \'getvcodeTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getvcodeTv:Landroid/widget/TextView;

    .line 47
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0900a7

    const-string v2, "field \'cDeviveTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->cDeviveTv:Landroid/widget/TextView;

    .line 48
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f090469

    const-string v2, "field \'stepLayout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->stepLayout:Landroid/widget/LinearLayout;

    .line 49
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f09011a

    const-string v2, "field \'imeiLayout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->imeiLayout:Landroid/widget/LinearLayout;

    .line 50
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f09011d

    const-string v2, "field \'verifyCodeLayout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->verifyCodeLayout:Landroid/widget/LinearLayout;

    .line 51
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0900d5

    const-string v2, "field \'connectDeviceLayout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->connectDeviceLayout:Landroid/widget/LinearLayout;

    .line 52
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f0901d3

    const-string v2, "field \'internetVerifyCodeImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->internetVerifyCodeImg:Landroid/widget/ImageView;

    .line 53
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090525

    const-string v2, "field \'zoneNumberTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->zoneNumberTv:Landroid/widget/TextView;

    .line 54
    const-class v0, Landroid/widget/RadioButton;

    const v1, 0x7f0902aa

    const-string v2, "field \'phoneCodeSel\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneCodeSel:Landroid/widget/RadioButton;

    .line 55
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0902ab

    const-string v2, "field \'phoneCodeHelpLayout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneCodeHelpLayout:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 63
    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    .line 65
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneNumberEt:Landroid/widget/EditText;

    .line 66
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    .line 67
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->pswEt:Landroid/widget/EditText;

    .line 68
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->surePswEt:Landroid/widget/EditText;

    .line 69
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->callNameEt:Landroid/widget/EditText;

    .line 70
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->mailEt:Landroid/widget/EditText;

    .line 71
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->companyEt:Landroid/widget/EditText;

    .line 72
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->addressEt:Landroid/widget/EditText;

    .line 73
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->devNameEt:Landroid/widget/EditText;

    .line 74
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->devIMEI:Landroid/widget/EditText;

    .line 75
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerBtn:Landroid/widget/Button;

    .line 76
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->eyeImg:Landroid/widget/ImageView;

    .line 77
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->eyeImg1:Landroid/widget/ImageView;

    .line 78
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->checkBox:Landroid/widget/CheckBox;

    .line 79
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getvcodeTv:Landroid/widget/TextView;

    .line 80
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->cDeviveTv:Landroid/widget/TextView;

    .line 81
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->stepLayout:Landroid/widget/LinearLayout;

    .line 82
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->imeiLayout:Landroid/widget/LinearLayout;

    .line 83
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->verifyCodeLayout:Landroid/widget/LinearLayout;

    .line 84
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->connectDeviceLayout:Landroid/widget/LinearLayout;

    .line 85
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->internetVerifyCodeImg:Landroid/widget/ImageView;

    .line 86
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->zoneNumberTv:Landroid/widget/TextView;

    .line 87
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneCodeSel:Landroid/widget/RadioButton;

    .line 88
    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->phoneCodeHelpLayout:Landroid/widget/LinearLayout;

    return-void

    .line 62
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
