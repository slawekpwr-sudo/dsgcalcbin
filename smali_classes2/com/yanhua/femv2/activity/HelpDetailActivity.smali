.class public Lcom/yanhua/femv2/activity/HelpDetailActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "HelpDetailActivity.java"


# static fields
.field public static final TAG:Ljava/lang/String;


# instance fields
.field bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field private carMode:Lcom/yanhua/femv2/xml/xml/XmlCarMode;

.field private countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private fragmentManager:Landroid/support/v4/app/FragmentManager;

.field private fragmentTags:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mCurrentFragmentClsName:Ljava/lang/String;

.field private mHexCarArg:Lcom/yanhua/femv2/support/HexCarArg;

.field private mainFragment:Lcom/yanhua/femv2/fragment/HexMainFragment;

.field moreBtnDlg:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

.field private pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

.field private tipModeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/TipMode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lcom/yanhua/femv2/activity/HelpDetailActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->fragmentTags:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 116
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public getHexCarArg()Lcom/yanhua/femv2/support/HexCarArg;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->mHexCarArg:Lcom/yanhua/femv2/support/HexCarArg;

    return-object v0
.end method

.method public onBackPressed()V
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HelpDetailActivity;->finish()V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 120
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HelpDetailActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 70
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 71
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/LanguageChange;->setLanguage(Landroid/content/Context;Ljava/lang/String;)Z

    .line 72
    sget-object p1, Lcom/yanhua/femv2/activity/HelpDetailActivity;->TAG:Ljava/lang/String;

    const-string v0, "onCreate"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HelpDetailActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x3

    invoke-virtual {p1, v0}, Landroid/view/Window;->setFormat(I)V

    .line 74
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HelpDetailActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    .line 75
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HelpDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "title"

    .line 76
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0c003f

    .line 77
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/HelpDetailActivity;->setContentView(I)V

    const v1, 0x7f090047

    .line 78
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/HelpDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 79
    iput-object v0, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->mCurrentFragmentClsName:Ljava/lang/String;

    .line 80
    const-class v0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/activity/HelpDetailActivity;->showFragment(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 110
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onDestroy()V

    .line 111
    sget-object v0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public showFragment(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 4

    if-eqz p1, :cond_5

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->mCurrentFragmentClsName:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 88
    iget-object v1, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v1, p1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    if-nez v1, :cond_1

    .line 90
    invoke-static {p0, p1, p2}, Landroid/support/v4/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    const p2, 0x7f090181

    .line 91
    invoke-virtual {v0, p2, v1, p1}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 92
    invoke-virtual {v0, p1}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 93
    iget-object p2, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 94
    iget-object p2, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    :cond_1
    iget-object p2, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->mainFragment:Lcom/yanhua/femv2/fragment/HexMainFragment;

    if-nez p2, :cond_2

    const-class p2, Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 97
    move-object p2, v1

    check-cast p2, Lcom/yanhua/femv2/fragment/HexMainFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->mainFragment:Lcom/yanhua/femv2/fragment/HexMainFragment;

    .line 98
    :cond_2
    iput-object p1, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->mCurrentFragmentClsName:Ljava/lang/String;

    const/4 p2, 0x0

    .line 99
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge p2, v2, :cond_4

    .line 100
    iget-object v2, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 101
    invoke-virtual {v2}, Landroid/support/v4/app/Fragment;->isAdded()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/yanhua/femv2/activity/HelpDetailActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 102
    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentTransaction;->hide(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 105
    :cond_4
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentTransaction;->show(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I

    :cond_5
    :goto_1
    return-void
.end method
