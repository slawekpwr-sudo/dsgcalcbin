.class public Lcom/yanhua/femv2/activity/VersionChangeActivity;
.super Landroid/app/Activity;
.source "VersionChangeActivity.java"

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

.field private selectDeviceType:Ljava/lang/String;

.field private title:Landroid/widget/TextView;

.field public version:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "Mini-ACDP"

    .line 25
    iput-object v0, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->MiniACDP:Ljava/lang/String;

    const-string v0, "ACDP-II"

    .line 26
    iput-object v0, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->ACDP_II:Ljava/lang/String;

    const/4 v0, -0x1

    .line 28
    iput v0, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->currentVersion:I

    return-void
.end method

.method static synthetic access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;
    .locals 1

    .line 21
    sget-object v0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    return-object v0
.end method


# virtual methods
.method public changToAcdp1(Landroid/view/View;)V
    .locals 0

    .line 61
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->MiniACDP:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->changeVersion(Ljava/lang/String;)V

    return-void
.end method

.method public changToAcdp2(Landroid/view/View;)V
    .locals 0

    .line 65
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->ACDP_II:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->changeVersion(Ljava/lang/String;)V

    return-void
.end method

.method public changeVersion(Ljava/lang/String;)V
    .locals 4

    .line 182
    iget-object v0, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->MiniACDP:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x4

    const v2, 0x7f0e003b

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 183
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 184
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 185
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 186
    sget-object p1, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->MINI_ACDP:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->getValue()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->currentVersion:I

    .line 187
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->MiniACDP:Ljava/lang/String;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->selectDeviceType:Ljava/lang/String;

    goto :goto_0

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->ACDP_II:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 190
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 191
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 192
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 193
    sget-object p1, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->ACDP_II:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->getValue()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->currentVersion:I

    .line 194
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->ACDP_II:Ljava/lang/String;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->selectDeviceType:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 77
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090091

    if-ne p1, v0, :cond_3

    .line 78
    sget p1, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->CURRENT_VERSION_NUMBER:I

    iput p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->version:I

    .line 79
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iget-boolean p1, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 80
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->MiniACDP:Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->selectDeviceType:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const v1, 0x7f1000a4

    const v2, 0x7f100514

    const/4 v3, 0x0

    const v4, 0x7f100532

    const v5, 0x7f100066

    const/4 v6, 0x2

    if-eqz p1, :cond_0

    .line 81
    iget p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->version:I

    if-ne p1, v6, :cond_3

    .line 83
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 84
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 85
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 86
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->ACDP_II:Ljava/lang/String;

    aput-object v7, v6, v3

    iget-object v3, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->MiniACDP:Ljava/lang/String;

    aput-object v3, v6, v0

    invoke-virtual {v5, v4, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 87
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 88
    new-instance v0, Lcom/yanhua/femv2/activity/VersionChangeActivity$1;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/activity/VersionChangeActivity$1;-><init>(Lcom/yanhua/femv2/activity/VersionChangeActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    goto/16 :goto_1

    .line 123
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->ACDP_II:Ljava/lang/String;

    iget-object v7, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->selectDeviceType:Ljava/lang/String;

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 124
    iget p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->version:I

    if-ne p1, v0, :cond_3

    .line 126
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 127
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 128
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 129
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->MiniACDP:Ljava/lang/String;

    aput-object v7, v6, v3

    iget-object v3, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->ACDP_II:Ljava/lang/String;

    aput-object v3, v6, v0

    invoke-virtual {v5, v4, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 130
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 131
    new-instance v0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;-><init>(Lcom/yanhua/femv2/activity/VersionChangeActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    goto :goto_1

    .line 167
    :cond_1
    sget-object p1, Lcom/yanhua/femv2/activity/VersionChangeActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    iget v1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->currentVersion:I

    const-string v2, "current_version_number"

    invoke-virtual {p1, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;I)V

    .line 168
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->MiniACDP:Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->selectDeviceType:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 169
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->changeCurrentVersionMode(I)V

    goto :goto_0

    .line 171
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    const/16 v0, 0x15

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->changeCurrentVersionMode(I)V

    .line 173
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->finish()V

    :cond_3
    :goto_1
    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 69
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->popActivity(Landroid/app/Activity;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 71
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 35
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0064

    .line 36
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->setContentView(I)V

    .line 37
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/activity/VersionChangeActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    .line 38
    sget-object p1, Lcom/yanhua/femv2/activity/VersionChangeActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v0, "current_version_number"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->version:I

    .line 39
    iget p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->version:I

    iput p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->currentVersion:I

    .line 40
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    const p1, 0x7f0901ca

    .line 42
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView1:Landroid/widget/ImageView;

    const p1, 0x7f0901c7

    .line 43
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView2:Landroid/widget/ImageView;

    const p1, 0x7f090047

    .line 45
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->title:Landroid/widget/TextView;

    .line 46
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f100527

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f090091

    .line 47
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->btSure:Landroid/widget/TextView;

    .line 48
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->btSure:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    iget p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->version:I

    const/16 v0, 0x8

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne p1, v2, :cond_0

    .line 51
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 52
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 56
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView1:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 57
    iget-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity;->imageView2:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 202
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 203
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/common/AppContext;->popActivity(Landroid/app/Activity;)Landroid/app/Activity;

    return-void
.end method
