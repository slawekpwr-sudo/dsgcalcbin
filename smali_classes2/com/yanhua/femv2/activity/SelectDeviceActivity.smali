.class public Lcom/yanhua/femv2/activity/SelectDeviceActivity;
.super Landroid/app/Activity;
.source "SelectDeviceActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;


# instance fields
.field public ACDP_II:Ljava/lang/String;

.field public MiniACDP:Ljava/lang/String;

.field private btSure:Landroid/widget/TextView;

.field private currentVersion:I

.field public imageView1:Landroid/widget/ImageView;

.field public imageView2:Landroid/widget/ImageView;

.field private version:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "Mini-ACDP"

    .line 24
    iput-object v0, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->MiniACDP:Ljava/lang/String;

    const-string v0, "ACDP-II"

    .line 25
    iput-object v0, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->ACDP_II:Ljava/lang/String;

    const/4 v0, -0x1

    .line 27
    iput v0, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->currentVersion:I

    .line 28
    iput v0, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->version:I

    return-void
.end method


# virtual methods
.method public changToAcdp1(Landroid/view/View;)V
    .locals 0

    .line 55
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->MiniACDP:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->changeVersion(Ljava/lang/String;)V

    return-void
.end method

.method public changToAcdp2(Landroid/view/View;)V
    .locals 0

    .line 59
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->ACDP_II:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->changeVersion(Ljava/lang/String;)V

    return-void
.end method

.method public changeVersion(Ljava/lang/String;)V
    .locals 4

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->MiniACDP:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x4

    const v2, 0x7f0e003b

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 77
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 78
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 79
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 80
    sget-object p1, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->MINI_ACDP:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->getValue()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->currentVersion:I

    goto :goto_0

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->ACDP_II:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 82
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 83
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 84
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 85
    sget-object p1, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->ACDP_II:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->getValue()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->currentVersion:I

    :cond_1
    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 65
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090091

    if-ne p1, v0, :cond_0

    .line 67
    sget-object p1, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    iget v0, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->currentVersion:I

    const-string v1, "current_version_number"

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;I)V

    .line 68
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x1

    const-string v1, "FIRST_IN"

    .line 69
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 70
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->startActivity(Landroid/content/Intent;)V

    .line 71
    sget-object p1, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const/4 v0, 0x0

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 31
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c004b

    .line 32
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->setContentView(I)V

    .line 33
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    .line 34
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    .line 35
    sget-object p1, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v0, "current_version_number"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->version:I

    const p1, 0x7f0901ca

    .line 36
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView1:Landroid/widget/ImageView;

    const p1, 0x7f0901c7

    .line 37
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView2:Landroid/widget/ImageView;

    const p1, 0x7f090091

    .line 38
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->btSure:Landroid/widget/TextView;

    .line 39
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->btSure:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 42
    iget p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->version:I

    const/16 v0, 0x8

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne p1, v2, :cond_0

    .line 43
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 44
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 48
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 49
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SelectDeviceActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method
