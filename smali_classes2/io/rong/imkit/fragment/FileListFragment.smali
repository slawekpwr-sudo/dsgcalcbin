.class public Lio/rong/imkit/fragment/FileListFragment;
.super Landroid/support/v4/app/Fragment;
.source "FileListFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final ALL_AUDIO_FILES:I = 0x3

.field private static final ALL_FILE_FILES:I = 0x1

.field private static final ALL_RAM_FILES:I = 0x5

.field private static final ALL_SD_FILES:I = 0x6

.field private static final ALL_VIDEO_FILES:I = 0x2

.field private static final ALL_other_FILES:I = 0x4

.field private static final FILE_TRAVERSE_TYPE_ONE:I = 0xc8

.field private static final FILE_TRAVERSE_TYPE_TWO:I = 0xc9

.field private static final MOBILE_DIR:Ljava/lang/String; = "directory"

.field private static final ROOT_DIR:I = 0x64

.field private static final SD_CARD_ROOT_DIR:I = 0x65


# instance fields
.field private final TAG:Ljava/lang/String;

.field private currentDir:Ljava/io/File;

.field private fileFilterType:I

.field private fileTraverseType:I

.field private mFileInfoMessage:Ljava/lang/String;

.field private mFileListAdapter:Lio/rong/imkit/widget/adapter/FileListAdapter;

.field private mFileListTitleImageBack:Landroid/widget/ImageView;

.field private mFileLoadingLinearLayout:Landroid/widget/LinearLayout;

.field private mFileSelectStateTextView:Landroid/widget/TextView;

.field private mFilesCategoryTitleTextView:Landroid/widget/TextView;

.field private mFilesList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/model/FileInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mFilesListView:Landroid/widget/ListView;

.field private mLoadFilesTask:Landroid/os/AsyncTask;

.field private mLoadingDialogFragment:Lio/rong/imkit/widget/LoadingDialogFragment;

.field private mNoFileMessageTextView:Landroid/widget/TextView;

.field private mPath:Ljava/lang/String;

.field private mSelectedFiles:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lio/rong/imkit/model/FileInfo;",
            ">;"
        }
    .end annotation
.end field

.field private startDir:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 74
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 41
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->TAG:Ljava/lang/String;

    .line 64
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mSelectedFiles:Ljava/util/HashSet;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/fragment/FileListFragment;)Lio/rong/imkit/widget/LoadingDialogFragment;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imkit/fragment/FileListFragment;->mLoadingDialogFragment:Lio/rong/imkit/widget/LoadingDialogFragment;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imkit/fragment/FileListFragment;)I
    .locals 0

    .line 40
    iget p0, p0, Lio/rong/imkit/fragment/FileListFragment;->fileTraverseType:I

    return p0
.end method

