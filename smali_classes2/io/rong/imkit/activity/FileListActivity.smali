.class public Lio/rong/imkit/activity/FileListActivity;
.super Lio/rong/imkit/RongBaseNoActionbarActivity;
.source "FileListActivity.java"


# instance fields
.field private fragmentCount:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lio/rong/imkit/activity/FileListActivity;->fragmentCount:I

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 3

    .line 46
    iget v0, p0, Lio/rong/imkit/activity/FileListActivity;->fragmentCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lio/rong/imkit/activity/FileListActivity;->fragmentCount:I

    if-nez v0, :cond_2

    .line 47
    invoke-virtual {p0}, Lio/rong/imkit/activity/FileListActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const/4 v1, 0x0

    .line 48
    :goto_0
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->getBackStackEntryCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 49
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->getBackStackEntryAt(I)Landroid/support/v4/app/FragmentManager$BackStackEntry;

    move-result-object v2

    .line 50
    invoke-interface {v2}, Landroid/support/v4/app/FragmentManager$BackStackEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 52
    invoke-virtual {v2}, Landroid/support/v4/app/Fragment;->onDestroy()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 55
    :cond_1
    invoke-virtual {p0}, Lio/rong/imkit/activity/FileListActivity;->finish()V

    goto :goto_1

    .line 57
    :cond_2
    invoke-super {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onBackPressed()V

    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 22
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 23
    invoke-virtual {p0}, Lio/rong/imkit/activity/FileListActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x800

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    const/4 p1, 0x1

    .line 25
    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileListActivity;->requestWindowFeature(I)Z

    .line 26
    sget p1, Lio/rong/imkit/R$layout;->rc_ac_file_list:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileListActivity;->setContentView(I)V

    .line 28
    invoke-virtual {p0}, Lio/rong/imkit/activity/FileListActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$id;->rc_ac_fl_storage_folder_list_fragment:I

    invoke-virtual {p1, v0}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object p1

    if-nez p1, :cond_0

    .line 29
    new-instance p1, Lio/rong/imkit/fragment/FileListFragment;

    invoke-direct {p1}, Lio/rong/imkit/fragment/FileListFragment;-><init>()V

    .line 30
    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileListActivity;->showFragment(Landroid/support/v4/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public showFragment(Landroid/support/v4/app/Fragment;)V
    .locals 3

    .line 36
    iget v0, p0, Lio/rong/imkit/activity/FileListActivity;->fragmentCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/rong/imkit/activity/FileListActivity;->fragmentCount:I

    .line 37
    invoke-virtual {p0}, Lio/rong/imkit/activity/FileListActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 38
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lio/rong/imkit/activity/FileListActivity;->fragmentCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 39
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$id;->rc_ac_fl_storage_folder_list_fragment:I

    .line 40
    invoke-virtual {v0, v1, p1}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object p1

    .line 41
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I

    return-void
.end method
