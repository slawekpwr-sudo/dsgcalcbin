.class public Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;
.super Landroid/app/Dialog;
.source "FileSelectDlg.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;,
        Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$HolderView;,
        Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;
    }
.end annotation


# static fields
.field public static final DEF_THEME_RES_ID:I = 0x7f1100cb


# instance fields
.field private backButton:Landroid/widget/TextView;

.field private cancelButton:Landroid/widget/TextView;

.field private currentDirView:Landroid/widget/TextView;

.field private fileNameLayout:Landroid/widget/LinearLayout;

.field private fileNameView:Landroid/widget/TextView;

.field private listView:Landroid/widget/ListView;

.field loadAnim:Landroid/graphics/drawable/AnimationDrawable;

.field private loadingDlg:Landroid/widget/ImageView;

.field private mAdapter:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;

.field private mContext:Landroid/content/Context;

.field private mCurrentDir:Ljava/io/File;

.field private mIsContainDir:Z

.field private mIsUsrSelFile:Z

.field private mList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private mListener:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;

.field private mRootPath:Ljava/lang/String;

.field private mSuffixList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTitle:Ljava/lang/String;

.field private titleView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f1100cb

    .line 61
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x1

    .line 43
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mIsContainDir:Z

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mIsUsrSelFile:Z

    .line 62
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p2, 0x1

    .line 43
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mIsContainDir:Z

    const/4 p2, 0x0

    .line 48
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mIsUsrSelFile:Z

    .line 67
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->init(Landroid/content/Context;)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 71
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const/4 p2, 0x1

    .line 43
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mIsContainDir:Z

    const/4 p2, 0x0

    .line 48
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mIsUsrSelFile:Z

    .line 72
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;Z)Z
    .locals 0

    .line 36
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mIsUsrSelFile:Z

    return p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/io/File;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mCurrentDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mCurrentDir:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->resetFileList()V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mListener:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Landroid/content/Context;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 3

    .line 79
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mContext:Landroid/content/Context;

    .line 80
    instance-of v0, p1, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;

    if-eqz v0, :cond_0

    .line 81
    move-object v0, p1

    check-cast v0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mListener:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;

    .line 82
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mSuffixList:Ljava/util/List;

    .line 86
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00a4

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 87
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->setContentView(Landroid/view/View;)V

    .line 88
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    .line 89
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 90
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 91
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 93
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mRootPath:Ljava/lang/String;

    .line 94
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mCurrentDir:Ljava/io/File;

    const v0, 0x7f100177

    .line 95
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mTitle:Ljava/lang/String;

    .line 96
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;

    const v0, 0x7f0904ae

    .line 98
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->titleView:Landroid/widget/TextView;

    .line 99
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->titleView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0900be

    .line 100
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->currentDirView:Landroid/widget/TextView;

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->currentDirView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mCurrentDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090243

    .line 102
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->loadingDlg:Landroid/widget/ImageView;

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->loadingDlg:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 104
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->loadingDlg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->loadAnim:Landroid/graphics/drawable/AnimationDrawable;

    const v0, 0x7f090156

    .line 105
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->listView:Landroid/widget/ListView;

    const v0, 0x7f09006f

    .line 106
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->backButton:Landroid/widget/TextView;

    const v0, 0x7f0900ca

    .line 107
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->cancelButton:Landroid/widget/TextView;

    const v0, 0x7f09014e

    .line 108
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->fileNameLayout:Landroid/widget/LinearLayout;

    const v0, 0x7f090188

    .line 109
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->fileNameView:Landroid/widget/TextView;

    .line 110
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f060111

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    .line 111
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->backButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->cancelButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 113
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->listView:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 114
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->resetFileList()V

    .line 115
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->listView:Landroid/widget/ListView;

    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 152
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->backButton:Landroid/widget/TextView;

    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->cancelButton:Landroid/widget/TextView;

    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$3;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private resetFileList()V
    .locals 4

    .line 211
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 212
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 213
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->notifyDataSetChanged()V

    goto :goto_0

    .line 215
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mList:Ljava/util/List;

    .line 217
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->currentDirView:Landroid/widget/TextView;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mCurrentDir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "%s%s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 218
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->backButton:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->currentDirView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    xor-int/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 219
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mCurrentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mSuffixList:Ljava/util/List;

    iget-boolean v2, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mIsContainDir:Z

    invoke-static {v0, v1, v2, v3}, Lcom/yanhua/femv2/utils/FileManageUtil;->lists(Ljava/lang/String;Ljava/util/List;ZZ)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 223
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 224
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 225
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->notifyDataSetChanged()V

    :cond_2
    return-void
.end method


# virtual methods
.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 205
    invoke-super {p0, p1}, Landroid/app/Dialog;->onWindowFocusChanged(Z)V

    return-void
.end method

.method public setCurrentDir(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;
    .locals 1

    .line 175
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mCurrentDir:Ljava/io/File;

    .line 176
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->currentDirView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mCurrentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->resetFileList()V

    return-object p0
.end method

.method public setFileName(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;
    .locals 2

    .line 198
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->fileNameLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 199
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->fileNameView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setIsContainDir(Z)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;
    .locals 0

    .line 192
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mIsContainDir:Z

    .line 193
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->resetFileList()V

    return-object p0
.end method

.method public setIsMustSelect(Z)V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->cancelButton:Landroid/widget/TextView;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method public setListener(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mListener:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;

    return-void
.end method

.method public setSuffixList(Ljava/util/List;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;"
        }
    .end annotation

    .line 187
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mSuffixList:Ljava/util/List;

    .line 188
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->resetFileList()V

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;
    .locals 1

    .line 182
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mTitle:Ljava/lang/String;

    .line 183
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->titleView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method
