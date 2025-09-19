.class public Lcom/yanhua/femv2/activity/UsbSetWifiActivity_ViewBinding;
.super Ljava/lang/Object;
.source "UsbSetWifiActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V
    .locals 1

    .line 22
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Landroid/view/View;)V
    .locals 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    .line 29
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0900ec

    const-string v2, "field \'currentUsbName\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->currentUsbName:Landroid/widget/TextView;

    .line 30
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0900d0

    const-string v2, "field \'configuredWifiName\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiName:Landroid/widget/TextView;

    .line 31
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0900d4

    const-string v2, "field \'configuredWifiPassword\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiPassword:Landroid/widget/TextView;

    .line 32
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f0900d3

    const-string v2, "field \'configuredWifiPassEye\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiPassEye:Landroid/widget/ImageView;

    .line 33
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090437

    const-string v2, "field \'smartconfig_network_name_field\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_name_field:Landroid/widget/EditText;

    .line 34
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090439

    const-string v2, "field \'smartconfig_network_pass_field\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_field:Landroid/widget/EditText;

    .line 35
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090438

    const-string v2, "field \'smartconfig_network_pass_eye\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_eye:Landroid/widget/ImageView;

    .line 36
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090141

    const-string v2, "field \'entryType\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->entryType:Landroid/widget/TextView;

    .line 37
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090462

    const-string v2, "field \'startBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->startBtn:Landroid/widget/TextView;

    .line 38
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090047

    const-string v2, "field \'title\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->title:Landroid/widget/TextView;

    .line 39
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090139

    const-string v2, "field \'encryptionTypeName\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->encryptionTypeName:Landroid/widget/TextView;

    .line 40
    const-class v0, Landroid/widget/ProgressBar;

    const v1, 0x7f09043b

    const-string v2, "field \'progressBar\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 48
    iput-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    .line 50
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->currentUsbName:Landroid/widget/TextView;

    .line 51
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiName:Landroid/widget/TextView;

    .line 52
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiPassword:Landroid/widget/TextView;

    .line 53
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiPassEye:Landroid/widget/ImageView;

    .line 54
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_name_field:Landroid/widget/EditText;

    .line 55
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_field:Landroid/widget/EditText;

    .line 56
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_eye:Landroid/widget/ImageView;

    .line 57
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->entryType:Landroid/widget/TextView;

    .line 58
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->startBtn:Landroid/widget/TextView;

    .line 59
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->title:Landroid/widget/TextView;

    .line 60
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->encryptionTypeName:Landroid/widget/TextView;

    .line 61
    iput-object v1, v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    return-void

    .line 47
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
