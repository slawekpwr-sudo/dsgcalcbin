.class public Lcom/yanhua/femv2/activity/ConnectBluetoothActivity_ViewBinding;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 1

    .line 22
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Landroid/view/View;)V
    .locals 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    .line 29
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090433

    const-string v2, "field \'mBluetoothNameTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBluetoothNameTv:Landroid/widget/TextView;

    .line 30
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090437

    const-string v2, "field \'mWifiNameEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mWifiNameEt:Landroid/widget/EditText;

    .line 31
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090439

    const-string v2, "field \'mPwsEt\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    .line 32
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090462

    const-string v2, "field \'mStartBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mStartBtn:Landroid/widget/TextView;

    .line 33
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090141

    const-string v2, "field \'entryType\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->entryType:Landroid/widget/TextView;

    .line 34
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090438

    const-string v2, "field \'mEyeImg\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mEyeImg:Landroid/widget/ImageView;

    .line 35
    const-class v0, Landroid/widget/ProgressBar;

    const v1, 0x7f09043b

    const-string v2, "field \'progressBar\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->progressBar:Landroid/widget/ProgressBar;

    .line 36
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090077

    const-string v2, "field \'bluetoothSendCmdTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothSendCmdTv:Landroid/widget/TextView;

    .line 37
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090078

    const-string v2, "field \'bluetoothSendCmdedTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothSendCmdedTv:Landroid/widget/TextView;

    .line 38
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f09007a

    const-string v2, "field \'bluetoothconnectTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectTv:Landroid/widget/TextView;

    .line 39
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f09007b

    const-string v2, "field \'bluetoothconnectedTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectedTv:Landroid/widget/TextView;

    .line 40
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090079

    const-string v2, "field \'bluetoothconnectFailTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectFailTv:Landroid/widget/TextView;

    .line 41
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090210

    const-string v2, "field \'jumpTv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->jumpTv:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 49
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    .line 51
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBluetoothNameTv:Landroid/widget/TextView;

    .line 52
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mWifiNameEt:Landroid/widget/EditText;

    .line 53
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    .line 54
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mStartBtn:Landroid/widget/TextView;

    .line 55
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->entryType:Landroid/widget/TextView;

    .line 56
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mEyeImg:Landroid/widget/ImageView;

    .line 57
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->progressBar:Landroid/widget/ProgressBar;

    .line 58
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothSendCmdTv:Landroid/widget/TextView;

    .line 59
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothSendCmdedTv:Landroid/widget/TextView;

    .line 60
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectTv:Landroid/widget/TextView;

    .line 61
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectedTv:Landroid/widget/TextView;

    .line 62
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectFailTv:Landroid/widget/TextView;

    .line 63
    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->jumpTv:Landroid/widget/TextView;

    return-void

    .line 48
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