.method static synthetic access$1000(Lio/rong/imkit/fragment/FileListFragment;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/FileListFragment;->showNoFileMessage(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lio/rong/imkit/fragment/FileListFragment;)Lio/rong/imkit/widget/adapter/FileListAdapter;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileListAdapter:Lio/rong/imkit/widget/adapter/FileListAdapter;

    return-object p0
.end method

.method static synthetic access$1102(Lio/rong/imkit/fragment/FileListFragment;Lio/rong/imkit/widget/adapter/FileListAdapter;)Lio/rong/imkit/widget/adapter/FileListAdapter;
    .locals 0

    .line 40
    iput-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileListAdapter:Lio/rong/imkit/widget/adapter/FileListAdapter;

    return-object p1
.end method

.method static synthetic access$1200(Lio/rong/imkit/fragment/FileListFragment;)Ljava/util/HashSet;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imkit/fragment/FileListFragment;->mSelectedFiles:Ljava/util/HashSet;

    return-object p0
.end method

.method static synthetic access$1300(Lio/rong/imkit/fragment/FileListFragment;Lio/rong/imkit/widget/adapter/FileListAdapter;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/FileListFragment;->setListViewAdapter(Lio/rong/imkit/widget/adapter/FileListAdapter;)V

    return-void
.end method

.method static synthetic access$200(Lio/rong/imkit/fragment/FileListFragment;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lio/rong/imkit/fragment/FileListFragment;->showLoadingFileView()V

    return-void
.end method

.method static synthetic access$300(Lio/rong/imkit/fragment/FileListFragment;)Ljava/lang/String;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileInfoMessage:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$302(Lio/rong/imkit/fragment/FileListFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 40
    iput-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileInfoMessage:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$400(Lio/rong/imkit/fragment/FileListFragment;)Ljava/io/File;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imkit/fragment/FileListFragment;->startDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$402(Lio/rong/imkit/fragment/FileListFragment;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 40
    iput-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->startDir:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$500(Lio/rong/imkit/fragment/FileListFragment;)I
    .locals 0

    .line 40
    iget p0, p0, Lio/rong/imkit/fragment/FileListFragment;->fileFilterType:I

    return p0
.end method

.method static synthetic access$602(Lio/rong/imkit/fragment/FileListFragment;Landroid/os/AsyncTask;)Landroid/os/AsyncTask;
    .locals 0

    .line 40
    iput-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mLoadFilesTask:Landroid/os/AsyncTask;

    return-object p1
.end method

.method static synthetic access$700(Lio/rong/imkit/fragment/FileListFragment;)Landroid/widget/LinearLayout;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileLoadingLinearLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$800(Lio/rong/imkit/fragment/FileListFragment;)Landroid/widget/ListView;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesListView:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$900(Lio/rong/imkit/fragment/FileListFragment;)Ljava/util/List;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$902(Lio/rong/imkit/fragment/FileListFragment;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 40
    iput-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesList:Ljava/util/List;

    return-object p1
.end method

.method private loadFileList()V
    .locals 5

    .line 162
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mLoadFilesTask:Landroid/os/AsyncTask;

    if-eqz v0, :cond_0

    return-void

    .line 166
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lt v0, v1, :cond_1

    .line 167
    new-instance v0, Lio/rong/imkit/fragment/FileListFragment$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/fragment/FileListFragment$1;-><init>(Lio/rong/imkit/fragment/FileListFragment;)V

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v3, v3, [Ljava/io/File;

    iget-object v4, p0, Lio/rong/imkit/fragment/FileListFragment;->currentDir:Ljava/io/File;

    aput-object v4, v3, v2

    .line 249
    invoke-virtual {v0, v1, v3}, Lio/rong/imkit/fragment/FileListFragment$1;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mLoadFilesTask:Landroid/os/AsyncTask;

    goto :goto_0

    .line 251
    :cond_1
    new-instance v0, Lio/rong/imkit/fragment/FileListFragment$2;

    invoke-direct {v0, p0}, Lio/rong/imkit/fragment/FileListFragment$2;-><init>(Lio/rong/imkit/fragment/FileListFragment;)V

    new-array v1, v3, [Ljava/io/File;

    iget-object v3, p0, Lio/rong/imkit/fragment/FileListFragment;->currentDir:Ljava/io/File;

    aput-object v3, v1, v2

    .line 329
    invoke-virtual {v0, v1}, Lio/rong/imkit/fragment/FileListFragment$2;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mLoadFilesTask:Landroid/os/AsyncTask;

    :goto_0
    return-void
.end method

.method private navigateTo(Ljava/io/File;)V
    .locals 4

    .line 354
    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/activity/FileListActivity;

    .line 355
    new-instance v1, Lio/rong/imkit/fragment/FileListFragment;

    invoke-direct {v1}, Lio/rong/imkit/fragment/FileListFragment;-><init>()V

    .line 356
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 357
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v3, "directory"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    invoke-virtual {v1, v2}, Lio/rong/imkit/fragment/FileListFragment;->setArguments(Landroid/os/Bundle;)V

    .line 359
    invoke-virtual {v0, v1}, Lio/rong/imkit/activity/FileListActivity;->showFragment(Landroid/support/v4/app/Fragment;)V

    return-void
.end method

.method private setListViewAdapter(Lio/rong/imkit/widget/adapter/FileListAdapter;)V
    .locals 1

    .line 334
    iput-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileListAdapter:Lio/rong/imkit/widget/adapter/FileListAdapter;

    .line 335
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesListView:Landroid/widget/ListView;

    if-eqz v0, :cond_0

    .line 336
    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_0
    return-void
.end method

.method private showLoadingFileView()V
    .locals 2

    .line 341
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesListView:Landroid/widget/ListView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 342
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mNoFileMessageTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 343
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileLoadingLinearLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private showNoFileMessage(Ljava/lang/String;)V
    .locals 5

    .line 347
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesListView:Landroid/widget/ListView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 348
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileLoadingLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 349
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mNoFileMessageTextView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 350
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mNoFileMessageTextView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lio/rong/imkit/R$string;->rc_fr_no_file_message:I

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v1

    invoke-virtual {v2, v3, v4}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 409
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    if-ne p1, v0, :cond_0

    .line 410
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 411
    iget-object v1, p0, Lio/rong/imkit/fragment/FileListFragment;->mSelectedFiles:Ljava/util/HashSet;

    const-string v2, "selectedFiles"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 412
    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Landroid/support/v4/app/FragmentActivity;->setResult(ILandroid/content/Intent;)V

    .line 413
    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    .line 415
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileListTitleImageBack:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_1

    .line 416
    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 79
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 80
    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, -0x1

    const-string v1, "rootDirType"

    .line 81
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "fileFilterType"

    .line 82
    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lio/rong/imkit/fragment/FileListFragment;->fileFilterType:I

    const-string v2, "fileTraverseType"

    .line 83
    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lio/rong/imkit/fragment/FileListFragment;->fileTraverseType:I

    const-string v0, "rootDir"

    .line 84
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mPath:Ljava/lang/String;

    .line 85
    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "directory"

    .line 86
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 87
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lio/rong/imkit/fragment/FileListFragment;->currentDir:Ljava/io/File;

    goto :goto_0

    :cond_0
    const/16 p1, 0x64

    if-ne v1, p1, :cond_1

    .line 90
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 91
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->currentDir:Ljava/io/File;

    goto :goto_0

    :cond_1
    const/16 p1, 0x65

    if-ne v1, p1, :cond_2

    .line 93
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mPath:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->currentDir:Ljava/io/File;

    :cond_2
    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 101
    sget p3, Lio/rong/imkit/R$layout;->rc_fr_file_list:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 102
    sget p2, Lio/rong/imkit/R$id;->rc_ad_iv_file_list_go_back:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileListTitleImageBack:Landroid/widget/ImageView;

    .line 103
    sget p2, Lio/rong/imkit/R$id;->rc_ad_tv_file_list_title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesCategoryTitleTextView:Landroid/widget/TextView;

    .line 104
    sget p2, Lio/rong/imkit/R$id;->rc_ad_tv_file_list_select_state:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    .line 106
    sget p2, Lio/rong/imkit/R$id;->rc_fm_lv_storage_folder_list_files:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesListView:Landroid/widget/ListView;

    .line 107
    sget p2, Lio/rong/imkit/R$id;->rc_fm_ll_storage_folder_list_load:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileLoadingLinearLayout:Landroid/widget/LinearLayout;

    .line 108
    sget p2, Lio/rong/imkit/R$id;->rc_fm_tv_no_file_message:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lio/rong/imkit/fragment/FileListFragment;->mNoFileMessageTextView:Landroid/widget/TextView;

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 155
    iget-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mLoadFilesTask:Landroid/os/AsyncTask;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 156
    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 157
    :cond_0
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroy()V

    return-void
.end method

.method public onDestroyView()V
    .locals 1

    const/4 v0, 0x0

    .line 148
    iput-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesListView:Landroid/widget/ListView;

    .line 149
    iput-object v0, p0, Lio/rong/imkit/fragment/FileListFragment;->mLoadingDialogFragment:Lio/rong/imkit/widget/LoadingDialogFragment;

    .line 150
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroyView()V

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 365
    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    .line 366
    instance-of p3, p1, Lio/rong/imkit/model/FileInfo;

    if-eqz p3, :cond_7

    .line 367
    check-cast p1, Lio/rong/imkit/model/FileInfo;

    .line 369
    invoke-virtual {p1}, Lio/rong/imkit/model/FileInfo;->isDirectory()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 370
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Lio/rong/imkit/model/FileInfo;->getFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lio/rong/imkit/fragment/FileListFragment;->navigateTo(Ljava/io/File;)V

    goto/16 :goto_2

    .line 372
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongConfigurationManager;->getInstance()Lio/rong/imkit/RongConfigurationManager;

    move-result-object p3

    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p4

    invoke-virtual {p3, p4}, Lio/rong/imkit/RongConfigurationManager;->getFileMaxSize(Landroid/content/Context;)I

    move-result p3

    const-string p4, "GB"

    const/16 p5, 0x400

    if-lt p3, p5, :cond_1

    move-object p5, p4

    goto :goto_0

    :cond_1
    const-string p5, "MB"

    .line 377
    :goto_0
    invoke-virtual {p1}, Lio/rong/imkit/model/FileInfo;->getFileSize()J

    move-result-wide v0

    int-to-long v2, p3

    const-wide/16 v4, 0x400

    mul-long v2, v2, v4

    mul-long v2, v2, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    cmp-long v6, v0, v2

    if-lez v6, :cond_3

    .line 378
    invoke-virtual {p5, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 379
    div-int/lit16 p3, p3, 0x400

    .line 381
    :cond_2
    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p4, Lio/rong/imkit/R$string;->rc_fr_file_size_limit:I

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 p4, 0x2

    new-array p4, p4, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p4, v5

    aput-object p5, p4, v4

    invoke-static {p2, p4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 384
    :cond_3
    iget-object p3, p0, Lio/rong/imkit/fragment/FileListFragment;->mSelectedFiles:Ljava/util/HashSet;

    invoke-virtual {p3, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 385
    iget-object p2, p0, Lio/rong/imkit/fragment/FileListFragment;->mSelectedFiles:Ljava/util/HashSet;

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 386
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileListAdapter:Lio/rong/imkit/widget/adapter/FileListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/FileListAdapter;->notifyDataSetChanged()V

    goto :goto_1

    .line 387
    :cond_4
    invoke-virtual {p2}, Landroid/view/View;->isSelected()Z

    move-result p2

    if-nez p2, :cond_5

    iget-object p2, p0, Lio/rong/imkit/fragment/FileListFragment;->mSelectedFiles:Ljava/util/HashSet;

    invoke-virtual {p2}, Ljava/util/HashSet;->size()I

    move-result p2

    const/16 p3, 0x14

    if-ge p2, p3, :cond_5

    .line 388
    iget-object p2, p0, Lio/rong/imkit/fragment/FileListFragment;->mSelectedFiles:Ljava/util/HashSet;

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 389
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileListAdapter:Lio/rong/imkit/widget/adapter/FileListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/FileListAdapter;->notifyDataSetChanged()V

    goto :goto_1

    .line 391
    :cond_5
    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$string;->rc_fr_file_list_most_selected_files:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 394
    :goto_1
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mSelectedFiles:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->size()I

    move-result p1

    if-lez p1, :cond_6

    .line 395
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setClickable(Z)V

    .line 396
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setSelected(Z)V

    .line 397
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$string;->rc_ad_send_file_select_file:I

    new-array p4, v4, [Ljava/lang/Object;

    iget-object p5, p0, Lio/rong/imkit/fragment/FileListFragment;->mSelectedFiles:Ljava/util/HashSet;

    invoke-virtual {p5}, Ljava/util/HashSet;->size()I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    aput-object p5, p4, v5

    invoke-virtual {p2, p3, p4}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 399
    :cond_6
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setClickable(Z)V

    .line 400
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setSelected(Z)V

    .line 401
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$string;->rc_ad_send_file_no_select_file:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    :goto_2
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 114
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 115
    invoke-virtual {p0}, Lio/rong/imkit/fragment/FileListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lio/rong/imkit/R$string;->rc_notice_data_is_loading:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, ""

    invoke-static {p2, p1}, Lio/rong/imkit/widget/LoadingDialogFragment;->newInstance(Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/widget/LoadingDialogFragment;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mLoadingDialogFragment:Lio/rong/imkit/widget/LoadingDialogFragment;

    .line 116
    invoke-direct {p0}, Lio/rong/imkit/fragment/FileListFragment;->loadFileList()V

    .line 118
    iget p1, p0, Lio/rong/imkit/fragment/FileListFragment;->fileFilterType:I

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 135
    :pswitch_0
    sget p1, Lio/rong/imkit/R$string;->rc_fr_file_category_title_sd:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/FileListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 132
    :pswitch_1
    sget p1, Lio/rong/imkit/R$string;->rc_fr_file_category_title_ram:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/FileListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 129
    :pswitch_2
    sget p1, Lio/rong/imkit/R$string;->rc_fr_file_category_title_other:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/FileListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 126
    :pswitch_3
    sget p1, Lio/rong/imkit/R$string;->rc_fr_file_category_title_audio:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/FileListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 123
    :pswitch_4
    sget p1, Lio/rong/imkit/R$string;->rc_fr_file_category_title_video:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/FileListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 120
    :pswitch_5
    sget p1, Lio/rong/imkit/R$string;->rc_fr_file_category_title_text:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/FileListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 138
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesCategoryTitleTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFilesListView:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 140
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileListTitleImageBack:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 143
    iget-object p1, p0, Lio/rong/imkit/fragment/FileListFragment;->mFileSelectStateTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSelected(Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
